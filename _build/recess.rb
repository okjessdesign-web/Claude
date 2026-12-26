# ===== Recess: Jess's own work. One page, three categories (pics, illustrations, designs) picked at the top =====
# Loaded by build.rb. Photos live in images/recess/.
#
# To add a photo: put the file in images/recess/ and add a line to PICS, in the order you want them seen:
#   ['file.jpg', 'City, Country']                shape comes from the photo; an optional 3rd value ('4/5', '1/1', '3/2') crops it
# The page lays them out by itself with LAYOUT, repeated for as many photos as there are.
# Each one is a stack of sheets, set in SHEETS further down.
# The city is spread across the polaroid (above the photo on odd numbers, below it on even ones); the country goes in the small print.
PH = 'placeholder.jpg'
PICS = %w[4/5 3/2 1/1 3/2 4/5 1/1 4/5 3/2 16/9 4/5].map { |shape| [PH, 'City, Country', shape] }
# Rows of 4 columns: 1 = a photo, 2 = a wide spot (goes to the next landscape photo), 0 = left empty
LAYOUT = [[1, 1, 0, 1], [0, 2, 1], [1, 1, 0, 1], [2, 0, 1]]

RECESS_CSS = <<CSS

  /* ===== Recess ===== */
  main { --in: max(var(--pad), 1.95vw); }   /* title, switch and pictures all start in line with the logo */
  /* title on the left, categories on the right, on one line */
  .hero.pt { flex-direction: row; justify-content: space-between; align-items: baseline; gap: 20px; padding: 122px var(--in) 0; }
  .hero.pt .wmbox { width: auto; flex: none; padding-right: .08em; }   /* room for the last letter, which the tight spacing would cut off */
  .rc-switch { display: flex; flex-wrap: wrap; gap: 4px 26px; }
  .rc-switch button { position: relative; padding: 0; border: 0; background: none; color: var(--ink); opacity: .45; cursor: pointer; transition: opacity .3s ease, color .3s ease;
    font-family: var(--mono); font-weight: 500; font-size: 14px; line-height: 1; text-transform: uppercase; }   /* same type as Menu */
  .rc-switch button::after { content: ""; position: absolute; inset: -14px -10px; }   /* a bigger area to click */
  .rc-switch button:hover { opacity: .75; }
  .rc-switch button[aria-selected="true"] { color: var(--fg); opacity: 1; }
  .rc-switch button:focus-visible { outline: none; text-decoration: underline; text-decoration-thickness: 1px; text-underline-offset: 5px; }   /* keyboard only: an underline instead of a box */
  .rc-p:focus-visible { outline: 2px solid var(--fg); outline-offset: 4px; }

  .rc-set { padding: 0 var(--in); margin: 2.6vw 0 9vw; transition: opacity .35s ease; }
  .rc-set[hidden] { display: none; }
  .rc-set.out { opacity: 0; }
  .rc-soon { min-height: 38vh; font-family: var(--mono); font-size: 12px; line-height: 1.6; text-transform: uppercase; color: var(--ink); }

  /* rows of four columns: everything hangs from the same top line */
  .rc-row { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); column-gap: clamp(22px, 3.2vw, 60px); align-items: start; }
  .rc-row + .rc-row { margin-top: clamp(48px, 5.6vw, 110px); }
  .rc-cell { position: relative; grid-column: span var(--c, 1); }

  /* each photo is a small stack that doesn't quite line up: a back sheet, the photo sheet, and a see-through sheet over the lower part
     with the type printed on it (a faint ghost of the same type shows from the sheet below). SHEETS sets how far each one is off */
  .rc-p { --b: clamp(5px, .42vw, 8px); position: relative; display: block; width: 100%; container-type: inline-size; padding: 0; border: 0; border-radius: 0; background: none; text-align: left; color: var(--ink); cursor: zoom-in; -webkit-tap-highlight-color: transparent; }
  .rc-p::before, .rc-s1 { background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='320' height='320'%3E%3Cfilter id='a' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.012 .02' numOctaves='4' seed='8' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 1 0 0 0 0 1 0 0 0 0 .98 1.2 0 0 0 -.42'/%3E%3C/filter%3E%3Cfilter id='b' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='3' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 .35 0 0 0 0 .32 0 0 0 0 .26 0 0 0 .16 -.03'/%3E%3C/filter%3E%3Crect width='320' height='320' filter='url(%23a)'/%3E%3Crect width='320' height='320' filter='url(%23b)'/%3E%3C/svg%3E"), var(--sheet); }
  .rc-p::before { --sheet: rgba(240, 238, 230, .75); content: ""; position: absolute; inset: 0; transform: translate(var(--bx), var(--by)) rotate(var(--br)); box-shadow: 0 0 0 1px rgba(70, 62, 45, .1), 0 14px 24px -18px rgba(60, 50, 30, .45); }
  .rc-s { display: block; padding: var(--b); }
  .rc-s1 { --sheet: rgba(244, 242, 234, .82); position: relative; box-shadow: 0 0 0 1px rgba(70, 62, 45, .1); }
  .rc-s2 { position: absolute; inset: 0; transform: translate(var(--dx), var(--dy)) rotate(var(--dr)); }
  .rc-s2::before { background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='320' height='320'%3E%3Cfilter id='a' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.012 .02' numOctaves='4' seed='8' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 1 0 0 0 0 1 0 0 0 0 .98 1.2 0 0 0 -.42'/%3E%3C/filter%3E%3Cfilter id='b' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='3' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 .35 0 0 0 0 .32 0 0 0 0 .26 0 0 0 .16 -.03'/%3E%3C/filter%3E%3Crect width='320' height='320' filter='url(%23b)'/%3E%3C/svg%3E"), rgba(236, 234, 226, .56); content: ""; position: absolute; z-index: -1; left: 0; right: 0; bottom: 0; top: calc(var(--vt) * 100cqw / var(--r)); -webkit-backdrop-filter: blur(2.5px); backdrop-filter: blur(2.5px); box-shadow: 0 0 0 1px rgba(255, 255, 255, .45), 0 0 5px rgba(60, 50, 30, .16); }
  .rc-ph { display: block; overflow: hidden; background: #cbc7ba; aspect-ratio: var(--r); }
  .rc-s2 .rc-ph { background: none; }
  .rc-ph img { display: block; width: 100%; height: 100%; object-fit: cover; }
  .rc-w { display: flex; justify-content: space-between; padding: .3em 0 .32em; font-family: var(--display); font-weight: 400; font-size: clamp(16px, 7cqw, 58px); line-height: 1; text-transform: uppercase; }
  .rc-w i { font-style: normal; }
  .rc-l { display: flex; justify-content: space-between; gap: 5px; padding: clamp(18px, 12cqw, 84px) 0 3px; font-family: var(--display); font-weight: 400; font-size: clamp(10px, 1.9cqw, 13px); line-height: 1.3; }
  .rc-l span:last-child { text-align: right; white-space: nowrap; }
  .rc-s1 .rc-w, .rc-s1 .rc-l { opacity: .3; }                   /* the ghost print */
  .rc-top .rc-s1 .rc-w { opacity: 1; }                          /* name above the photo: printed on the photo sheet itself */
  .rc-top .rc-s2 .rc-w { visibility: hidden; }

  /* photos develop once, the first time you reach them */
  .rc-dev .rc-set .rc-ph img { opacity: 0; filter: sepia(.7) brightness(1.5) contrast(.6); }
  .rc-dev .rc-p.in .rc-ph img { opacity: 1; filter: none; transition: opacity 1.1s ease, filter 2.2s ease .15s; }
  @media (prefers-reduced-motion: reduce) { .rc-dev .rc-set .rc-ph img { opacity: 1; filter: none; } .rc-dev .rc-p.in .rc-ph img, .rc-set { transition: none; } }

  /* opened: the same polaroid, big */
  .lb { touch-action: none; }
  .lb .rc-p { --b: 10px; --vt: 1.02; width: min(calc(100vw - 160px), calc((100vh - 250px) * var(--r)), 1500px); cursor: zoom-out; }   /* the see-through sheet drops below the photo, so the photo is clear */
  .lb .rc-top .rc-s2::before { top: calc(var(--vt) * 100cqw / var(--r) + clamp(26px, 11.4cqw, 94px)); }   /* plus the height of the name above the photo */
  .lb .rc-l { padding-top: 26px; }
  .lb .rc-ph img { max-width: none; max-height: none; transform: none; }

  @media (max-width: 760px) {
    .hero.pt { flex-direction: column; align-items: flex-start; gap: 10px; padding-top: 104px; }
    .rc-switch { gap: 12px 20px; }
    .rc-switch button { font-size: 12px; }
    .rc-set { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 34px 20px; align-items: start; margin: 26px 0 72px; }
    .rc-row { display: contents; }
    .rc-gap { display: none; }
    .rc-soon { grid-column: 1 / -1; }
    .lb .rc-p { width: min(calc(100vw - 32px), calc((100vh - 280px) * var(--r))); --b: 7px; }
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

  // the switch: this set clears off, the next one lands. The address remembers it (recess.html#designs)
  function pick(cat, quick) {
    if (!sets[cat] || cat === now) return;
    var from = sets[now], to = sets[cat]; now = cat;
    tabs.forEach(function (t) { var on = t.dataset.cat === cat; t.setAttribute('aria-selected', on); t.tabIndex = on ? 0 : -1; });
    from.classList.add('out');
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
  function show(i) { at = (i + cards.length) % cards.length; big.innerHTML = cards[at].innerHTML; big.setAttribute('style', cards[at].getAttribute('style').replace(/--vt:[^;]*;?/, '')); big.className = 'rc-p' + (cards[at].classList.contains('rc-top') ? ' rc-top' : ''); }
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

# How far off each stack is, used in turn. vt: where the see-through sheet starts (0 = top of the photo, 1 = bottom); dx dy dr: how far it's moved and tilted; bx by br: the same for the back sheet
SHEETS = [
  { vt: 0.62, dx: '7px',  dy: '9px',  dr: '.45deg',  bx: '-5px', by: '5px',  br: '-.7deg' },
  { vt: 0.44, dx: '-8px', dy: '7px',  dr: '-.35deg', bx: '6px',  by: '-4px', br: '.6deg' },
  { vt: 0.76, dx: '9px',  dy: '12px', dr: '-.5deg',  bx: '-4px', by: '-5px', br: '.5deg' },
  { vt: 0.55, dx: '-6px', dy: '11px', dr: '.4deg',   bx: '7px',  by: '6px',  br: '-.4deg' },
  { vt: 0.30, dx: '8px',  dy: '8px',  dr: '.3deg',   bx: '-7px', by: '3px',  br: '-.8deg' }
]
shape = lambda do |(file, _, crop)|
  next crop.split('/').map(&:to_f).reduce(:/) if crop
  pw, ph = `sips -g pixelWidth -g pixelHeight "#{File.join(SITE, 'images/recess', file)}"`.scan(/pixel(?:Width|Height): (\d+)/).flatten.map(&:to_f)
  pw / ph
end
left = PICS.map { |p| p + [nil] * (3 - p.size) + [shape.(p)] }   # [file, place, crop, shape]
pic_rows = []
until left.empty?
  pic_rows << LAYOUT[pic_rows.size % LAYOUT.size].flat_map do |spot|
    next [nil] if spot.zero? || left.empty?
    next [[left.shift, 1]] if spot == 1
    wide = left.first(6).index { |p| p[3] > 1.2 }                 # a wide spot waits for a landscape photo; none close by = a normal one and a gap
    wide ? [[left.delete_at(wide), 2]] : [[left.shift, 1], nil]
  end
end
n = 0
pic_rows = pic_rows.map do |row|
  cells = row.map do |c|
    next '        <div class="rc-cell rc-gap" aria-hidden="true"></div>' unless c
    (file, place, _, r), span = c
    path = File.join(SITE, 'images/recess', file)
    n += 1
    num = format('%02d', n)
    city, country = place.split(/,\s*/, 2)
    word = %(<span class="rc-w" aria-hidden="true">#{city.chars.map { |ch| "<i>#{ch == ' ' ? '&nbsp;' : esc(ch)}</i>" }.join}</span>)
    photo = %(<span class="rc-ph"><img src="images/recess/#{file}?v=#{File.mtime(path).to_i.to_s(36)}" alt="Photo #{num}, #{esc(place)}" loading="lazy"></span>)
    small = %(<span class="rc-l"><span>[#{num}]<br>#{esc(country.to_s)}</span><span>Jessica Baker<br>okjess.com</span></span>)
    order = ->(pic) { n.odd? ? word + pic + small : pic + word + small }
    sheets = %(<span class="rc-s rc-s1">#{order.(photo)}</span><span class="rc-s rc-s2" aria-hidden="true">#{order.('<span class="rc-ph"></span>')}</span>)
    off = SHEETS[(n - 1) % SHEETS.size].map { |k, v| "--#{k}:#{v}" }.join(';')
    %(        <div class="rc-cell" style="--c:#{span}"><button class="rc-p#{' rc-top' if n.odd?}" type="button" style="--r:#{r.round(4)};#{off}" aria-haspopup="dialog">#{sheets}</button></div>)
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
      <div class="rc-switch" role="tablist" aria-label="Category">
        <button type="button" role="tab" data-cat="pics" aria-controls="rc-pics" aria-selected="true">Pics</button>
        <button type="button" role="tab" data-cat="illustrations" aria-controls="rc-illustrations" aria-selected="false" tabindex="-1">Illustrations</button>
        <button type="button" role="tab" data-cat="designs" aria-controls="rc-designs" aria-selected="false" tabindex="-1">Designs</button>
      </div>
    </section>

    <!-- Photos are listed in PICS in _build/recess.rb -->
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
recess = title_in_margins(recess)
File.write(File.join(SITE, 'recess.html'), arrows(recess))
puts "recess.html  #{recess.bytesize / 1024} KB"
