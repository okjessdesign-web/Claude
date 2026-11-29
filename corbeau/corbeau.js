// CORBEAU — gentle motion: the stack of prints, slow reveals, hand-drawn circles, the reservation form.
(function () {
  var still = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var phone = window.matchMedia('(max-width: 760px), (pointer: coarse) and (max-height: 500px)');   // phones only see the desktop note

  // things settle into place (and circles draw themselves) the first time you reach them
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { rootMargin: '0px 0px -10% 0px' });
  [].forEach.call(document.querySelectorAll('.rv, .circled, [data-in]'), function (el) { io.observe(el); });

  // the lounge video plays only while on screen, never on phones
  var vids = [].slice.call(document.querySelectorAll('video[data-auto]'));
  var vio = new IntersectionObserver(function (es) {
    es.forEach(function (e) { var v = e.target; v._on = e.isIntersecting && !phone.matches; if (v._on && !still) { var p = v.play(); if (p) p.catch(function () {}); } else v.pause(); });
  });
  vids.forEach(function (v) { vio.observe(v); });

  // the stack of prints: the top one slides away and tucks in at the back, every few seconds or on a click
  [].forEach.call(document.querySelectorAll('.stack'), function (stack) {
    var busy = false, timer = null;
    function next() {
      if (busy) return; busy = true;
      var top = stack.lastElementChild;
      top.classList.add('leaving');
      setTimeout(function () {
        top.classList.remove('leaving'); top.style.transition = 'none';
        stack.insertBefore(top, stack.firstElementChild);          // to the back of the pile
        void top.offsetWidth; top.style.transition = '';
        busy = false;
      }, 700);
    }
    function loop() { clearInterval(timer); if (!still) timer = setInterval(next, 2300); }
    stack.addEventListener('click', function () { next(); loop(); });
    stack.addEventListener('keydown', function (e) { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); next(); loop(); } });
    loop();
  });

  // reservation form: a kind note (this is a concept lounge, nothing is booked)
  [].forEach.call(document.querySelectorAll('form[data-reserve]'), function (f) {
    f.addEventListener('submit', function (e) { e.preventDefault(); f.classList.add('sent'); });
  });
})();

// A slower, smoother scroll for the mouse wheel and trackpad (touch and keyboard scroll as normal)
(function () {
  if (!window.matchMedia('(hover: hover) and (pointer: fine)').matches || window.matchMedia('(prefers-reduced-motion: reduce)').matches) return;
  var target = window.scrollY, current = window.scrollY, moving = false;
  var SPEED = 0.55, EASE = 0.075;                 // 55% of the usual distance per wheel step, gliding into place
  function max() { return document.documentElement.scrollHeight - window.innerHeight; }
  window.addEventListener('wheel', function (e) {
    if (e.ctrlKey || Math.abs(e.deltaX) > Math.abs(e.deltaY)) return;          // leave pinch-zoom and sideways scrolls alone
    var el = e.target.closest && e.target.closest('select, textarea, [data-native-scroll]'); if (el) return;
    e.preventDefault();
    if (!moving) { target = current = window.scrollY; }
    var d = e.deltaMode === 1 ? e.deltaY * 32 : e.deltaY;
    target = Math.max(0, Math.min(max(), target + d * SPEED));
    if (!moving) { moving = true; requestAnimationFrame(glide); }
  }, { passive: false });
  function glide() {
    current += (target - current) * EASE;
    if (Math.abs(target - current) < 0.5) { current = target; moving = false; }
    window.scrollTo({ top: current, behavior: 'instant' });   // instant steps (the page also has CSS smooth scrolling for anchor links)
    if (moving) requestAnimationFrame(glide);
  }
  window.addEventListener('scroll', function () { if (!moving) target = current = window.scrollY; }, { passive: true });   // keyboard, scrollbar, links
})();
