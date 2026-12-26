# ===== Recess: Jess's own work. One page, three categories (pics, illustrations, designs) picked at the top =====
# Loaded by build.rb. Photos live in images/recess/.
#
# To add a photo: put the file in images/recess/ and add it to a row below:
#   ['file.jpg', 'Location', columns]            columns: 1 = normal, 2 = wide
#   nil                                          an empty space
# Each row has 4 columns in total. Shapes come from the photo itself; a 4th value ('4/5', '1/1', '3/2') crops it instead.
PH = 'placeholder.jpg'
PICS = [
  [[PH, 'Location', 1, '4/5'], [PH, 'Location', 1, '3/2'], nil, [PH, 'Location', 1, '1/1']],
  [nil, [PH, 'Location', 2, '3/2'], [PH, 'Location', 1, '4/5']],
  [[PH, 'Location', 1, '1/1'], [PH, 'Location', 1, '4/5'], nil, [PH, 'Location', 1, '3/2']],
  [[PH, 'Location', 2, '16/9'], nil, [PH, 'Location', 1, '4/5']],
]

RECESS_CSS = <<CSS

  /* ===== Recess ===== */
  body { transition: background-color .7s ease; }
  html[data-cat="illustrations"] { --bg: #e6e1d4; }
  html[data-cat="designs"] { --bg: #cfd3d6; }
  .rc-switch { display: flex; flex-wrap: wrap; gap: 4px 26px; padding: 0 var(--pad); margin: 1vw 0 5vw; }
  .rc-switch button { padding: 4px 0; border: 0; background: none; color: var(--ink); opacity: .38; cursor: pointer; transition: opacity .3s ease, color .3s ease;
                      font-family: var(--display); font-weight: 500; font-size: clamp(22px, 2.3vw, 38px); line-height: 1.1; letter-spacing: -0.015em; }
  .rc-switch button:hover { opacity: .75; }
  .rc-switch button[aria-selected="true"] { color: var(--fg); opacity: 1; }
  .rc-switch button:focus-visible, .rc-p:focus-visible { outline: 2px solid var(--fg); outline-offset: 4px; }

  .rc-set { padding: 0 var(--pad); margin-bottom: 9vw; transition: opacity .35s ease; }
  .rc-set[hidden] { display: none; }
  .rc-set.out { opacity: 0; }
  .rc-soon { min-height: 38vh; font-family: var(--mono); font-size: 12px; line-height: 1.6; text-transform: uppercase; color: var(--ink); }

  /* rows of four columns: everything hangs from the same top line */
  .rc-row { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); column-gap: clamp(22px, 3.2vw, 60px); align-items: start; }
  .rc-row + .rc-row { margin-top: clamp(48px, 5.6vw, 110px); }
  .rc-cell { position: relative; grid-column: span var(--c, 1); }
  .rc-cell::before { content: ''; position: absolute; left: -9px; top: -9px; width: 19px; height: 19px;      /* registration mark, seen through the paper */
    background: linear-gradient(var(--ink), var(--ink)) center / 100% 1px no-repeat, linear-gradient(var(--ink), var(--ink)) center / 1px 100% no-repeat; }

  /* the polaroid: a sheet of tracing paper with the photo on top */
  .rc-p { position: relative; display: block; width: 100%; padding: clamp(8px, .85vw, 15px); padding-bottom: 0; border: 0; border-radius: 0; text-align: left; color: var(--ink); cursor: zoom-in; -webkit-tap-highlight-color: transparent;
    background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='320' height='320'%3E%3Cfilter id='a' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.012 .02' numOctaves='4' seed='8' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 1 0 0 0 0 1 0 0 0 0 .98 1.2 0 0 0 -.42'/%3E%3C/filter%3E%3Cfilter id='b' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='3' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 .35 0 0 0 0 .32 0 0 0 0 .26 0 0 0 .16 -.03'/%3E%3C/filter%3E%3Crect width='320' height='320' filter='url(%23a)'/%3E%3Crect width='320' height='320' filter='url(%23b)'/%3E%3C/svg%3E"),
      linear-gradient(160deg, rgba(251, 249, 241, .56), rgba(244, 241, 231, .4));
    box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .6), 0 1px 2px rgba(60, 50, 30, .1), 0 16px 26px -20px rgba(60, 50, 30, .4); }
  .rc-ph { display: block; overflow: hidden; background: #cbc7ba; }
  .rc-ph img { display: block; width: 100%; height: auto; aspect-ratio: var(--r); object-fit: cover; }
  .rc-l { display: flex; gap: clamp(14px, 1.8vw, 32px); padding: 12px 0 clamp(26px, 2.6vw, 46px); font-family: var(--mono); font-weight: 500; font-size: 12px; line-height: 1.4; text-transform: uppercase; }
  .rc-l i { font-style: normal; flex: none; }

  /* photos develop once, the first time you reach them */
  .rc-dev .rc-set .rc-ph img { opacity: 0; filter: sepia(.7) brightness(1.5) contrast(.6); }
  .rc-dev .rc-p.in .rc-ph img { opacity: 1; filter: none; transition: opacity 1.1s ease, filter 2.2s ease .15s; }
  @media (prefers-reduced-motion: reduce) { .rc-dev .rc-set .rc-ph img { opacity: 1; filter: none; } .rc-dev .rc-p.in .rc-ph img, .rc-set, body { transition: none; } }

  /* opened: the same polaroid, big */
  .lb { touch-action: none; }
  .lb .rc-p { width: min(calc(100vw - 160px), calc((100vh - 190px) * var(--r)), 1500px); padding: 16px 16px 0; cursor: zoom-out; }
  .lb .rc-ph img { max-width: none; max-height: none; transform: none; }

  @media (max-width: 760px) {
    .rc-switch { gap: 2px 18px; margin: 0 0 36px; }
    .rc-set { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 34px 20px; align-items: start; margin-bottom: 72px; }
    .rc-row { display: contents; }
    .rc-gap { display: none; }
    .rc-soon { grid-column: 1 / -1; }
    .rc-l { gap: 10px; padding: 9px 0 22px; font-size: 11px; }
    .lb .rc-p { width: min(calc(100vw - 32px), calc((100vh - 240px) * var(--r))); padding: 12px 12px 0; }
  }
CSS

RECESS_JS = <<'JS'
<script>
(function () {
  var root = document.documentElement, tabs = [].slice.call(document.querySelectorAll('.rc-switch button'));
  var sets = {}; tabs.forEach(function (t) { sets[t.dataset.cat] = document.getElementById('rc-' + t.dataset.cat); });
  var now = 'pics', busy;

  // photos develop when they first come into view
  var cards = [].slice.call(document.querySelectorAll('.rc-set .rc-p'));
  if ('IntersectionObserver' in window) {
    root.classList.add('rc-dev');
    var io = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } }); }, { rootMargin: '0px 0px -8% 0px' });
    cards.forEach(function (c) { io.observe(c); });
  }

  // the switch: this set clears off, the page changes colour, the next set lands. The address remembers it (recess.html#designs)
  function pick(cat, quick) {
    if (!sets[cat] || cat === now) return;
    var from = sets[now], to = sets[cat]; now = cat;
    tabs.forEach(function (t) { var on = t.dataset.cat === cat; t.setAttribute('aria-selected', on); t.tabIndex = on ? 0 : -1; });
    from.classList.add('out'); root.setAttribute('data-cat', cat);
    clearTimeout(busy);
    busy = setTimeout(function () {
      for (var k in sets) { sets[k].hidden = sets[k] !== to; sets[k].classList.toggle('out', true); }
      void to.offsetWidth; to.classList.remove('out');
    }, quick ? 0 : 350);
  }
  tabs.forEach(function (t, i) {
    t.addEventListener('click', function () { pick(t.dataset.cat); history.replaceState(null, '', '#' + t.dataset.cat); });
    t.addEventListener('keydown', function (e) {
      var d = e.key === 'ArrowRight' ? 1 : e.key === 'ArrowLeft' ? -1 : 0; if (!d) return;
      var n = tabs[(i + d + tabs.length) % tabs.length]; n.focus(); n.click();
    });
  });
  function fromHash() { pick(location.hash.slice(1), true); }
  window.addEventListener('hashchange', fromHash); fromHash();

  // click a polaroid to see it big
  var lb = document.getElementById('lb'), big = lb.querySelector('.rc-p'), at = 0;
  function show(i) { at = (i + cards.length) % cards.length; big.innerHTML = cards[at].innerHTML; big.style.setProperty('--r', cards[at].style.getPropertyValue('--r')); }
  function open(i) { show(i); lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false'); lb.querySelector('.x').focus({ preventScroll: true }); }
  function close() { lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true'); cards[at].focus({ preventScroll: true }); }
  cards.forEach(function (c, i) { c.addEventListener('click', function () { open(i); }); });
  lb.querySelector('.pv').addEventListener('click', function (e) { e.stopPropagation(); show(at - 1); });
  lb.querySelector('.nx').addEventListener('click', function (e) { e.stopPropagation(); show(at + 1); });
  lb.addEventListener('click', close);
  document.addEventListener('keydown', function (e) {
    if (!lb.classList.contains('open')) return;
    if (e.key === 'Escape') close(); else if (e.key === 'ArrowLeft') show(at - 1); else if (e.key === 'ArrowRight') show(at + 1);
  });
  window.addEventListener('wheel', function (e) { if (lb.classList.contains('open')) { e.stopImmediatePropagation(); e.preventDefault(); } }, { capture: true, passive: false });
})();
</script>
JS

n = 0
pic_rows = PICS.map do |row|
  cols = row.sum { |c| c ? c[2] : 1 }
  abort "Recess: a row of pics adds up to #{cols} columns instead of 4" unless cols == 4
  cells = row.map do |c|
    next '        <div class="rc-cell rc-gap" aria-hidden="true"></div>' unless c
    file, place, span, crop = c
    path = File.join(SITE, 'images/recess', file)
    pw, ph = `sips -g pixelWidth -g pixelHeight "#{path}"`.scan(/pixel(?:Width|Height): (\d+)/).flatten.map(&:to_f)
    r = crop ? crop.split('/').map(&:to_f).reduce(:/) : pw / ph
    n += 1
    num = format('%02d', n)
    %(        <div class="rc-cell" style="--c:#{span}"><button class="rc-p" type="button" style="--r:#{r.round(4)}" aria-haspopup="dialog"><span class="rc-ph"><img src="images/recess/#{file}?v=#{File.mtime(path).to_i.to_s(36)}" alt="Photo #{num}, #{esc(place)}" loading="lazy"></span><span class="rc-l"><i>[#{num}]</i><span>#{esc(place)}</span></span></button></div>)
  end
  "      <div class=\"rc-row\">\n#{cells.join("\n")}\n      </div>"
end.join("\n")

recess = <<~HTML
  #{page_head('Recess | Okjess').rstrip}
  #{EXTRA_CSS.rstrip}
  #{LIGHTBOX_CSS.rstrip}
  #{RECESS_CSS.rstrip}
  </style>
  </head>
  <body>

  #{header}

  <main id="top">
    <section class="hero pt">
      #{wordmark('Recess', 'Agency + Client Work')}
    </section>

    <div class="rc-switch" role="tablist" aria-label="Category">
      <button type="button" role="tab" data-cat="pics" aria-controls="rc-pics" aria-selected="true">Pics</button>
      <button type="button" role="tab" data-cat="illustrations" aria-controls="rc-illustrations" aria-selected="false" tabindex="-1">Illustrations</button>
      <button type="button" role="tab" data-cat="designs" aria-controls="rc-designs" aria-selected="false" tabindex="-1">Designs</button>
    </div>

    <!-- Photos and rows are set in PICS in _build/recess.rb -->
    <section class="rc-set" id="rc-pics" role="tabpanel" aria-label="Pics">
  #{pic_rows}
    </section>
    <section class="rc-set out" id="rc-illustrations" role="tabpanel" aria-label="Illustrations" hidden><p class="rc-soon">Coming soon.</p></section>
    <section class="rc-set out" id="rc-designs" role="tabpanel" aria-label="Designs" hidden><p class="rc-soon">Coming soon.</p></section>
  </main>

  <div class="lb" id="lb" role="dialog" aria-modal="true" aria-label="Photo" aria-hidden="true">
    <div class="rc-p"></div>
    <button class="x" type="button">Close</button>
    <button class="pv" type="button" aria-label="Previous photo">#{ARROW_SVG}</button>
    <button class="nx" type="button" aria-label="Next photo">#{ARROW_SVG}</button>
  </div>
  #{RECESS_JS}
  #{tail}
HTML
File.write(File.join(SITE, 'recess.html'), arrows(recess))
puts "recess.html  #{recess.bytesize / 1024} KB"
