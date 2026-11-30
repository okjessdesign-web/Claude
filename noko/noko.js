// NOKO — motion: liquid page changes, liquid image reveals, glass shine, tracking lines, parallax, the drop cursor.
(function () {
  var root = document.documentElement;
  var still = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
  var fine = window.matchMedia('(hover: hover) and (pointer: fine)').matches;
  var SVGNS = 'http://www.w3.org/2000/svg';
  // phones only see the "view on desktop" note, so videos never start there (they load only when played)
  var phoneMQ = window.matchMedia('(max-width: 760px), (pointer: coarse) and (max-height: 500px)');

  // Chrome can bend the background behind the glass; Safari and Firefox get the plain frosted glass
  var chromium = !!(navigator.userAgentData && navigator.userAgentData.brands && navigator.userAgentData.brands.some(function (b) { return /Chromium/.test(b.brand); }));
  var defs = document.createElementNS(SVGNS, 'svg');
  defs.setAttribute('aria-hidden', 'true'); defs.setAttribute('width', '0'); defs.setAttribute('height', '0');
  defs.style.cssText = 'position:absolute;width:0;height:0;overflow:hidden';
  defs.innerHTML = '<filter id="refract" x="0" y="0" width="100%" height="100%" color-interpolation-filters="sRGB">' +
    '<feTurbulence type="fractalNoise" baseFrequency="0.006 0.011" numOctaves="2" seed="7" result="n"/>' +
    '<feGaussianBlur in="n" stdDeviation="3" result="s"/>' +
    '<feDisplacementMap in="SourceGraphic" in2="s" scale="46" xChannelSelector="R" yChannelSelector="G"/></filter>';
  document.body.appendChild(defs);
  if (chromium && !still) root.classList.add('refract-on');

  // ---- glass shine follows the pointer
  if (fine) document.addEventListener('pointermove', function (e) {
    var g = e.target.closest && e.target.closest('.glass'); if (!g) return;
    var r = g.getBoundingClientRect();
    g.style.setProperty('--mx', (e.clientX - r.left) + 'px'); g.style.setProperty('--my', (e.clientY - r.top) + 'px');
  }, { passive: true });

  // ---- words rise into place
  [].forEach.call(document.querySelectorAll('[data-rise]'), function (el) {
    var lines = el.innerHTML.split(/<br\s*\/?>/i);
    var i = 0;
    el.innerHTML = lines.map(function (line) {
      var cls = /class="indent"/.test(line) ? ' indent' : '';
      var txt = line.replace(/<\/?span[^>]*>/g, '').trim();
      return '<span class="rise-mask' + cls + '"><span class="rise">' + txt.split(/\s+/).map(function (w) { return '<span style="--i:' + (i++) + '">' + w + '</span>'; }).join(' ') + '</span></span>';
    }).join('');
  });

  // ---- liquid reveal: pictures melt into focus the first time they come on screen
  var lq = 0;
  function liquify(el) {
    if (still) return;
    var id = 'lq' + (lq++);
    var f = document.createElementNS(SVGNS, 'filter');
    f.setAttribute('id', id); f.setAttribute('x', '-20%'); f.setAttribute('y', '-20%'); f.setAttribute('width', '140%'); f.setAttribute('height', '140%');
    f.innerHTML = '<feTurbulence type="fractalNoise" baseFrequency="0.012 0.02" numOctaves="2" seed="' + (lq * 3) + '" result="n"/>' +
                  '<feDisplacementMap in="SourceGraphic" in2="n" scale="120" xChannelSelector="R" yChannelSelector="B"/>';
    defs.appendChild(f);
    var map = f.lastChild, turb = f.firstChild;
    el.style.filter = 'url(#' + id + ')'; el.style.opacity = '0';
    el._melt = function () {
      var t0 = performance.now(), D = 1500;
      (function step(now) {
        var p = Math.min(1, (now - t0) / D), e = 1 - Math.pow(1 - p, 3);
        map.setAttribute('scale', (120 * (1 - e)).toFixed(1));
        turb.setAttribute('baseFrequency', (0.012 + 0.01 * (1 - e)).toFixed(4) + ' ' + (0.02 + 0.02 * (1 - e)).toFixed(4));
        el.style.opacity = Math.min(1, p * 2.2).toFixed(2);
        if (p < 1) requestAnimationFrame(step); else { el.style.filter = ''; f.remove(); }
      })(t0);
    };
  }
  var liquids = document.querySelectorAll('[data-liquid]');
  [].forEach.call(liquids, liquify);

  var seen = new IntersectionObserver(function (es) {
    es.forEach(function (e) {
      if (!e.isIntersecting) return;
      e.target.classList.add('in');
      if (e.target._melt) { e.target._melt(); e.target._melt = null; }
      seen.unobserve(e.target);
    });
  }, { rootMargin: '0px 0px -12% 0px' });
  [].forEach.call(document.querySelectorAll('[data-rise], [data-liquid]'), function (el) { seen.observe(el); });

  // ---- parallax: things drift at their own speed (data-speed), using `translate` so their tilt stays
  var drifters = [].slice.call(document.querySelectorAll('[data-speed]'));
  // ---- tracking lines between a card and the icons around it
  var tracks = [].slice.call(document.querySelectorAll('[data-track]')).map(function (box) {
    var svg = document.createElementNS(SVGNS, 'svg'); svg.setAttribute('class', 'track'); svg.setAttribute('aria-hidden', 'true');
    box.insertBefore(svg, box.firstChild);
    return { box: box, svg: svg, from: box.querySelector('[data-from]'), to: [].slice.call(box.querySelectorAll('[data-to]')) };
  });
  function drawTracks() {
    tracks.forEach(function (t) {
      if (!t.from) return;
      var b = t.box.getBoundingClientRect(), f = t.from.getBoundingClientRect(), out = '';
      t.to.forEach(function (el, i) {
        var r = el.getBoundingClientRect();
        var tx = r.left + r.width / 2 - b.left, ty = r.top + r.height / 2 - b.top;
        var right = tx > f.left + f.width / 2 - b.left;
        var sx = right ? f.right - b.left : f.left - b.left;
        var sy = Math.min(Math.max(ty, f.top - b.top + 24), f.bottom - b.top - 24);
        var ex = right ? r.left - b.left - 10 : r.right - b.left + 10, mid = sx + (ex - sx) * (0.35 + 0.2 * i);
        out += '<path d="M' + sx + ' ' + sy + 'H' + mid + 'V' + ty + 'H' + ex + '"/>' +
               '<rect x="' + (sx - 4) + '" y="' + (sy - 4) + '" width="8" height="8"/><rect x="' + (ex - 4) + '" y="' + (ty - 4) + '" width="8" height="8"/>';
      });
      t.svg.innerHTML = out;
    });
  }
  var ticking = false;
  function onScroll() {
    if (ticking) return; ticking = true;
    requestAnimationFrame(function () {
      ticking = false;
      var H = window.innerHeight;
      if (!still) drifters.forEach(function (el) {
        var r = el.getBoundingClientRect(), mid = r.top + r.height / 2 - (parseFloat(el.dataset.y) || 0);
        var y = (mid - H / 2) * -parseFloat(el.dataset.speed);
        el.dataset.y = y; el.style.translate = '0 ' + y.toFixed(1) + 'px';
      });
      drawTracks();
    });
  }
  window.addEventListener('scroll', onScroll, { passive: true });
  window.addEventListener('resize', onScroll);
  window.addEventListener('load', onScroll);
  onScroll();

  // ---- the drop cursor: stretches the way you move, swells over things you can press
  if (fine && !still) {
    var dot = document.createElement('div'); dot.className = 'drop-cursor'; document.body.appendChild(dot);
    root.classList.add('has-cursor');
    var x = -100, y = -100, cx = -100, cy = -100, vx = 0, vy = 0;
    document.addEventListener('pointermove', function (e) { x = e.clientX; y = e.clientY; }, { passive: true });
    document.addEventListener('pointerover', function (e) { dot.classList.toggle('big', !!(e.target.closest && e.target.closest('a, button, input, .coll, .prog-list li, .tile'))); });
    document.addEventListener('mouseleave', function () { dot.style.opacity = '0'; });
    document.addEventListener('mouseenter', function () { dot.style.opacity = '1'; });
    (function loop() {
      var nx = cx + (x - cx) * 0.22, ny = cy + (y - cy) * 0.22;
      vx = nx - cx; vy = ny - cy; cx = nx; cy = ny;
      var sp = Math.min(Math.hypot(vx, vy) / 30, 0.7), ang = Math.atan2(vy, vx) * 180 / Math.PI;
      dot.style.transform = 'translate(' + cx.toFixed(1) + 'px,' + cy.toFixed(1) + 'px) rotate(' + ang.toFixed(1) + 'deg) scale(' + (1 + sp).toFixed(3) + ',' + (1 - sp * 0.5).toFixed(3) + ')';
      requestAnimationFrame(loop);
    })();
  }

  // ---- homepage: a glass lens bends the video wherever the pointer is (phones: it drifts slowly on its own)
  var lens = document.querySelector('.lens'), heroEl = document.querySelector('.hero');
  if (lens && heroEl && !still) {
    var lx = 0, ly = 0, tx = 0, ty = 0, inHero = false, t0 = performance.now();
    if (fine) {
      heroEl.addEventListener('pointermove', function (e) { var r = heroEl.getBoundingClientRect(); tx = e.clientX - r.left; ty = e.clientY - r.top; if (!inHero) { lx = tx; ly = ty; } inHero = true; lens.classList.add('on'); }, { passive: true });
      heroEl.addEventListener('pointerleave', function () { inHero = false; lens.classList.remove('on'); });
    } else lens.classList.add('on');
    (function glide(now) {
      var W = heroEl.offsetWidth, H = heroEl.offsetHeight, s = lens.offsetWidth;
      if (!fine) { var u = (now - t0) / 1000; tx = W * (0.5 + 0.32 * Math.sin(u * 0.35)); ty = H * (0.36 + 0.16 * Math.sin(u * 0.53 + 1)); }
      lx += (tx - lx) * (fine ? 0.14 : 0.05); ly += (ty - ly) * (fine ? 0.14 : 0.05);
      lens.style.transform = 'translate(' + (lx - s / 2).toFixed(1) + 'px,' + (ly - s / 2).toFixed(1) + 'px)';
      requestAnimationFrame(glide);
    })(t0);
  }

  // ---- animal names: a blob-shaped photo follows the pointer
  var pic = document.querySelector('.blobpic');
  if (pic && fine) {
    var img = pic.querySelector('img'), px = 0, py = 0, qx = 0, qy = 0, live = false;
    var list = document.querySelector('.prog-list');
    list.addEventListener('pointermove', function (e) { px = e.clientX; py = e.clientY; }, { passive: true });
    [].forEach.call(list.querySelectorAll('li'), function (li) {
      li.addEventListener('pointerenter', function (e) {
        if (!live) { qx = px = e.clientX; qy = py = e.clientY; }
        live = true; img.src = li.dataset.img; img.style.objectPosition = li.dataset.pos || (/shark/.test(li.dataset.img) ? '10% 45%' : ''); img.style.objectFit = 'cover'; pic.querySelector('.in').style.background = ''; pic.classList.add('on');
      });
    });
    list.addEventListener('pointerleave', function () { live = false; pic.classList.remove('on'); });
    (function follow() {
      qx += (px - qx) * 0.12; qy += (py - qy) * 0.12;
      pic.style.transform = 'translate(' + (qx + 30).toFixed(1) + 'px,' + (qy - pic.offsetHeight / 2).toFixed(1) + 'px) rotate(' + ((px - qx) * 0.05).toFixed(2) + 'deg)';
      requestAnimationFrame(follow);
    })();
  }

  // ---- videos play only while you can see them (and a tap starts them if the phone held them back)
  var vids = [].slice.call(document.querySelectorAll('video[data-auto]'));
  var vio = new IntersectionObserver(function (es) {
    es.forEach(function (e) { var v = e.target; v._on = e.isIntersecting && !phoneMQ.matches; if (v._on) { var p = v.play(); if (p) p.catch(function () {}); } else v.pause(); });
  });
  vids.forEach(function (v) { vio.observe(v); });
  ['touchend', 'click'].forEach(function (t) { document.addEventListener(t, function () { vids.forEach(function (v) { if (v._on && v.paused) { var p = v.play(); if (p) p.catch(function () {}); } }); }, { passive: true, capture: true }); });

  // ---- sign-up: a thank-you (this concept site doesn't collect emails)
  [].forEach.call(document.querySelectorAll('form[data-drop]'), function (f) {
    f.addEventListener('submit', function (e) { e.preventDefault(); f.hidden = true; var ok = f.parentNode.querySelector('.ok'); if (ok) ok.hidden = false; });
  });

  // ---- liquid page change: the page floods with a wavy white wash, then drains away on the next page
  var melt = document.createElementNS(SVGNS, 'svg'); melt.setAttribute('class', 'melt'); melt.setAttribute('aria-hidden', 'true');
  var path = document.createElementNS(SVGNS, 'path'); melt.appendChild(path); document.body.appendChild(melt);
  var mark = document.createElement('img'); mark.className = 'melt-mark'; mark.alt = ''; mark.src = 'img/mark-dog.png'; document.body.appendChild(mark);
  function edge(base, amp, t, W, flip) {
    var pts = [], N = 28;
    for (var i = 0; i <= N; i++) {
      var k = flip ? N - i : i, X = W * k / N, u = k / N;
      var Y = base + amp * (0.6 * Math.sin(u * Math.PI * 2.6 + t * 6) + 0.4 * Math.sin(u * Math.PI * 5.3 - t * 4.1) + 0.3 * Math.sin(u * Math.PI * 1.1 + t * 2));
      pts.push(X.toFixed(1) + ' ' + Y.toFixed(1));
    }
    return pts;
  }
  function frame(kind, p) {
    var W = window.innerWidth, H = window.innerHeight, A = H * 0.11, amp = A * Math.sin(Math.PI * p), e = p < .5 ? 4 * p * p * p : 1 - Math.pow(-2 * p + 2, 3) / 2;
    melt.setAttribute('viewBox', '0 0 ' + W + ' ' + H);
    var d;
    if (kind === 'cover') {
      var top = (H + A) - e * (H + 2 * A);
      d = 'M' + edge(top, amp, p, W, false).join(' L') + ' L' + W + ' ' + (H + A) + ' L0 ' + (H + A) + ' Z';
    } else {
      var bot = (H + A) - e * (H + 2 * A);
      d = 'M0 ' + (-A) + ' L' + W + ' ' + (-A) + ' L' + edge(bot, amp, p, W, true).join(' L') + ' Z';
    }
    path.setAttribute('d', d);
  }
  function run(kind, D, done) {
    var t0 = performance.now();
    (function step(now) {
      var p = Math.min(1, (now - t0) / D); frame(kind, p);
      if (p < 1) requestAnimationFrame(step); else if (done) done();
    })(t0);
  }
  function reveal() {
    root.classList.remove('melting');
    try { sessionStorage.removeItem('noko-melt'); } catch (e) {}
    frame('drain', 0); mark.style.opacity = '1';
    setTimeout(function () { mark.style.opacity = '0'; run('drain', 900, function () { path.setAttribute('d', ''); }); }, 120);
  }
  if (root.classList.contains('melting')) reveal();
  window.addEventListener('pageshow', function (e) { if (e.persisted) { path.setAttribute('d', ''); mark.style.opacity = '0'; root.classList.remove('melting'); } });
  document.addEventListener('click', function (e) {
    var a = e.target.closest && e.target.closest('a[href]');
    if (!a || still || e.defaultPrevented || e.metaKey || e.ctrlKey || e.shiftKey || e.altKey || a.target === '_blank') return;
    var href = a.getAttribute('href');
    if (!href || href.charAt(0) === '#' || /^(mailto|tel|https?):/.test(href)) return;
    if (a.pathname === location.pathname) return;
    e.preventDefault();
    try { sessionStorage.setItem('noko-melt', '1'); } catch (er) {}
    run('cover', 750, function () { mark.style.opacity = '1'; setTimeout(function () { location.href = a.href; }, 90); });
  });
})();
