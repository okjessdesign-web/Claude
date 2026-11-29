// SEEKERS — slow motion: the opening intro, scroll reveals, stacking day cards, frosted nav.
(function () {
  var root = document.documentElement;
  var still = window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  // frosted nav once you leave the top
  var nav = document.querySelector('.nav');
  function navState() { if (nav) nav.classList.toggle('scrolled', window.scrollY > 40); }
  window.addEventListener('scroll', navState, { passive: true }); navState();

  // things drift up into place the first time you reach them
  var io = new IntersectionObserver(function (es) {
    es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } });
  }, { rootMargin: '0px 0px -10% 0px' });
  [].forEach.call(document.querySelectorAll('.rv, .rv-img'), function (el) { io.observe(el); });

  // videos play only while on screen (and a tap starts them if a phone held them back)
  var vids = [].slice.call(document.querySelectorAll('video[data-auto]'));
  var vio = new IntersectionObserver(function (es) {
    es.forEach(function (e) { var v = e.target; v._on = e.isIntersecting; if (v._on && !still) { var p = v.play(); if (p) p.catch(function () {}); } else v.pause(); });
  });
  vids.forEach(function (v) { vio.observe(v); });
  ['touchend', 'click'].forEach(function (t) { document.addEventListener(t, function () { vids.forEach(function (v) { if (v._on && v.paused && !still) { var p = v.play(); if (p) p.catch(function () {}); } }); }, { passive: true, capture: true }); });

  // schedule: each day card settles back and dims as the next one slides over it
  var days = [].slice.call(document.querySelectorAll('.day'));
  var stack = window.matchMedia('(min-width: 641px)');
  function stackCards() {
    if (still || !stack.matches) { days.forEach(function (d) { d.style.transform = ''; d.style.filter = ''; }); return; }
    days.forEach(function (d, i) {
      var next = days[i + 1]; if (!next) return;
      var a = d.getBoundingClientRect(), b = next.getBoundingClientRect();
      var p = Math.min(1, Math.max(0, (a.bottom - b.top) / a.height));   // how much of this card the next one covers
      d.style.transform = 'scale(' + (1 - 0.07 * p).toFixed(4) + ')';
      d.style.filter = 'brightness(' + (1 - 0.45 * p).toFixed(3) + ')';
    });
  }
  var queued = false;
  window.addEventListener('scroll', function () { if (queued) return; queued = true; requestAnimationFrame(function () { queued = false; stackCards(); }); }, { passive: true });
  window.addEventListener('resize', stackCards); stackCards();

  // register: the passes aren't on sale (concept site), so say so kindly
  var toast = document.querySelector('.toast'), tt = null;
  [].forEach.call(document.querySelectorAll('[data-signup]'), function (b) {
    b.addEventListener('click', function () { if (!toast) return; toast.classList.add('on'); clearTimeout(tt); tt = setTimeout(function () { toast.classList.remove('on'); }, 3600); });
  });

  // ---- the intro (home, once per visit): a small card in the middle slowly opens into the hero
  if (!root.classList.contains('intro')) return;
  var scene = document.querySelector('.hero-scene'), skip = document.querySelector('.intro-skip');
  if (!scene || still) { root.classList.remove('intro'); return; }
  var timers = [], anims = [], done = false;
  function at(ms, fn) { timers.push(setTimeout(fn, ms)); }
  function finish() {
    if (done) return; done = true;
    timers.forEach(clearTimeout); anims.forEach(function (a) { try { a.cancel(); } catch (e) {} });
    root.classList.remove('intro');
    try { sessionStorage.setItem('seekers-intro', '1'); } catch (e) {}
    if (skip) skip.remove();
  }
  var r = scene.getBoundingClientRect(), W = window.innerWidth, H = window.innerHeight;
  var cw = Math.min(260, W * 0.46), ch = Math.min(cw * 1.42, H * 0.6);
  var ix = Math.max(0, (r.width - cw) / 2), iy = Math.max(0, (r.height - ch) / 2);
  var dx = W / 2 - (r.left + r.width / 2), dy = H / 2 - (r.top + r.height / 2);
  var from = 'inset(' + iy + 'px ' + ix + 'px ' + iy + 'px ' + ix + 'px)';
  var logo = scene.querySelector('.logo');
  scene.style.clipPath = from; scene.style.transform = 'translate(' + dx + 'px,' + dy + 'px)'; scene.style.opacity = '0';
  if (logo) logo.style.width = Math.min(cw * 0.7, 190) + 'px';
  // 1. the card fades up in the middle
  var fade = scene.animate([{ opacity: 0, transform: 'translate(' + dx + 'px,' + (dy + 30) + 'px)' }, { opacity: 1, transform: 'translate(' + dx + 'px,' + dy + 'px)' }], { duration: 900, easing: 'cubic-bezier(.16, 1, .3, 1)', fill: 'forwards' }); anims.push(fade);
  // 2. it slowly opens out into its place on the right
  at(1300, function () {
    var a = scene.animate([{ clipPath: from, transform: 'translate(' + dx + 'px,' + dy + 'px)', opacity: 1 }, { clipPath: 'inset(0px 0px 0px 0px)', transform: 'translate(0px,0px)', opacity: 1 }], { duration: 1600, easing: 'cubic-bezier(.77, 0, .18, 1)', fill: 'forwards' });
    anims.push(a); fade.cancel();
    if (logo) logo.style.width = '';   /* grows back to its full size along with the card (CSS transition) */
    a.onfinish = function () { scene.style.clipPath = ''; scene.style.transform = ''; scene.style.opacity = ''; a.cancel(); };
  });
  // 3. the headline and words rise in on the left, one after another
  [].forEach.call(document.querySelectorAll('.hero-copy > *'), function (el, i) { el.style.transitionDelay = (i * 160) + 'ms'; });
  at(2500, function () { document.querySelector('.hero-copy').classList.add('go'); [].forEach.call(document.querySelectorAll('.hero-copy > *'), function (el) { el.style.opacity = '1'; el.style.transform = 'none'; }); });
  // 4. a traveller slides in between them, then the menu appears
  at(3000, function () { var f = document.querySelector('.hero-face'); if (f) f.style.clipPath = 'inset(0 0 0 0)'; });
  at(4100, function () { if (nav) nav.style.opacity = '1'; });
  at(4700, function () {
    finish();
    [].forEach.call(document.querySelectorAll('.hero-copy > *, .hero-face'), function (el) { el.style.opacity = ''; el.style.transform = ''; el.style.clipPath = ''; el.style.transitionDelay = ''; });
    if (nav) nav.style.opacity = '';
  });
  if (skip) skip.addEventListener('click', function () {
    finish();
    scene.style.clipPath = ''; scene.style.transform = ''; scene.style.opacity = ''; if (logo) logo.style.width = '';
    [].forEach.call(document.querySelectorAll('.hero-copy > *, .hero-face'), function (el) { el.style.opacity = ''; el.style.transform = ''; el.style.clipPath = ''; el.style.transitionDelay = ''; });
    if (nav) nav.style.opacity = '';
  });
})();
