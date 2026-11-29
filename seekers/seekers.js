// SEEKERS — slow motion: the opening intro, scroll reveals, stacking day cards, phone menu.
(function () {
  var root = document.documentElement;
  var still = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var phoneMQ = window.matchMedia('(max-width: 760px), (pointer: coarse) and (max-height: 500px)');   // phones only see the desktop note, so videos never start there

  // phone menu
  var nav = document.querySelector('.nav'), mb = nav && nav.querySelector('.menu-btn');
  if (mb) {
    mb.addEventListener('click', function () {
      var open = !nav.classList.contains('open');
      nav.classList.toggle('open', open); root.classList.toggle('menu-open', open);
      mb.textContent = open ? 'Close' : 'Menu'; mb.setAttribute('aria-expanded', open ? 'true' : 'false');
    });
    nav.querySelector('.links').addEventListener('click', function (e) { if (e.target.closest('a')) { nav.classList.remove('open'); root.classList.remove('menu-open'); mb.textContent = 'Menu'; } });
  }

  // things drift into place the first time you reach them (the plane flies in)
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { rootMargin: '0px 0px -12% 0px' });
  [].forEach.call(document.querySelectorAll('.rv, .rv-img, .fly'), function (el) { io.observe(el); });

  // videos play only while on screen (and a tap starts them if a phone held them back)
  var vids = [].slice.call(document.querySelectorAll('video[data-auto]'));
  var vio = new IntersectionObserver(function (es) {
    es.forEach(function (e) { var v = e.target; v._on = e.isIntersecting && !phoneMQ.matches; if (v._on && !still) { var p = v.play(); if (p) p.catch(function () {}); } else v.pause(); });
  });
  vids.forEach(function (v) { vio.observe(v); });
  ['touchend', 'click'].forEach(function (t) { document.addEventListener(t, function () { vids.forEach(function (v) { if (v._on && v.paused && !still) { var p = v.play(); if (p) p.catch(function () {}); } }); }, { passive: true, capture: true }); });

  // schedule: each day card settles back gently as the next one slides over it
  var days = [].slice.call(document.querySelectorAll('.day'));
  var stack = window.matchMedia('(min-width: 641px)');
  function stackCards() {
    days.forEach(function (d, i) {
      var next = days[i + 1];
      if (!next || still || !stack.matches) { d.style.transform = ''; return; }
      var a = d.getBoundingClientRect(), b = next.getBoundingClientRect();
      var p = Math.min(1, Math.max(0, (a.bottom - b.top) / a.height));
      d.style.transform = 'scale(' + (1 - 0.06 * p).toFixed(4) + ')';
    });
  }
  var queued = false;
  window.addEventListener('scroll', function () { if (queued) return; queued = true; requestAnimationFrame(function () { queued = false; stackCards(); }); }, { passive: true });
  window.addEventListener('resize', stackCards); stackCards();

  // register: passes aren't on sale (concept event)
  var toast = document.querySelector('.toast'), tt = null;
  [].forEach.call(document.querySelectorAll('[data-signup]'), function (b) {
    b.addEventListener('click', function () { if (!toast) return; toast.classList.add('on'); clearTimeout(tt); tt = setTimeout(function () { toast.classList.remove('on'); }, 3600); });
  });

  // ---- intro (home, once per visit): a small teal card with the binoculars slowly opens into the forest
  if (!root.classList.contains('intro')) return;
  var hero = document.querySelector('.hero'), cover = hero && hero.querySelector('.cover'), skip = document.querySelector('.intro-skip');
  if (!hero || still) { root.classList.remove('intro'); return; }
  var timers = [], anims = [], done = false;
  function at(ms, fn) { timers.push(setTimeout(fn, ms)); }
  function clean() { hero.style.clipPath = ''; hero.style.opacity = ''; if (cover) cover.style.opacity = ''; }
  function finish() {
    if (done) return; done = true;
    timers.forEach(clearTimeout); anims.forEach(function (a) { try { a.cancel(); } catch (e) {} });
    clean(); if (cover) cover.style.display = 'none';
    root.classList.remove('intro');
    try { sessionStorage.setItem('seekers-intro', '1'); } catch (e) {}
    if (skip) skip.remove();
  }
  var r = hero.getBoundingClientRect(), W = window.innerWidth, H = window.innerHeight;
  var cw = Math.min(210, W * 0.42), ch = Math.min(cw * 1.32, H * 0.5);
  var cy = H / 2 - r.top;
  var t = Math.max(0, cy - ch / 2), b = Math.max(0, r.height - (cy + ch / 2)), s = Math.max(0, (r.width - cw) / 2);
  var from = 'inset(' + t.toFixed(1) + 'px ' + s.toFixed(1) + 'px ' + b.toFixed(1) + 'px ' + s.toFixed(1) + 'px)';
  hero.style.clipPath = from;
  // 1. the card fades up in the middle of a white page
  anims.push(hero.animate([{ opacity: 0, transform: 'translateY(24px)' }, { opacity: 1, transform: 'none' }], { duration: 1000, easing: 'cubic-bezier(.16, 1, .3, 1)' }));
  // 2. it slowly opens out to fill the screen, and the teal melts away into the forest
  at(1300, function () {
    var a = hero.animate([{ clipPath: from }, { clipPath: 'inset(0px 0px 0px 0px)' }], { duration: 1900, easing: 'cubic-bezier(.77, 0, .18, 1)', fill: 'forwards' });
    anims.push(a);
    a.onfinish = function () { hero.style.clipPath = ''; a.cancel(); };
  });
  at(2300, function () { if (cover) anims.push(cover.animate([{ opacity: 1 }, { opacity: 0 }], { duration: 1300, easing: 'ease', fill: 'forwards' })); });
  // 3. the logo, date and menu settle in
  at(3200, function () { root.classList.remove('intro'); });
  at(4600, finish);
  if (skip) skip.addEventListener('click', finish);
})();
