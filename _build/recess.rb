# ===== Recess: Jess's own work. One page, three categories (pics, illustrations, designs) picked at the top =====
# Loaded by build.rb. Photos live in images/recess/.
#
# To add a photo: put the file in images/recess/ and add a line to PICS, in the order you want them seen:
#   ['file.jpg', 'City, Country']                shape comes from the photo; an optional 3rd value ('4/5', '1/1', '3/2') crops it
# The page lays them out by itself with LAYOUT, repeated for as many photos as there are.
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

  /* the polaroid: a sheet of tracing paper with a thin border, the place spread across it and small print underneath */
  .rc-p { position: relative; display: block; width: 100%; container-type: inline-size; padding: clamp(5px, .42vw, 8px); border: 0; border-radius: 0; text-align: left; color: var(--ink); cursor: zoom-in; -webkit-tap-highlight-color: transparent;
    background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='320' height='320'%3E%3Cfilter id='a' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.012 .02' numOctaves='4' seed='8' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 1 0 0 0 0 1 0 0 0 0 .98 1.2 0 0 0 -.42'/%3E%3C/filter%3E%3Cfilter id='b' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='3' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 .35 0 0 0 0 .32 0 0 0 0 .26 0 0 0 .16 -.03'/%3E%3C/filter%3E%3Crect width='320' height='320' filter='url(%23a)'/%3E%3Crect width='320' height='320' filter='url(%23b)'/%3E%3C/svg%3E"),
      linear-gradient(160deg, rgba(251, 249, 241, .56), rgba(244, 241, 231, .4));
    box-shadow: inset 0 0 0 1px rgba(255, 255, 255, .6), 0 1px 2px rgba(60, 50, 30, .1), 0 16px 26px -20px rgba(60, 50, 30, .4); }
  .rc-ph { display: block; overflow: hidden; background: #cbc7ba; }
  .rc-ph img { display: block; width: 100%; height: auto; aspect-ratio: var(--r); object-fit: cover; }
  .rc-w { display: flex; justify-content: space-between; padding: .32em 0 .34em; font-family: var(--display); font-weight: 400; font-size: clamp(15px, 5.6cqw, 46px); line-height: 1; text-transform: uppercase; }
  .rc-w i { font-style: normal; }
  .rc-l { display: flex; justify-content: space-between; gap: 5px; padding: 5px 0 clamp(12px, 4cqw, 26px); font-family: var(--display); font-weight: 400; font-size: clamp(10px, 1.75cqw, 13px); line-height: 1.35; }
  .rc-w + .rc-l { padding-top: 0; }
  .rc-l span:last-child { text-align: right; white-space: nowrap; }

  /* photos develop once, the first time you reach them */
  .rc-dev .rc-set .rc-ph img { opacity: 0; filter: sepia(.7) brightness(1.5) contrast(.6); }
  .rc-dev .rc-p.in .rc-ph img { opacity: 1; filter: none; transition: opacity 1.1s ease, filter 2.2s ease .15s; }
  @media (prefers-reduced-motion: reduce) { .rc-dev .rc-set .rc-ph img { opacity: 1; filter: none; } .rc-dev .rc-p.in .rc-ph img, .rc-set { transition: none; } }

  /* opened: the same polaroid, big */
  .lb { touch-action: none; }
  .lb .rc-p { width: min(calc(100vw - 160px), calc((100vh - 190px) * var(--r)), 1500px); padding: 10px; cursor: zoom-out; }
  .lb .rc-ph img { max-width: none; max-height: none; transform: none; }

  @media (max-width: 760px) {
    .hero.pt { flex-direction: column; align-items: flex-start; gap: 10px; padding-top: 104px; }
    .rc-switch { gap: 12px 20px; }
    .rc-switch button { font-size: 12px; }
    .rc-set { display: grid; grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 34px 20px; align-items: start; margin: 26px 0 72px; }
    .rc-row { display: contents; }
    .rc-gap { display: none; }
    .rc-soon { grid-column: 1 / -1; }
    .lb .rc-p { width: min(calc(100vw - 32px), calc((100vh - 240px) * var(--r))); padding: 7px; }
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
    %(        <div class="rc-cell" style="--c:#{span}"><button class="rc-p" type="button" style="--r:#{r.round(4)}" aria-haspopup="dialog">#{n.odd? ? word + photo : photo + word}#{small}</button></div>)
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
