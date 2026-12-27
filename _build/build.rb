# Builds every project page from the Noko template (head/CSS, header, footer and scripts are copied as-is).
# Usage: ruby build.rb <site folder>
SITE = ARGV[0] or abort 'site folder?'
CDN  = 'https://framerusercontent.com/images/'

# Changes applied to both the homepage and the project-page template (shared CSS and scripts)
PATCHES = [
  # phones: every project is its own card with a line on top; cards pin and the next one slides over (like desktop rows)
  ["    .row, .row.flip { position: static; grid-template-columns: 1fr; row-gap: 28px; padding: 20px var(--pad) 28px; }\n",
   "    .row, .row.flip { display: contents; }   /* phones: one project per screen-wide card, and each card stacks over the last as you scroll */\n" \
   "    .row > .work { position: sticky; top: 0; background: var(--bg); padding: 20px var(--pad) 28px; border-top: var(--hair); }\n" \
   "    .whead + .row > .work:first-child { border-top: 0; }\n" \
   "    @media (prefers-reduced-motion: reduce) { .row > .work { position: static; } }\n"],
  ["      var size = vw * (parseFloat(box.getAttribute('data-w')) || 1) * 100 / ink;   // data-w: share of the screen width the name should span\n",
   "      var size = vw * (parseFloat(box.getAttribute('data-w')) || 1) * 100 / ink;   // data-w: share of the screen width the name should span\n" \
   "      var ref = box.getAttribute('data-ref');                                    // data-ref: size the title as if it read this text (Contact matches Agency + Client Work)\n" \
   "      if (ref) { var rf = ctx.measureText(ref[0]), rl = ctx.measureText(ref[ref.length - 1]); size = vw * 100 / (ctx.measureText(ref.slice(0, -1)).width - 6 * (ref.length - 1) + rl.actualBoundingBoxRight + rf.actualBoundingBoxLeft); }\n" \
   "      var capM = parseFloat(box.getAttribute('data-max-m'));                      // data-max-m: largest size on phones, so page titles stay modest there\n" \
   "      var capped = capM && vw <= 760 && size > capM; if (capped) size = capM;\n"],
  ["      var pad = box.hasAttribute('data-pad') ? vw * 0.0195 : 0; ", "      var pad = box.hasAttribute('data-pad') ? vw * 0.0195 : (capped ? 16 : 0); "],
  # lighter dimming on project pictures when the header passes over them
  ['  .shot::after, .tile::after { content: ""; position: absolute; inset: 0; background: rgba(0, 0, 0, .4); opacity: 0; transition: opacity .3s ease; pointer-events: none; }',
   '  .shot::after, .tile::after { content: ""; position: absolute; inset: 0; background: rgba(0, 0, 0, .16); opacity: 0; transition: opacity .3s ease; pointer-events: none; }'],
  ["    var px = 0, py = 0, cx = 0, cy = 0, shown = false, arrow = false, diff = false, red = false, last = 0;\n",
   "    var px = 0, py = 0, cx = 0, cy = 0, shown = false, arrow = false, diff = false, red = false, last = 0;\n" \
   "    var tx = 0, ty = 0, mag = null;                 // where the dot is heading (pulled gently toward a link or button)\n"],
  ["      if (rd !== red) { red = rd; cursor.classList.toggle('red', rd); }\n",
   "      if (rd !== red) { red = rd; cursor.classList.toggle('red', rd); }\n" \
   "      tx = px; ty = py;\n" \
   "      var m = (!inWorks && el && el.closest) ? el.closest('a:not(.work), button, label, input, textarea, select') : null;\n" \
   "      if (m && m.closest('.shot, .lb, .ag-tile, .rc-p')) m = null;\n" \
   "      if (!m && mag && !inWorks && !mag.matches('label, input, textarea, select')) {   // sticky: stay locked until the pointer is clearly past the link\n" \
   "        var sr = mag.getBoundingClientRect(); if (px > sr.left - 10 && px < sr.right + 10 && py > sr.top - 10 && py < sr.bottom + 10) m = mag;\n" \
   "      }\n" \
   "      if (m !== mag) { mag = m; cursor.classList.toggle('mag', !!m); }\n" \
   "      if (m && !m.matches('label, input, textarea, select')) {   // fields only get the little grow, no pull\n" \
   "        var mr = m.getBoundingClientRect();\n" \
   "        if (mr.width < 420 && mr.height < 140) { tx = px + (mr.left + mr.width / 2 - px) * 0.62; ty = py + (mr.top + mr.height / 2 - py) * 0.62; }\n" \
   "      }\n"],
  ["      cx += (px - cx) * k; cy += (py - cy) * k;\n",
   "      if (mag) k = 1 - Math.exp(-dt / (TAU * 0.45));   // locked on: the dot settles onto the link quickly\n" \
   "      cx += (tx - cx) * k; cy += (ty - cy) * k;\n"],
  ["  .cursor.on { opacity: 1; }\n",
   "  .cursor.on { opacity: 1; }\n" \
   "  .cursor .dot { transition: background-color .2s ease, transform .35s cubic-bezier(.2, .7, .2, 1); }\n" \
   "  .cursor.mag .dot { transform: scale(1.7); }          /* over something clickable: the dot grows slightly */\n" \
   "  .links a, .f-info a, .whead a, .ct-mail, .nf a, .nbtn, .pill { position: relative; }\n" \
   "  .links a::after, .f-info a::after, .whead a::after, .ct-mail::after, .nf a::after, .nbtn::after, .pill::after { content: \"\"; position: absolute; inset: -16px -12px; }   /* a bigger area to click, so the lock-on never slips off */\n  .pill::after { inset: -10px; }\n"],
  ["      btn.textContent = open ? 'Close' : 'Menu';\n",
   "      if (open) btn.innerHTML = '<svg class=\"xic\" viewBox=\"0 0 20 20\" fill=\"none\" stroke=\"currentColor\" stroke-width=\"1.1\" aria-hidden=\"true\"><path d=\"M3.5 3.5l13 13M16.5 3.5l-13 13\"/></svg>'; else btn.textContent = 'Menu';\n" \
   "      btn.classList.toggle('x', open); btn.setAttribute('aria-label', open ? 'Close menu' : 'Menu');\n"],
  ["  .nbtn { border: 0; background: none; padding: 0; font: inherit; color: var(--fg); text-transform: uppercase; cursor: pointer; }\n",
   "  .nbtn { border: 0; background: none; padding: 0; font: inherit; color: var(--fg); text-transform: uppercase; cursor: pointer; }\n" \
   "  .nbtn.x { line-height: 0; }\n  .nbtn .xic { display: block; width: 17px; height: 17px; transform: translateY(calc(8.5px - .35em)); }   /* the close x: thin drawn lines, centred on the capital letters of the menu */\n"],
  # bigger arrows on the pill buttons (Link, email)
  ["  .pill:hover { background: var(--fg); color: var(--bg); }\n",
   "  .pill:hover { background: var(--fg); color: var(--bg); }\n" \
   "  .pill .arw { display: block; width: 1.3em; height: 0.8em; flex: none; }   /* the arrow, drawn bold and larger than the text */\n"],
  # cursor: the arrow only shows on an image or in the gap between images, never over the header/menu
  ["      var inWorks = !!(el && el.closest && el.closest('#works, .arrow-zone'));     // the arrow stays an arrow through the whole works section\n" \
   "      var a = !!(el && el.closest && el.closest('.shot'));             // ...and blends ('difference') over the images\n",
   "      var inHead = py <= headerBar.getBoundingClientRect().bottom + 6;   // never an arrow over the logo, tagline or menu\n" \
   "      var a = !inHead && !!(el && el.closest && el.closest('.shot'));   // on an image: arrow, blended ('difference')\n" \
   "      var onText = !!(el && el.closest && el.closest('.t, .tags, .whead, .lab, .body-copy, .pill, .meta, a.work .t'));\n" \
   "      var inWorks = !inHead && (a || (!onText && betweenShots()));       // ...and in the gap between two images\n" \
   "      if (worksLine && py <= worksLine.getBoundingClientRect().bottom) { a = false; inWorks = false; }   // homepage: always a dot above the line under Selected Works\n"],
  # bigger footer links and project tags
  ["  .f-info a:hover { text-decoration: underline; text-underline-offset: 3px; }\n",
   "  .f-info a:hover { text-decoration: underline; text-underline-offset: 3px; }\n" \
   "  .f-info { font-size: 13px; gap: 7px; }\n" \
   "  .work .tags, .g .meta .tags, body .more .work .tags { font-size: 12px; gap: 0 12px; margin-top: 4px; }\n"],
  ["    function check() {\n",
   "    var headerBar = document.querySelector('header');\n" \
   "    var worksLine = document.querySelector('#works > .whead');\n" \
   "    function betweenShots() {                       // is the pointer in the gap with an image on both sides (left+right or above+below)?\n" \
   "      var G = Math.max(24, window.innerWidth * 0.02), shots = document.querySelectorAll('.shot');\n" \
   "      var L = false, R = false, U = false, D = false;\n" \
   "      for (var i = 0; i < shots.length; i++) {\n" \
   "        var r = shots[i].getBoundingClientRect();\n" \
   "        if (py >= r.top && py <= r.bottom) { if (r.right <= px && px - r.right <= G) L = true; if (r.left >= px && r.left - px <= G) R = true; }\n" \
   "        if (px >= r.left && px <= r.right) { if (r.bottom <= py && py - r.bottom <= G) U = true; if (r.top >= py && r.top - py <= G) D = true; }\n" \
   "      }\n" \
   "      return (L && R) || (U && D);\n" \
   "    }\n" \
   "    function check() {\n"],
]
ARROW_SVG = %(<svg class="arw" viewBox="0 0 34 20" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="square" aria-hidden="true"><path d="M1 10h30M22 2l9 8-9 8"/></svg>)
MOBILE_MENU = File.read(File.join(__dir__, 'mobilemenu.html'), encoding: 'UTF-8')   # phones + tablets: full-screen menu page
SOUNDS_JS = File.read(File.join(__dir__, 'sounds.html'), encoding: 'UTF-8')   # soft hover ticks and click pops
SPIN_JS = File.read(File.join(__dir__, 'spin.html'), encoding: 'UTF-8')   # cursor easter egg: circle the mouse and it becomes the spinning logo
PLAY_NAME = 'Rooms'   # the name of the personal work page (was Recess): its title, photo cards, menu link and address all follow this
PLAY_SLUG = PLAY_NAME.downcase.gsub(/[^a-z0-9]+/, '-')
RECESS_LIVE = true   # true = this page joins the menu and sitemap, and Google may list it. Off while it still has placeholder photos.
MENU_LINK = %(\n        <li><a href="agency-client-work.html">Agency + Client</a></li>) + (RECESS_LIVE ? %(\n        <li><a href="#{PLAY_SLUG}.html">#{PLAY_NAME}</a></li>) : '')
ICONS = %(<link rel="icon" href="favicon.ico" sizes="48x48">\n<link rel="icon" href="favicon-96.png" type="image/png" sizes="96x96">\n<link rel="icon" href="favicon.svg" type="image/svg+xml">\n<link rel="icon" href="apple-touch-icon.png" type="image/png" sizes="180x180">\n<link rel="apple-touch-icon" href="apple-touch-icon.png">\n)   # tab icon = the asterisk logo
def arrows(s)
  s = s.sub('</head>') { ICONS + '</head>' } unless s.include?('favicon.svg')
  s.gsub(%(<span aria-hidden="true">&rarr;</span>), ARROW_SVG)
   .sub(%r{(<li><a href="(?:index\.html)?#works">Works</a></li>)}) { $1 + MENU_LINK }   # menu link to the Agency + Client Work page
   .sub(%r{\n *<li><a href="(?:index\.html)?#info">Info</a></li>}, '')
   .sub('<a href="https://okjess.com/playground">Playground</a>') { RECESS_LIVE ? %(<a href="#{PLAY_SLUG}.html">#{PLAY_NAME}</a>) : $& }   # footer
   .sub('<li><a href="#contact">Contact</a></li>', '<li><a href="contact.html">Contact</a></li>')
   .sub('</body>') { VIDEO_JS + SPIN_JS + MOBILE_MENU + SOUNDS_JS + '</body>' }   # Info taken out of the menu
end
def patch(src)
  PATCHES.reduce(src) { |s, (from, to)| s.include?(from) ? s.sub(from, to) : abort("patch not found: #{from[0, 60]}") }
end

TPL = patch(File.read(File.join(SITE, 'noko-blind-box_1.html')))

# Homepage: same patches, and project links point at the local pages
home = patch(File.read(File.join(SITE, 'index_1.html')))
  .gsub(%r{https://okjess\.com/(beyond-the-trails|solis|atelier-co|mind-motion|framed-together|collective-moments|corbeau-mocktail-lounge)"}, '\1.html"')

EXTRA_CSS = <<CSS

  /* ===== Added for the other project pages ===== */
  .body-copy + .body-copy { margin-top: 1.1em; }   /* paragraphs that follow each other get a gap */
  h1.wmbox .ch { transition-delay: var(--d, 0ms); }   /* page titles rise as one piece, not letter by letter */
  .hero.pt { padding-top: 200px; padding-bottom: 5vw; }   /* Contact + Agency titles: more room above and below */
  @media (max-width: 760px) { .hero.pt { padding-top: 140px; padding-bottom: 36px; } }
  /* pictures and videos run to the edges of the screen (small gap kept between paired pictures) */
  .hero-media { margin-left: 0; margin-right: 0; }
  .g { padding-left: 0; padding-right: 0; }
  .more .work .t, .more .work .tags { padding-left: 1.95vw; padding-right: 1vw; }   /* the text under the More works pictures stays in line with the page text */
  .ident .lab { font-size: 18px; margin-bottom: 18px; }   /* About / Visual identity / Design */
  @media (max-width: 760px) { .intro.ident { padding: 9vh var(--pad) 6vh; } }   /* phones: same left edge as every other section */
  .g.one { grid-template-columns: 1fr; }
  .g.nat { display: flex; align-items: flex-start; }
  .g.nat .shot { flex: var(--r) 1 0; min-width: 0; }
  .g.one .shot, .g.nat .shot { background-size: cover; }
  .g.solo { justify-items: center; }
  .g.solo .shot { width: min(100%, calc(100vh * var(--r))); }   /* a squarer picture on its own: at most one screen tall */
  @media (max-width: 760px) {
    .hero-media { margin-left: 0; margin-right: 0; }
    .g { padding-left: 0; padding-right: 0; }
    .more .work .t, .more .work .tags { padding-left: var(--pad); }
    .ident .lab { font-size: 16px; margin-bottom: 12px; }
    .g.nat { flex-direction: column; }
    .g.nat .shot { flex: none; width: 100%; }
    .g.solo .shot { width: 100%; }
  }
CSS

# Click a picture on a work page to see it full size. Arrow keys / side arrows move between pictures, Esc or a click closes.
LIGHTBOX_CSS = <<CSS
  .hero-media[style] { background-image: var(--img); }   /* the top box shows its photo */
  .zoomable { cursor: zoom-in; }
  .lb { position: fixed; inset: 0; z-index: 9000; background: rgba(218, 218, 218, .96); display: grid; place-items: center;
        opacity: 0; visibility: hidden; transition: opacity .35s ease, visibility 0s .35s; }
  .lb.open { opacity: 1; visibility: visible; transition: opacity .35s ease; }
  .lb img { max-width: calc(100vw - 160px); max-height: calc(100vh - 120px); object-fit: contain; display: block;
            transform: scale(.97); transition: transform .5s cubic-bezier(.2, .7, .2, 1); }
  .lb.open img { transform: none; }
  .lb button { position: absolute; background: none; border: 0; padding: 18px; color: var(--fg); font: inherit; font-size: 12px; text-transform: uppercase; letter-spacing: .02em; }
  .lb .x { top: 14px; right: 14px; }
  .lb .pv, .lb .nx { top: 50%; transform: translateY(-50%); }
  .lb .pv { left: 10px; } .lb .nx { right: 10px; }
  .lb .pv svg, .lb .nx svg { width: 34px; height: 20px; display: block; }
  .lb .pv svg { transform: scaleX(-1); }
  .lb .n { position: absolute; bottom: 22px; left: 50%; transform: translateX(-50%); font-size: 12px; color: var(--fg); }
  @media (max-width: 760px) { .lb img { max-width: calc(100vw - 32px); max-height: calc(100vh - 160px); } .lb .pv, .lb .nx { top: auto; bottom: 8px; transform: none; } }
CSS

LIGHTBOX_HTML = <<~H.chomp
  <div class="lb" id="lb" role="dialog" aria-modal="true" aria-label="Picture" aria-hidden="true">
    <img alt="">
    <button class="x" type="button">Close</button>
    <button class="pv" type="button" aria-label="Previous picture">#{ARROW_SVG}</button>
    <button class="nx" type="button" aria-label="Next picture">#{ARROW_SVG}</button>
    <span class="n"></span>
  </div>
  <script>
  (function () {
    var lb = document.getElementById('lb'), im = lb.querySelector('img'), n = lb.querySelector('.n');
    var shots = [].slice.call(document.querySelectorAll('main .shot')).filter(function (s) { return !s.closest('a') && (s.getAttribute('style') || '').indexOf('url(') > -1; });
    var at = 0;
    function src(s) { var u = s.getAttribute('style'); u = u.slice(u.indexOf('http')); u = u.slice(0, u.search(/['")]/)); return u.split('?scale-down-to=')[0] + '?scale-down-to=2048'; }
    function show(i) { at = (i + shots.length) % shots.length; im.src = src(shots[at]); n.textContent = (at + 1) + ' / ' + shots.length; }
    function open(i) { show(i); lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false'); document.documentElement.classList.add('lb-on'); }
    function close() { lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true'); document.documentElement.classList.remove('lb-on'); }
    shots.forEach(function (s, i) { s.classList.add('zoomable'); s.addEventListener('click', function () { open(i); }); });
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
H

head   = TPL[/\A.*?(?=<\/style>)/m]
header = TPL[/<header>.*?<\/header>/m]
tail   = TPL[/<footer id="contact">.*\z/m]

# id => [width, height]
def img(id, w, h, max = 2048)
  q = w > max ? "?scale-down-to=#{max}" : ''
  { url: CDN + id + q, r: w.to_f / h }
end

P = {
  'noko-blind-box' => {
    title: 'Noko Blind Box', thumb: 'images/noko-blind-box.jpg', tags: %w[Packaging Branding Storytelling Web], lab2: 'Visual identity',
    link: 'noko/index.html',   # the new NOKO site on okjess.com
    about: "Noko represents the intersection of art, animal rehabilitation, and simplicity. It is a blind box series that focuses on one area of rehabilitation at a time, highlighting a curated group of endangered animals. With every purchase, 30% is donated directly toward conservation efforts supporting these species. What sets Noko apart is its approach to the blind box format. These are not mass produced collectibles; each figure is individually hand sculpted and painted, positioning the project firmly within the realm of art. Every piece is created with intention, skill, and time, elevating the figures into high end, collectible artworks rather than disposable novelties. Noko is designed to be a one time, meaningful interaction, an experience that extends beyond the purchase itself. It offers a lasting sense of connection, allowing the buyer to feel part of a greater mission rooted in care, awareness, and impact.",
    ident: "Noko’s visual identity blends hand drawn logos, headers, and iconography with clean minimalism to reflect both playfulness and the seriousness of animal rehabilitation. Gradients, made using personal photography, paired with black and white backgrounds create a sense of clarity and cleanliness.  Animal icons function as modular logos, used alongside the Noko name to give each species its own distinct identity. The consistent square palettes across deliverables reinforce the idea of a limited, curated collection. Within this project, the Seaside Collection is the current drop, while others remain archived.  A recurring motif is “blob tracking,” seen in connecting square elements across the website. This acts as an abstract, modern visualization of rehabilitation; linking the purchase to the animal, the animal to its rehabilitator, and ultimately back to nature. It also nods to the reality of these species being so rare that they must be carefully tracked and monitored.",
    process: 'Process: Spanning September 1st-April 17',
    four: [['zhPPJS3ymrXa8C1k9OmlylJk4.png',1452,1428],['PQa88D9IjPAQpluMvKxLK2oFMU.png',1452,1432],['6HQBccjd2L7K6vzQIW1lGSsDrk.png',1214,1214],['TYAGzbZZjw9sOtofVdI8T2q86yA.png',1536,1366]],
    two:  [['WxfSwRuSGW96nqkYvz0MiJ7JoQ.png',1942,1090],['5wdKvjyPXQ9V5ylH11YoUAWDkJA.png',1758,1512]],
    strip:[['gLpfsoqFLWqz6B3sjWm0MLleNE.png',1838,1220],['P31JwueR6hdPjYsHDjKG2JMsd0.png',1834,1220],['L2J6on1uPXWQBpqwcZVKEccn4Zs.png',1836,1216],['zqJR88mW7nDlPouPc4kJNK2bA.png',1834,1220],['atUAQNyHEifW9AmUl7UrxIqgw.png',2070,1374]],
  },
  'beyond-the-trails' => {
    title: 'St. Jacobs Antiques Market', thumb: 'images/st-jacobs-antiques-market.jpg', tags: %w[Branding Storytelling Print], lab2: 'Visual identity',
    link: 'https://www.stjacobsantiquesmarket.com/',
    about: "For St. Jacobs Market, refined and minimal brand collateral was designed, including business cards, merchandise, and a website, working within an existing brand identity. The goal was to apply the system in a clean, modern way across print, signage, and digital touchpoints while preserving the character, charm, and uniqueness of the market. Rooted in discovery, history, and curiosity, the collateral reflects the market’s layered identity in a contemporary and approachable way.",
    ident: "The existing colour palette was applied consistently across all deliverables to create a cohesive system for print, merchandise, and digital collateral. The dark, muted base establishes a sense of depth and refinement that supports the market’s atmosphere of discovery, while orange accents are used strategically to draw attention and add energy within a minimal layout. Clean, modern sans serif typography ensures clarity and legibility across business cards, merchandise, signage, and the website. The website incorporates motion and interaction to echo the experience of exploring the market, guiding users through content while maintaining readability and visual impact. Together, these elements allow the collateral to feel modern and functional while still aligning with the market’s historic character.",
    process: 'Process- ad, apparel',
    four: [['2IeBml8NLuZLpEXWqPm5Bohs.jpg',4000,3000],['4MISSi7GskVUY1B09sI2AgbCLg.jpg',2179,2178],['DDkUl6kRrayUWHmO3xDbfNmdFnY.png',4000,3000],['Bna8O8q7j995EUAmSjo1JeZ3tbY.jpg',3000,2250]],
    two:  [['ugTk4wfaEe8cGEmCP9GTwx4Tv8.jpg',2880,1620],['l5koY4IX1v4JmjrOQD41Sv7Fst4.jpg',2210,1711]],
    strip:[['eNh3O7kfGblF7HZPNznLsK7Ao8.jpg',2030,1252],['tRAM07JN8PA0KvwFWSBqMNSD8I.jpg',986,928]],
  },
  'solis' => {
    title: 'Control Room', thumb: 'images/control-room.jpg', tags: ['Title Sequence','Motion','Illustration','Storytelling'], lab2: 'Design',
    link: 'https://www.youtube.com/watch?v=262m5Q-wdHc',
    about: "The title sequence for Control Room introduces viewers to a world of growing paranoia, where a man (Donald Glover) realizes he is being watched and anyone he tells mysteriously disappears. Through minimalist visuals and symbolic imagery, the sequence hints at surveillance, disappearance, and the character’s spiraling uncertainty, drawing the audience into the unsettling and mysterious tone of the show. Music used in sequence is 'I Killed You' by Tyler the Creator, 2024.",
    ident: "The sequence uses simple illustrations, icons, and typography to make the fast pace of the story digestible while maintaining a sense of unease. A restricted palette of off-white, black, and red reinforces tension and urgency. Symbolic elements like cameras, eyes, birds, and signals hint at surveillance and disappearance, creating a visual language that supports the narrative while keeping the viewer engaged. The design balances clarity with suspense, making complex themes approachable without losing the show’s eerie, offbeat tone.",
    process: 'Process- storyboards, illustration, logo + cast ideas',
    four: [['SzsDJHPAmNKsB4VsCI4iDhI3tWU.png',4000,4000],['yxBPnNso02DScQP0h6bRcIZaDtc.png',5092,5123],['SXb6fmJaPSQd1OdnqWJ3VKv8NPo.png',3000,2300],['cRrBoQvUI4f7AIlOp5rFugeBi4.png',3823,3823]],
    two:  [['qpXKkR5m9VQgPHJWZgKHY9Is4zA.png',10007,5123],['2A2LMbmpBpAZjxBuE1iiOwRR4J8.png',9151,5842]],
    strip:[['z9mK2lrSM3LmBLChxFEuj1mMHRY.jpg',2002,1600],['NpEBCn3suUiRCa9HUn1MkYgzoi0.jpg',795,708],['3DhOo99Km1dVdGOBnkTvcwEv2g.jpg',1110,726],['ygKZhsdonDect7dj47nZSFhXc.jpg',1632,907]],
  },
  'atelier-co' => {
    title: 'Tipsy Tonic Kombucha', thumb: 'images/tipsy-tonic-kombucha.jpg', tags: %w[Branding Packaging Illustration], lab2: 'Visual identity',
    link: nil,
    about: "Tipsy Tonic is a hard kombucha packaging concept designed to bring playful storytelling and clean ingredients together in a crowded alcohol market. The brand balances fun and purity, using bold visuals to stand out on shelf while staying aligned with Lobo Co’s values of artisanal quality, vibrant narratives, and natural refreshment. Each can introduces a flavour as its own small story, inviting curiosity and a sense of lighthearted adventure.",
    ident: "The packaging system combines bright mesh gradients, playful animal illustrations, and hand drawn fruit motifs to create a cohesive yet expressive visual family. Saturated colours and wavy, energetic typography reinforce the brand’s youthful and spirited tone, while illustrated fruits add appetite appeal and vibrancy. Animal characters interact with the ingredients to introduce motion and personality, making each flavour feel alive. Visual cues also tie flavours to their regions of origin through researched symbolism, adding depth and intention to the storytelling. The design balances clarity and boldness, turning each can into a lively, sensory experience rather than just a label.",
    process: 'Process- original idea, sketches, refined idea, mockup example',
    four: [['alPzAolEgDiwT5C067gqOMRIxc.png',888,888],['AwzBWDder3tUyuHNNoFWpxzE2Y.png',1032,1068],['SQpTSrJjf0mOXow2BKxFVl2qFU.png',1516,1494],['IzYhYRDgo5eaVXAiHn6EzK2t2A.png',4000,2668]],
    two:  [['qXT2mj9AnOc9z98lDacys84ZI.png',2374,1506]],   # billboard photo removed (Jess)
    strip:[['vGRDP7dXnsy2FFsV2qG68mO30.jpg',1068,1064],['LW1l0a03ByxtJbmAggCxIH3XJs.jpeg',3024,4032],['h2KNWowqLB5X2C2Yoo7OSFOiF5w.png',4000,4000],['6l5WMn2Xr8c9Zfn2wIG9HQmqwc.jpg',4000,3000]],
  },
  'mind-motion' => {
    title: 'Rationed Recipes Cookbook', thumb: 'images/rationed-recipes-cookbook.jpg', tags: %w[Print Photography Editorial], lab2: 'Design',
    link: nil,
    about: "Rationed Recipes is more than a cookbook, it's an immersive exploration of Polish cuisine and history under communism. Inspired by 1970s Polish food newspapers, it showcases traditional dishes while tracing the evolution of rationing and the broader political landscape from the post World War II era to the late 1980s, including the Solidarity movement. The book is structured around Kartki, the ration cards that dictated what families could eat, highlighting resilience and creativity in the face of scarcity.",
    ident: "The design balances brutalist layouts with precise typography and a monochrome palette, punctuated by selective pops of colour in stamps and numbers. The physical book features a translucent vellum cover, allowing Polish translations and underlying details to peek through, creating a layered, tactile experience. Each spread maintains historical accuracy while remaining visually clear, turning recipes and archival context into a cohesive, immersive experience that is both authentic and striking.",
    process: 'Process- original concept, photography, layout',
    four: [['VUym0uT3rZ6XYMUNhwBQEU8lNpI.jpg',4000,3000],['v8OzxTYLAihAxJr3wJcx6iCMpUQ.jpg',4000,3000],['PEs10xalvp4xdRoBc9FAzIZCcgY.jpg',4000,3000],['fGWSVznKQo7PMrNUOb57Hllv47g.jpg',4000,3000]],
    two:  [['uawJ4DmHYMVtqWM3PEd334Prjw.jpg',4000,3000],['Iu43CzAN0dBzyXM1DNT6uNHnSpA.jpg',7052,5870]],
    strip:[['IiWwMYxSbTipTlgjZ1vbIAYVg80.jpg',2448,1330],['dYPRBec4qmRdhIzZNX6fU3Had48.jpg',5184,3456],['TDJrn1Uo5KIazmSnksCNhOivXE.jpg',2424,1554],['FtCnWPvt9vNpGlFFX4sNj2lT85w.jpeg',3024,4032]],
  },
  'framed-together' => {
    title: 'Forme Magazine', thumb: 'images/forme-magazine.jpg', tags: %w[Photography Branding Editorial], lab2: 'Design',
    link: nil,   # site link hidden for now (was the Figma prototype: https://www.figma.com/proto/F06HMTQ8OTbR3jCjiYIqTQ/FINAL-FORME-APP?node-id=17-29&t=2sdUy4GaW9O25smD-1)
    about: "FORME Magazine celebrates art, antiques, and Canadiana through storytelling that reveals the history and beauty behind each object. Each issue explores a different theme, from decaying artifacts to sentimental treasures, creating an experience that is both educational and visually engaging. The magazine invites readers to discover the stories behind these pieces while enjoying a dynamic and thoughtfully curated visual journey. Extending this experience, the app prototype offers a more immersive way to engage with each artifact beyond the printed page. Users can explore objects in 360 degrees, uncover additional context, and examine details that might otherwise go unnoticed. The platform itself allows for the creation of personalized collections, encouraging deeper connections with selected pieces, while intuitive navigation by issue keeps the archive organized and accessible. With updates on newly released editions, the app ensures readers remain connected to the evolving world of FORME.",
    ident: "The magazine combines bold typography, dramatic photography, and intentionally offbeat layouts to balance clarity with visual intrigue. Some spreads feature singular, cut-out images paired with playful type, while others use unique layouts to maintain reader engagement and deliver information in a clean, approachable way. Each design choice reinforces FORME’s mission to be educational, visually compelling, and fun, transforming every feature into a striking exploration of history and aesthetics.",
    process: 'Covers + spreads close up',
    four: [['YnkxT0DIwTVpRA2o8RiOpUNMAM.png',2099,2099],['GJBQuZo4G19OCk63tP3KKQgJwY.png',3441,3193],['sIiiPURt9Jfhlu4tvO1Cews2p0.png',3321,3042],['j4JDmNE9ryEYcEMDWp8smq7NbcQ.png',2751,2751]],
    two:  [['nghEKHyQVOvnwvRgpaEYH38aTLs.png',5000,3335],['XvPmvAN9y0URA1Fd4gPjj2Fxcuc.jpg',1725,1294]],
    strip:[['aUrKFYo7E6AliI3getxusRjGg.jpg',2700,3675],['QY2PBLyqIADGSgG0e6isu1VN0.jpg',2700,3675],['tkwSXd8wRNZRJaJqjXKgejPWODI.jpg',5400,3675],['lyfzwT6TG8TvHeSVW3S0sLF4jA.jpg',5400,3675],['3EZ4yHVeRXgjwu0x1efL2BRmy7E.jpg',5400,3675]],
  },
  'collective-moments' => {
    title: 'Seekers Ageless Expo', thumb: 'images/seekers-ageless-expo.jpg', tags: %w[Motion Branding Web], lab2: 'Visual identity',
    link: 'seekers/index.html',   # the new Seekers site on okjess.com
    about: "Seekers is a travel expo designed for adults 55+ who are adventurous and eager to explore. The event brings together travel partners, inspiring speakers, and unique vendors to spark curiosity and make planning new adventures easy and enjoyable. With a clean, modern identity utilizing a modern logo, bold type, iconography, and a fresh palette, Seekers celebrates meaningful travel, connection, and the joy of discovering the world.",
    ident: "For Seekers, the design spans web, motion, and iconography to create a cohesive and modern visual experience. Original travel photography adds authenticity and a sense of adventure while legibility and clean layouts ensure clarity. The design contrasts with traditional branding for this demographic by embracing a modern, fun, and adventurous tone. Every element from motion interactions to icons and typography feels approachable, inspiring, and judgement free, reflecting the spirit of exploration at any age.",
    process: 'Process- user personas, email, signage, socials',
    four: [['Ay4TyzhHZJuTPuc8rs5uoXIsA.png',4000,3000],['gIWj5KOxO2HmG4lUTJikEI.png',1542,1944],['D9x29X7ls4JDwvl0UiwOjWotWEY.jpg',2226,1538],['LtpGSFxHvmYRAmp3GytcTAXONsQ.png',2024,1672]],
    two:  [['nkzeqA9d1wNhqYAZrPoLls7xNo.png',4000,3000],['pjt0nLXiuBuprTngSwpXqG5gM.png',2211,1821]],
    strip:[['MmGgJsMvBhgRBp0MfPQsSObSBjM.png',4032,2322],['pc5Z0ibGJoNJBfvGkJZZuKXhQ.png',1728,1508],['Zkbfl9FrOhx7TVTzstUzeR3eA.png',1936,978],['FowQ04OyRy45W6l76CBhkcNOt6o.png',4000,3364]],
  },
  'corbeau-mocktail-lounge' => {
    title: 'Corbeau Lounge', thumb: 'images/corbeau-lounge.jpg', tags: %w[Branding Illustration Print Web], lab2: 'Visual identity',
    link: 'corbeau/index.html',   # the new Corbeau site on okjess.com
    about: "Corbeau is an alcohol free 18+ lounge designed as an alternative to traditional nightlife. This project includes branding, print, and web deliverables that support both the physical space and its online presence. Deliverables include the core brand identity, printed menus, signage, and supporting brand materials, along with a website that reflects the tone of the lounge. Together, these elements create a consistent experience across in person and digital touchpoints, clearly communicating what Corbeau is and who it is for.",
    ident: "The visual identity was designed to feel calm, simple, and welcoming. The hand drawn crow icon and watercolor style illustrations were chosen to give the brand a more human and approachable feel. Thin, all caps typography keeps the logo light and understated, while the script style tagline adds softness and personality. These choices were made to reflect the slower, more intentional atmosphere of the lounge and to distinguish Corbeau from louder, more overstimulating nightlife spaces.",
    process: 'Full menu',
    four: [['jC5N3LSAbz6A4A0o2iMos44fDM.png',1440,1922],['YFFD62Q74NHQHZsQT6dY7c4St2g.png',2032,1520],['ZEfY8l2KCGs3EGNvBQByqnGmBDo.png',4000,3000],['RVii4LOMkVWDYcJTV2o7X3rtEM.png',3659,3254]],
    two:  [['A5KqjHA2DelDENFcqqUuaCvC7v8.jpg',2928,3516],['mMJUascu7zbrYJjGQR5zEqJqo.jpg',2839,3435]],
    strip:[['BgD0LQn6a71vKMzEhAIZtxDxFWI.jpg',3024,4032],['FGV5ECMxNvtObdDtYZHEMJLK1o.jpg',3024,4032],['K4F3uFqgUp94ykxuJXVDQKr8M.jpg',3024,4032],['mMJUascu7zbrYJjGQR5zEqJqo.jpg',2839,3435],['dQgF7oBZsTZAi9eo9nVcjUZI3bE.jpg',3024,4032]],
  },
}
ORDER = P.keys
LOCAL_THUMB = P.map { |slug, p| [p[:thumb], slug] }.to_h          # images/x.jpg => slug (homepage used local copies)
P.each_value { |p| p[:thumb] = img(*p[:four][0], 1024)[:url] }    # project thumbnails now load from Framer, like the galleries
# the photo for the big box at the top of a work page: the widest picture from that project
# The preview Framer shows for each project on the homepage (3 are videos). Used on the homepage, in "More works" and at the top of work pages.
ASSETS = 'https://framerusercontent.com/assets/'
PREVIEW = {
  'noko-blind-box'          => [:video, 'Rrg2qJAJHJRopyiIjcKx4pVZ3Ik.mp4', 1920, 1080],
  'beyond-the-trails'       => [:img, 'DZmC0t4OYP21Zn4DN8l0dzW8.jpg', 3000, 2000],
  'solis'                   => [:video, 'mvYza2nC32CUGuQwNNQlFFz6rk.mp4', 1920, 1080],
  'atelier-co'              => [:img, 'znXA7V9IoNEE2ITK3fjLTN8prs.png', 1497, 1089],
  'mind-motion'             => [:img, '0sZoU4Ke1XH732egCRi9G3xR8g.jpg', 4000, 3000],
  'framed-together'         => [:img, 'ESk5wRPZ5dlmidwPPnPVawuwemE.png', 5000, 3335],
  'collective-moments'      => [:video, 'WghI96voPXWWEbDOpue8WxsqISc.mp4', 1000, 1000],
  'corbeau-mocktail-lounge' => [:img, 'ZEfY8l2KCGs3EGNvBQByqnGmBDo.png', 4000, 3000],   # the store sign (Jess's pick; Framer used the pomegranates)
}
def video_tag(id, poster = nil) %(<video src="#{ASSETS}#{id}"#{poster ? %( poster="#{poster}") : ''} muted loop playsinline preload="none" data-auto aria-hidden="true"></video>) end   # poster: the still shows (never a blank box) until the video plays
# a picture box showing the project's preview: still image as the background (also used by the homepage cursor trail), video on top when there is one
# award sticker in a blue wavy seal, top left of the project's preview (homepage only)
BADGE = { 'noko-blind-box' => %(<span class="badge"><img src="images/badges/rgd-2026-honourable-mention-flame.png" alt="RGD 2026 Student Awards, Honourable Mention"></span>) }   # homepage only
def preview_shot(slug, cls = 'shot', max = 1024, badge = false)
  kind, id, w, h = PREVIEW[slug]
  r = w.to_f / h
  shape = cls.include?('hero-media') && r > LANDSCAPE ? "; aspect-ratio:#{format('%.3f', r)}; height:auto" : ''   # landscape top picture: its own shape, not cropped
  if kind == :video
    %(<div class="#{cls}" style="--img:url('#{P[slug][:thumb]}')#{shape}">#{video_tag(id, P[slug][:thumb])}#{badge ? BADGE[slug] : ''}</div>)
  else
    %(<div class="#{cls}" style="--img:url('#{img(id, w, h, max)[:url]}')#{shape}"></div>)
  end
end

# Videos play only while on screen, so the page doesn't download all of them at once
VIDEO_JS = <<~H
  <style>.shot > video { position: absolute; inset: 0; width: 100%; height: 100%; object-fit: cover; display: block; }
  .shot:has(> .badge) { overflow: hidden; isolation: isolate; }   /* the sticker never shows outside its picture, even while the rows slide over each other */
  .shot > .badge { position: absolute; left: 1.5%; top: 13%; width: 34%; aspect-ratio: 1; z-index: 1; pointer-events: none;   /* blue wavy seal with the sticker inside, top left */
                   display: grid; place-items: center; }
  .shot > .badge::before, .shot > .badge::after { content: ""; position: absolute; inset: 0; background: url('images/badges/scallop-light.svg') center / contain no-repeat; z-index: -1; }
  .shot > .badge::after { background-image: url('images/badges/scallop.svg'); z-index: -2; }   /* royal blue copy behind, swaying the other way */
  .shot > .badge img { position: relative; width: 60%; height: auto; display: block; transform: translateX(2%); }
  .shot > .badge::before, .shot > .badge::after { animation: sway 1.6s cubic-bezier(.65, 0, .35, 1) infinite alternate; transform-origin: 50% 50%; }
  .shot > .badge::after { animation-direction: alternate-reverse; }   /* only the blue shape rocks back and forth; the sticker stays still */
  @keyframes sway { from { transform: rotate(-9deg); } to { transform: rotate(9deg); } }
  @media (prefers-reduced-motion: reduce) { .shot > .badge::before, .shot > .badge::after { animation: none; } }   /* the sticker, over the SEASIDE corner */   /* the sticker, on top */</style>
  <script>
  (function () {
    var vids = document.querySelectorAll('video[data-auto]');
    if (!vids.length) return;
    var still = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (e) {
        var v = e.target; v._on = e.isIntersecting;
        if (e.isIntersecting) { if (v.preload === 'none') v.preload = 'auto'; go(v); }
        else v.pause();
      });
    }, { rootMargin: '200px' });
    function shown(v) {                    // on screen and not covered by the next card (phone cards stack over each other as you scroll)
      var r = v.getBoundingClientRect(), H = window.innerHeight, W = window.innerWidth;
      if (r.bottom <= 0 || r.top >= H || r.width === 0) return false;
      var x = Math.min(W - 2, Math.max(1, r.left + r.width / 2)), y = Math.min(H - 2, Math.max(1, (Math.max(r.top, 0) + Math.min(r.bottom, H)) / 2));
      var el = document.elementFromPoint(x, y);
      return !el || v.parentNode.contains(el) || !el.closest('.work');
    }
    function go(v) {
      if (still) return;
      if (v._on && shown(v)) { if (v.paused) { var p = v.play(); if (p) p.catch(function () {}); } }
      else if (!v.paused) v.pause();       // only the pictures you can see play, so phones never juggle too many videos at once
    }
    [].forEach.call(vids, function (v) { io.observe(v); v.addEventListener('canplay', function () { go(v); }); });
    var queued = false;
    window.addEventListener('scroll', function () { if (queued) return; queued = true; setTimeout(function () { queued = false; [].forEach.call(vids, go); }, 150); }, { passive: true });
    setInterval(function () { [].forEach.call(vids, go); }, 2000);   // in case the browser paused one that is on screen
    // iPhones in Low Power Mode won't start videos on their own; the first tap anywhere starts them (the homepage trail's too)
    if (!still) ['touchend', 'click'].forEach(function (t) { document.addEventListener(t, function () {
      [].forEach.call(document.querySelectorAll('video'), function (v) { if (v.paused && (!v.hasAttribute('data-auto') || (v._on && shown(v)))) { var p = v.play(); if (p) p.catch(function () {}); } });
    }, { passive: true, capture: true }); });
  })();
  </script>
H
def hero_img(p) img(*(p[:four] + p[:two]).max_by { |_, w, h| w.to_f / h })[:url] end

def esc(s)
  s.gsub('&', '&amp;').gsub('<', '&lt;').gsub('>', '&gt;')
end
# keep the last two words together so a single word is never left alone on the last line
def nowidow(s)
  s.sub(/ (\S+)\z/, '&nbsp;\1')
end
def paras(text, extra = '')
  text.split(/ {2,}/).map { |t| %(<p class="body-copy#{extra}">#{nowidow(esc(t.strip))}</p>) }
end

def wordmark(title, ref = nil)
  chars = title.chars.map { |c| %(<span class="ch">#{c == ' ' ? '&nbsp;' : esc(c)}</span>) }.join
  %(<h1 class="wmbox" data-max-m="54"#{ref ? %( data-ref="#{esc(ref)}") : ''} aria-label="#{esc(title)}"><span class="wm" aria-hidden="true">#{chars}<i class="bl"></i></span></h1>)
end

# two pictures side by side, cropped to the same shape so they line up
def pair(a, b, ind = '    ')
  x, y = img(*a), img(*b)
  ar = format('%.3f', Math.sqrt(x[:r] * y[:r]))
  [x, y].map { |i| %(#{ind}  <div class="shot" style="--img:url('#{i[:url]}'); aspect-ratio:#{ar}"></div>) }
    .then { |s| "#{ind}<div class=\"g two\">\n#{s.join("\n")}\n#{ind}</div>" }
end

# Gallery rows, in the Framer order. A landscape picture (wider than 1.25:1) gets a full-width row at its own shape.
# Other pictures go two to a row, sized so both show uncropped at the same height; a leftover one gets its own row.
LANDSCAPE = 1.25
def shot_nat(i) %(<div class="shot" style="--img:url('#{i[:url]}'); aspect-ratio:#{format('%.3f', i[:r])}; --r:#{format('%.3f', i[:r])}"></div>) end
def rows(list, ind = '    ')
  out, buf = [], []
  flush = lambda do
    if buf.size == 2 then out << "#{ind}<div class=\"g nat\">\n#{ind}  #{shot_nat(buf[0])}\n#{ind}  #{shot_nat(buf[1])}\n#{ind}</div>"
    elsif buf.size == 1 then out << "#{ind}<div class=\"g one#{buf[0][:r] > LANDSCAPE ? '' : ' solo'}\">\n#{ind}  #{shot_nat(buf[0])}\n#{ind}</div>"
    end
    buf.clear
  end
  list.each do |a|
    i = img(*a)
    if i[:r] > LANDSCAPE then flush.call; buf << i; flush.call
    else buf << i; flush.call if buf.size == 2
    end
  end
  flush.call
  out.join("\n")
end

# The four pictures: a 2 x 2 grid. Each pair sits at one height, both pictures uncropped.
def grid4(list, ind = '    ')
  list.each_slice(2).map do |a, b|
    x, y = img(*a), img(*b)
    "#{ind}<div class=\"g nat\">\n#{ind}  #{shot_nat(x)}\n#{ind}  #{shot_nat(y)}\n#{ind}</div>"
  end.join("\n")
end
# The last two pictures: each gets its own full-width row at its own shape (a squarer one is capped at one screen tall)
def singles(list, ind = '    ')
  list.map do |a|
    i = img(*a)
    "#{ind}<div class=\"g one#{i[:r] > LANDSCAPE ? '' : ' solo'}\">\n#{ind}  #{shot_nat(i)}\n#{ind}</div>"
  end.join("\n")
end

def strip(list)
  ims = list.map { |a| img(*a, 1200) }
  width = ims.sum { |i| 32 * i[:r] + 1 }            # in vw, at the strip's height
  reps = (160 / width).ceil                          # enough copies that the strip never shows a gap while looping
  half = ims * reps
  dur = (width * reps * 0.9).round                   # same drifting speed on every page
  shots = (half * 2).each_with_index.map do |i, n|
    hidden = n >= half.size ? ' aria-hidden="true"' : ''
    %(          <div class="shot"#{hidden} style="--img:url('#{i[:url]}'); aspect-ratio:#{format('%.3f', i[:r])}"></div>)
  end
  [dur, shots.join("\n")]
end

def more(slug)
  others = ORDER.reject { |s| s == slug }.first(3)   # the Framer site shows the first three other projects
  cards = others.map do |s|
    p = P[s]
    tags = p[:tags].map { |t| "<span>#{esc(t)}</span>" }.join
    <<~H.chomp
      <a class="work" href="#{s}.html">
        #{preview_shot(s)}
        <span class="t">#{esc(p[:short] || p[:title])}</span>
        <span class="tags">#{tags}</span>
      </a>
    H
  end
  cards.join("\n").gsub(/^/, '      ')
end

ORDER.each do |slug|
  p = P[slug]
  pill = p[:link] ? %(\n      <a class="pill" href="#{esc(p[:link])}" target="_blank" rel="noopener"><span>Link</span><span aria-hidden="true">&rarr;</span></a>) : ''
  title_tag = "#{p[:short] || p[:title]} | Okjess"
  page_head = head.sub(%r{<title>.*?</title>}, "<title>#{esc(title_tag)}</title>")
                  .sub(/(<meta property="og:title" content=")[^"]*/, "\\1#{esc(title_tag)}")
  html = <<~HTML
    #{page_head.rstrip}
    #{EXTRA_CSS.rstrip}
    #{LIGHTBOX_CSS.rstrip}
    </style>
    </head>
    <body>

    #{header}

    <main id="top">
      <!-- Picture/video box in the white space, with the title along the bottom of the first screen -->
      <section class="hero">
        #{wordmark(p[:title])}
        <!-- Placeholder for an image or video: replace the contents with <img src="..."> or <video src="..." autoplay muted loop playsinline></video> -->
        #{preview_shot(slug, 'hero-media shot arrow-zone', 2048)}
      </section>

      <section class="intro ident" data-reveal>
        <div class="lab fade">About</div>
        <div class="idesc fade">
          #{paras(p[:about]).join("\n      ")}#{pill}
        </div>
      </section>

      <!-- Big pictures: two across, both cropped to the same shape so they line up -->
      <div class="arrow-zone prow">
    #{grid4(p[:four])}

        <div class="ident" data-reveal>
          <div class="lab fade">#{p[:lab2]}</div>
          <div class="fade">
            #{paras(p[:ident]).join("\n        ")}
          </div>
        </div>

    #{singles(p[:two])}

        <div class="whead"><span>More works</span><a href="index.html#works">See all</a></div>
        <div class="g more">
    #{more(slug)}
        </div>
      </div>
    </main>

    #{LIGHTBOX_HTML}

    #{tail}
  HTML
  File.write(File.join(SITE, "#{slug}.html"), arrows(html))
  puts "#{slug}.html  #{html.bytesize / 1024} KB"
end

# ===== Agency + Client Work: a still gallery in clean rows. (Earlier version without titles: git tag bookmark-agency-tight-gallery.) Click a picture to see it large with its name, description and credit =====
AGENCY = {
  # picture (in images/agency) => [width px, height px, title, description, credit]
  'powerade-tent' => [1544, 1057, 'Powerade Power Water',
    'Experiential design for the Powerade Power Water pop-up, launching its sugar-free electrolyte drinks. Included the full tent design, signage and staff uniforms.',
    'Salt XC, with Rob Simone and Graham Nhlamba (oversight)'],
  'powerade-sign' => [740, 720, 'Powerade Power Water',
    'Signage for the Powerade Power Water pop-up.',
    'Salt XC'],
  'cutwater-wristbands' => [1564, 1134, 'Cutwater x Lollapalooza',
    'Drink entry wristbands for Cutwater at Lollapalooza.',
    'Salt XC, independent work'],
  'welchs-mixed-fruit' => [580, 870, "Welch's PB&J",
    "Hand-built more than 100 print and web ads for the launch of Welch's new PB&J sandwiches.",
    'Salt XC, with Graham Nhlamba'],
  'cutwater-patches' => [1105, 1423, 'Cutwater',
    'Patches and icons for sleep masks, cowboy hats and drinkware, made for a Nashville retreat with the Kansas City Chiefs.',
    'Salt XC, with Randy Wescott'],
  'whynot-pilot-cards' => [1400, 1400, 'WHYNOT Run Club',
    'Logo design for WHYNOT Run Club. Pictured: the WHYNOT x Pilot Coffee Roasters punch cards (cards not designed by me).',
    'Client work'],
  'liquid-iv-kiosk' => [1069, 973, 'Liquid I.V.',
    'Experiential pop-up for Liquid I.V. at the FVDED in the Park music festival.',
    'Salt XC, with Emma Mikelberg and Rob Simone'],
  'liquid-iv-booth-render' => [1714, 1124, 'Liquid I.V.',
    'Experiential pop-up for Liquid I.V. at RBC Amphitheatre.',
    'Salt XC, with Emma Mikelberg and Rob Simone'],
  'good-company-halloween' => [920, 1654, 'Good Co Productions',
    "Poster for Good Co Productions' Halloween costume party and concert.",
    'Client work'],
  'saturn-character-sheet' => [2400, 1175, 'Saturn Studio',
    'Character sheet for a sandbox-style audio game.',
    'Client work'],
  'tresemme' => [2000, 1127, 'TRESemmé',
    'Shelf lips and signage for TRESemmé Rich Moisture shampoo and conditioner.',
    'Salt XC, with Rob Simone and Emma Mikelberg'],
  'libro' => [938, 1174, 'Libro Credit Union + Kawartha',
    'Business campaign collateral: more than 100 animated and static ads for YouTube, Instagram, LinkedIn and Meta.'],
  'ready-force' => [1066, 888, 'Readyforce',
    'Collateral spanning brochures, postcards, business cards, emails, animations, and animated intros and outros.',
    'TBK Creative, with Simon Dunford'],
}
# The layout, row by row. Every row fills the page and its pictures share one height, never cropped.
ROWS = [   # more pictures in a row = a thinner row
  %w[powerade-tent powerade-sign welchs-mixed-fruit],
  %w[tresemme ready-force],
  %w[good-company-halloween whynot-pilot-cards liquid-iv-kiosk],
  %w[saturn-character-sheet cutwater-wristbands],
  %w[liquid-iv-booth-render cutwater-patches libro],
]
# The same pictures on phones: one or two to a row
PHONE_ROWS = [
  %w[powerade-tent],
  %w[welchs-mixed-fruit powerade-sign],
  %w[cutwater-wristbands],
  %w[whynot-pilot-cards liquid-iv-kiosk],
  %w[good-company-halloween cutwater-patches],
  %w[liquid-iv-booth-render],
  %w[saturn-character-sheet],
  %w[ready-force libro],
  %w[tresemme],
]
# The small second line under each title
KIND = {
  'powerade-tent' => 'Pop-up', 'powerade-sign' => 'Signage', 'cutwater-wristbands' => 'Wristbands', 'welchs-mixed-fruit' => 'Print + Web Ads',
  'cutwater-patches' => 'Patches + Icons', 'whynot-pilot-cards' => 'Logo', 'liquid-iv-kiosk' => 'Pop-up', 'liquid-iv-booth-render' => 'Pop-up',
  'good-company-halloween' => 'Poster', 'saturn-character-sheet' => 'Character Sheet', 'tresemme' => 'Shelf Lips + Signage',
  'libro' => 'Campaign Ads', 'ready-force' => 'Collateral',
}
[ROWS.flatten, PHONE_ROWS.flatten, KIND.keys].each { |l| abort 'Agency gallery: a list is missing a picture or has an extra one' unless l.sort == AGENCY.keys.sort }

ACW_CSS = <<CSS

  /* ===== Agency + Client Work: gallery rows ===== */
  .hero.pt { padding: 122px var(--pad) 0; }   /* snug under the header, like the work pages */
  .ag-rows { --gap: 14px; padding: 0 var(--pad); margin: 1.8vw 0 8vw; display: flex; flex-direction: column; gap: 44px; }
  .ag-row { display: flex; align-items: flex-start; gap: var(--gap); }
  .ag-tile { flex: var(--r) 1 0; min-width: 0; display: block; padding: 0; border: 0; border-radius: 0; background: none; font: inherit; text-align: left; cursor: zoom-in; -webkit-tap-highlight-color: transparent; }
  .ag-tile img { display: block; width: 100%; height: auto; aspect-ratio: var(--r); object-fit: cover; background: #c4c4c4; }
  /* number on the left, title + type on the right, in the homepage project title + tag style, a touch smaller */
  .ag-tile .nm { display: flex; justify-content: space-between; align-items: center; gap: 14px; margin-top: 12px;
                 font-family: var(--label); font-weight: 500; font-size: 12px; line-height: 1.3; text-transform: uppercase; color: var(--ink); }
  .ag-tile .nm::before { content: attr(data-n); color: var(--fg); }
  .ag-tile .nm > span { text-align: right; text-wrap: balance; }
  .ag-tile .nm small { display: block; margin-top: 2px; font-size: 10.5px; line-height: 1.4; color: var(--fg); }
  .ag-tile:focus-visible { outline: 2px solid var(--fg); outline-offset: 3px; }
  @media (max-width: 760px) {   /* phones: PHONE_ROWS, one or two pictures to a row */
    .ag-rows { --gap: 12px; flex-flow: row wrap; align-items: flex-start; gap: 26px var(--gap); margin: 18px 0 64px; }
    .hero.pt { padding-top: 104px; }
    .ag-row { display: contents; }
    .ag-tile { order: var(--o); flex: 0 0 calc((100% - var(--g) * var(--gap)) * var(--share)); }
    .ag-tile .nm { align-items: flex-start; gap: 8px; margin-top: 9px; font-size: 11px; }
    .ag-tile .nm::before { content: attr(data-m); }   /* phones run in their own order, so they get their own numbers */
    .ag-tile .nm small { margin-top: 1px; font-size: 10px; }
  }
  /* the opened picture, with its text beside it (under it on upright tablets and phones) */
  .lb { touch-action: none; }
  .lb figure { display: flex; align-items: flex-end; gap: 28px; }
  .lb figure img { width: min(calc(100vw - 480px), calc((100vh - 120px) * var(--r)), var(--big)); max-width: none; max-height: none; height: auto; aspect-ratio: var(--r); }
  .lb figcaption { width: 280px; flex: none; }
  .lb figcaption b { display: block; font-family: var(--label); font-weight: 500; text-transform: uppercase; font-size: 14px; color: var(--ink); }
  .lb figcaption p { margin-top: 6px; font-family: var(--mono); font-size: 12px; line-height: 1.5; color: var(--fg); text-wrap: pretty; }
  .lb figcaption p.cr { margin-top: 10px; font-size: 11px; color: var(--ink); text-transform: uppercase; letter-spacing: .02em; }
  .lb figcaption p:empty { display: none; }
  @media (max-width: 1024px) and (orientation: portrait) {   /* tablets + phones held upright: text under the picture */
    .lb figure { --side: 160px; flex-direction: column; align-items: flex-start; gap: 16px; }
    .lb figure img { width: min(calc(100vw - var(--side)), calc((100vh - 360px) * var(--r))); }
    .lb figcaption { width: min(calc(100vw - var(--side)), 460px); }
  }
  @media (max-width: 760px) and (orientation: portrait) { .lb figure { --side: 32px; } }
  @media (max-width: 960px) and (orientation: landscape) {   /* phones held sideways */
    .lb figure { gap: 18px; }
    .lb figure img { width: min(calc(100vw - 370px), calc((100vh - 100px) * var(--r))); }
    .lb figcaption { width: 220px; }
  }
CSS

num = ->(list, c) { format('%02d', list.flatten.index(c) + 1) }   # 01, 02, 03... in reading order
rows = ROWS.map do |row|
  cells = row.map do |c|
    pw, ph, title, desc, credit = AGENCY[c]
    o = PHONE_ROWS.index { |r| r.include?(c) }; mates = PHONE_ROWS[o]
    share = (pw.to_f / ph / mates.sum { |m| AGENCY[m][0].to_f / AGENCY[m][1] }).floor(4)
    v = File.mtime(File.join(SITE, 'images/agency', "#{c}.jpg")).to_i.to_s(36)
    %(        <button class="ag-tile" type="button" style="--r:#{(pw.to_f / ph).round(4)}; --o:#{PHONE_ROWS.flatten.index(c)}; --g:#{mates.size - 1}; --share:#{share}" data-big="#{(pw * 1.15).round}" data-t="#{esc(title)}" data-d="#{esc(desc)}" data-c="#{esc(credit || '')}" aria-haspopup="dialog"><img src="images/agency/#{c}.jpg?v=#{v}" width="#{pw}" height="#{ph}" alt="" loading="lazy"><span class="nm" data-n="#{num.(ROWS, c)}" data-m="#{num.(PHONE_ROWS, c)}"><span>#{esc(title)}<small>#{esc(KIND[c])}</small></span></span></button>)
  end
  "      <div class=\"ag-row\">\n#{cells.join("\n")}\n      </div>"
end.join("\n")

acw_title = 'Agency + Client Work | Okjess'
acw_head = head.sub(%r{<title>.*?</title>}, "<title>#{esc(acw_title)}</title>")
               .sub(/(<meta property="og:title" content=")[^"]*/, "\\1#{esc(acw_title)}")
acw = <<~HTML
  #{acw_head.rstrip}
  #{EXTRA_CSS.rstrip}
  #{LIGHTBOX_CSS.rstrip}
  #{ACW_CSS.rstrip}
  </style>
  </head>
  <body>

  #{header}

  <main id="top">
    <section class="hero pt">
      #{wordmark('Agency + Client Work')}
    </section>

    <!-- Gallery: pictures and their text are in AGENCY, the layout is in ROWS and PHONE_ROWS, all in _build/build.rb -->
    <div class="ag-rows">
  #{rows}
    </div>
  </main>

  <div class="lb" id="lb" role="dialog" aria-modal="true" aria-label="Project" aria-hidden="true">
    <figure><img alt=""><figcaption><b></b><p class="ds"></p><p class="cr"></p></figcaption></figure>
    <button class="x" type="button">Close</button>
    <button class="pv" type="button" aria-label="Previous project">#{ARROW_SVG}</button>
    <button class="nx" type="button" aria-label="Next project">#{ARROW_SVG}</button>
  </div>
  <script>
  // Click a picture: it opens large with its name, description and credit. Arrows move between projects; Esc or a click closes.
  (function () {
    var lb = document.getElementById('lb'), im = lb.querySelector('img'), x = lb.querySelector('.x');
    var tiles = [].slice.call(document.querySelectorAll('.ag-tile')), at = 0;
    function put(sel, text) { lb.querySelector(sel).textContent = text; }
    function show(i) {
      at = (i + tiles.length) % tiles.length;
      var t = tiles[at];
      im.style.setProperty('--r', t.style.getPropertyValue('--r')); im.style.setProperty('--big', t.dataset.big + 'px');
      im.src = t.querySelector('img').src; im.alt = t.dataset.t;
      put('figcaption b', t.dataset.t); put('.ds', t.dataset.d); put('.cr', t.dataset.c);
    }
    function open(i) { show(i); lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false'); x.focus({ preventScroll: true }); }
    function close() { lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true'); tiles[at].focus({ preventScroll: true }); }
    tiles.forEach(function (t, i) { t.addEventListener('click', function () { open(i); }); });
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

  #{tail}
HTML
# Titles that line up with the gallery below them: sized to the space inside the page margins instead of the whole screen (Agency + Client, Recess)
def title_in_margins(html)
  [["var vw = document.documentElement.clientWidth;\n", "var vw = document.documentElement.clientWidth, sec = box.closest('.hero.pt');\n      if (sec) { var pc = getComputedStyle(sec); vw = sec.clientWidth - parseFloat(pc.paddingLeft) - parseFloat(pc.paddingRight); }\n"],
   ["      var capM = ", "      if (sec) size = Math.max(size * 0.52, Math.min(size, 54));   // about half the full width, so the work comes first; phones keep their size\n      var capM = "],
   ["(capped ? 16 : 0)", "(capped && !sec ? 16 : 0)"]].reduce(html) { |h, (a, b)| h.include?(a) ? h.sub(a) { b } : abort("title_in_margins: #{a}") }
end
acw = title_in_margins(acw)
File.write(File.join(SITE, 'agency-client-work.html'), arrows(acw))
puts "agency-client-work.html  #{acw.bytesize / 1024} KB"

# Homepage hover trail: only the animated projects, playing live (replaces the trail's image list and spawn step)
TRAIL_ITEMS_JS = File.read(File.join(__dir__, 'trail_items.js'), encoding: 'UTF-8')
TRAIL_AUTO_JS = File.read(File.join(__dir__, 'trail_auto.js'), encoding: 'UTF-8')   # phones: the trail plays by itself
def trail_videos(home)
  home = home.sub("    if (!window.matchMedia('(hover: hover) and (pointer: fine)').matches) return;  // mouse/trackpad only\n") {
    "    var touch = !window.matchMedia('(hover: hover) and (pointer: fine)').matches;   // phones + tablets: the trail plays by itself (below)\n" } or abort 'trail touch'
  mm = "    document.addEventListener('mousemove', function (e) {\n      var hr = hero.getBoundingClientRect()"
  home.include?(mm) or abort 'trail mousemove'
  home = home.sub(mm) { TRAIL_AUTO_JS + mm }
  a = home.index("    // The images and titles come from the Selected Works list below") or abort 'trail items'
  b = home.index("    var ratios = ", a) or abort 'trail ratios'
  home = home[0...a] + TRAIL_ITEMS_JS.sub("    items.forEach(master);                           // warm up all three as soon as the trail is first used (see below)\n", '') + home[b..-1]
  spawn_old = "      el.style.setProperty('--img', it.loaded ? it.img : 'var(--ph)');   // placeholder picture until the real image exists\n"
  spawn_new = "      el.style.setProperty('--img', it.img);     // still picture underneath until the video frame is ready\n" \
              "      var c = document.createElement('canvas'); c.style.cssText = 'position:absolute;inset:0;width:100%;height:100%;display:block';\n" \
              "      el.appendChild(c); master(it);\n"
  home.sub!(spawn_old, spawn_new) or abort 'spawn'
  size_old = "      trail.appendChild(el);        // newest goes on top of the pile\n"
  size_new = "      trail.appendChild(el);        // newest goes on top of the pile\n" \
             "      var dpr = Math.min(2, window.devicePixelRatio || 1); c.width = Math.round(el.offsetWidth * dpr); c.height = Math.round(el.offsetHeight * dpr);\n" \
             "      painting.push({ c: c, it: it }); if (painting.length === 1) requestAnimationFrame(paint);\n"
  home.sub!(size_old, size_new) or abort 'size'
  # smaller tiles that appear more often
  [["    var GAP  = 120;", "    var GAP  = 55; "],
   ["    var MAX  = 6;  ", "    var MAX  = 12; "],
   ["    var STAY = 900;", "    var STAY = 700;"],
   ["position: absolute; width: clamp(120px, 14vw, 280px);", "position: absolute; width: clamp(70px, 8vw, 160px);"]].each do |a, b|
    home.sub!(a, b) or abort "trail size: #{a}"
  end
  home
end

# Homepage: project pictures load from Framer too (same photos as before)
home = home.gsub(%r{<div class="shot" style="--img:url\('(images/[a-z-]+\.jpg)'\)"></div>}) { LOCAL_THUMB[$1] ? preview_shot(LOCAL_THUMB[$1], 'shot', 1024, true) : $& }
# first row: St. Jacobs small on the left, Noko big on the right (the row keeps its small-left / big-right layout; the two swap places)
home = home.sub(%r{(<div class="row">\n)(\s*<a class="work" href="noko-blind-box\.html">.*?</a>\n)(\s*<a class="work" href="beyond-the-trails\.html">.*?</a>\n)}m) { $1 + $3 + $2 }
home = trail_videos(home)
home = home.sub("min-height: calc(100vh + var(--extra, 0px)); min-height: calc(100svh + var(--extra, 0px));", "min-height: 100vh; min-height: 100svh;") or abort("hero")
home = home.sub("</style>") { "  @media (orientation: landscape) and (max-height: 520px) { .hero { padding-top: 90px; } }   /* phones turned sideways: keep the tagline clear of the logo and menu */\n</style>" }   # homepage: the whole name (j included) fits on the first screen
home = home.sub("  .row.flip { grid-template-columns: 67fr 32fr; }\n", "  .row.flip { grid-template-columns: 67fr 32fr; }\n  .whead + .row { border-top: 0; }   /* no line right under Selected Works */\n") or abort('no line')
# St. Jacobs and Tipsy Tonic swap places on the homepage
def swap_works(home, a, b)
  re = ->(slug) { %r{<a class="work" href="#{Regexp.escape(slug)}\.html">.*?</a>}m }
  x = home[re[a]] or abort "swap #{a}"
  y = home[re[b]] or abort "swap #{b}"
  home.sub(x, "\u0000A").sub(y, "\u0000B").sub("\u0000A", y).sub("\u0000B", x)
end
home = swap_works(home, 'beyond-the-trails', 'atelier-co')
File.write(File.join(SITE, 'index.html'), arrows(home))
puts "index.html  #{home.bytesize / 1024} KB"

# ===== Contact, Play and 404 pages =====
PAGE_HEAD, PAGE_TAIL = head, tail
def page_head(title)
  PAGE_HEAD.sub(%r{<title>.*?</title>}, "<title>#{esc(title)}</title>").sub(/(<meta property="og:title" content=")[^"]*/, "\\1#{esc(title)}")
end
# the footer, with the big name swapped for another word (data-w: share of the screen width it spans)
def tail_with_word(word, wide = '1', keep_mid = false)
  t = PAGE_TAIL.sub(%r{<div class="wmbox" data-w="0\.5" data-pad aria-hidden="true"><span class="wm">.*?<i class="bl"></i></span></div>}m) do
    chars = word.chars.map { |c| %(<span class="ch">#{c == ' ' ? '&nbsp;' : esc(c)}</span>) }.join
    %(<div class="wmbox" data-w="#{wide}" aria-hidden="true"><span class="wm">#{chars}<i class="bl"></i></span></div>)
  end
  t = t.sub(%r{  <div class="f-mid">.*?\n  </div>\n(?=    <div class="wmbox")}m, '') unless keep_mid
  t
end

# --- Contact ---
CONTACT_CSS = <<CSS

  /* ===== Contact page: built from the same parts as the work pages ===== */
  .hero.pt { padding: 122px max(var(--pad), 1.95vw) 0; }   /* same title size and place as Agency + Client and Recess, in line with the text below */
  .ct-sec { border-top: var(--hair); }
  .ct-head { font-family: var(--display); font-weight: 700; font-size: clamp(30px, 3.4vw, 58px); letter-spacing: -0.05em; line-height: 1; color: var(--fg); max-width: 13em; text-wrap: balance; }
  .ct-sub { margin-top: 18px; color: var(--ink); }
  .ct-pills { display: flex; flex-wrap: wrap; gap: 12px; margin-top: 30px; }
  .ct-pills .pill { margin-top: 0; }
  .ct-form { display: grid; grid-template-columns: 1fr 1fr; gap: 40px 2vw; max-width: 980px; }
  .ct-form label { display: block; }
  .ct-form label.full { grid-column: 1 / -1; }
  .ct-form .flab { display: block; font-family: var(--label); font-weight: 500; font-size: 12px; letter-spacing: .02em; text-transform: uppercase; color: var(--fg); margin-bottom: 10px; }
  .ct-form input, .ct-form textarea { width: 100%; border: 0; border-bottom: var(--hair); background: transparent; border-radius: 0; padding: 6px 0 12px;
      font-family: var(--mono); font-weight: 500; font-size: 11px; letter-spacing: .02em; color: var(--ink); caret-color: var(--ink); outline: none; resize: none; }
  .ct-form textarea { min-height: 9em; line-height: 1.6; }
  .ct-form input::placeholder, .ct-form textarea::placeholder { color: var(--ink); opacity: .45; text-transform: uppercase; }
  .ct-form input:focus, .ct-form textarea:focus { border-bottom-color: var(--fg); }
  .ct-form input:-webkit-autofill, .ct-form textarea:-webkit-autofill { -webkit-text-fill-color: var(--ink); -webkit-box-shadow: 0 0 0 40px var(--bg) inset; transition: background-color 9999s; }
  .ct-form .pill { margin-top: 0; cursor: pointer; background: transparent; font: inherit; color: var(--fg); justify-self: start; }
  .ct-form .pill:hover, .ct-form .pill:focus-visible { background: var(--fg); color: var(--bg); }   /* same hover as every other button */
  /* the thank-you moment: the page flips to red, says thank you, then eases back */
  .ty { position: fixed; inset: 0; z-index: 9000; background: var(--fg); color: var(--bg); display: grid; place-items: center; text-align: center; padding: 0 var(--pad);
        clip-path: inset(100% 0 0 0); visibility: hidden; transition: clip-path 1s cubic-bezier(.76, 0, .24, 1), visibility 0s 1s; }
  .ty.show { clip-path: inset(0 0 0 0); visibility: visible; transition: clip-path 1s cubic-bezier(.76, 0, .24, 1); }
  .ty.leave { clip-path: inset(0 0 100% 0); visibility: visible; }
  .ty p { font-family: var(--display); font-weight: 700; font-size: clamp(28px, 4vw, 64px); letter-spacing: -0.05em; line-height: 1.02; max-width: 14em;
          opacity: 0; transform: translateY(18px); transition: opacity .6s ease, transform .9s cubic-bezier(.2, .7, .2, 1); }
  .ty p small { display: block; margin-top: 18px; font-family: var(--label); font-weight: 500; font-size: 14px; letter-spacing: .02em; text-transform: uppercase; }
  .ty.show p { opacity: 1; transform: none; transition-delay: .45s; }
  html.ty-on .cursor .dot { background: var(--bg) !important; }
  .ct-form .hp { position: absolute; left: -9999px; width: 1px; height: 1px; opacity: 0; }   /* hidden spam trap */
  .ct-form.sending .pill { opacity: .55; pointer-events: none; }
  .ct-err { font-family: var(--mono); font-size: 11px; letter-spacing: .02em; text-transform: uppercase; color: var(--fg); margin-top: 14px; }
  .ct-err a { text-decoration: underline; }
  @media (max-width: 760px) {
    .ct-form { grid-template-columns: 1fr; gap: 30px; }
    .hero.pt { padding-top: 104px; }
    .ct-head { font-size: 26px; }
  }
CSS

CONTACT_JS = <<'JS'
<script>
// Contact form: messages are sent through FormSubmit (formsubmit.co) and arrive at hello@okjess.com.
// On success the page flips to red with a thank-you, then eases back. If sending fails, a short note shows under the button.
(function () {
  var form = document.getElementById('ct-form'), ty = document.getElementById('ty'), root = document.documentElement;
  if (!form) return;
  var btn = form.querySelector('button[type="submit"]'), label = btn.querySelector('span'), err = document.getElementById('ct-err');
  var ENDPOINT = 'https://formsubmit.co/ajax/hello@okjess.com';
  function thanks() {
    root.classList.add('ty-on');
    ty.classList.remove('leave'); ty.classList.add('show'); ty.setAttribute('aria-hidden', 'false');
    setTimeout(function () {
      ty.classList.add('leave'); ty.classList.remove('show');          // wipe away upward
      form.reset();
      setTimeout(function () { ty.classList.remove('leave'); ty.setAttribute('aria-hidden', 'true'); root.classList.remove('ty-on'); }, 1000);
    }, 3200);
  }
  function fail() {
    err.hidden = false;
    err.innerHTML = 'Sorry, that didn’t send. Please try again or email <a href="mailto:hello@okjess.com">hello@okjess.com</a>.';
  }
  form.addEventListener('submit', function (e) {
    e.preventDefault();
    if (form.classList.contains('sending')) return;
    if (form.elements._honey.value) return;                           // a bot filled the hidden field
    err.hidden = true;
    form.classList.add('sending'); label.textContent = 'Sending';
    var d = form.elements;
    fetch(ENDPOINT, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
      body: JSON.stringify({ name: d.name.value, email: d.email.value, message: d.message.value,
                             _subject: 'New enquiry from okjess.com: ' + d.name.value, _template: 'table' })
    }).then(function (r) { return r.json().catch(function () { return {}; }).then(function (j) { return r.ok && String(j.success) !== 'false'; }); })
      .then(function (ok) { if (ok) thanks(); else fail(); }, fail)
      .then(function () { form.classList.remove('sending'); label.textContent = 'Send'; });
  });
})();
</script>
JS

contact = <<~HTML
  #{page_head('Contact | Okjess').rstrip}
  #{EXTRA_CSS.rstrip}
  #{CONTACT_CSS.rstrip}
  </style>
  </head>
  <body>

  #{header}

  <main id="top">
    <section class="hero pt">
      #{wordmark('Contact', 'Agency + Client Work')}
    </section>

    <section class="intro ident" data-reveal>
      <div class="lab fade">Enquiries</div>
      <div class="idesc fade">
        <h2 class="ct-head">Ambitious brands start with a&nbsp;conversation.</h2>
        <p class="body-copy ct-sub">Now booking projects for&nbsp;2027.</p>
        <div class="ct-pills">
          <a class="pill" href="mailto:hello@okjess.com"><span>hello@okjess.com</span><span aria-hidden="true">&rarr;</span></a>
          <a class="pill" href="https://www.instagram.com/okjessdesign/" target="_blank" rel="noopener"><span>Instagram</span><span aria-hidden="true">&rarr;</span></a>
        </div>
      </div>
    </section>

    <section class="ident ct-sec" data-reveal>
      <div class="lab fade">Start a project</div>
      <!-- Placeholder form: it does not send anything yet. Hook it up to a form service (e.g. Formspree) when ready. -->
      <form class="ct-form fade" id="ct-form">
        <label><span class="flab">Name</span><input name="name" type="text" autocomplete="name" required placeholder="Your name"></label>
        <label><span class="flab">Email</span><input name="email" type="email" autocomplete="email" required placeholder="you@email.com"></label>
        <label class="full"><span class="flab">Message</span><textarea name="message" rows="5" required placeholder="Tell me about your project"></textarea></label>
        <button class="pill" type="submit"><span>Send</span><span aria-hidden="true">&rarr;</span></button>
        <input class="hp" type="text" name="_honey" tabindex="-1" autocomplete="off" aria-hidden="true">
        <p class="ct-err full" id="ct-err" role="alert" hidden></p>
      </form>
    </section>
  </main>

  <div class="ty" id="ty" role="status" aria-live="polite" aria-hidden="true">
    <p>Thank you for reaching out. I&rsquo;ll be in touch&nbsp;shortly.<small>Jessica Baker</small></p>
  </div>

  #{PAGE_TAIL.sub(%r{  <div class="f-mid">.*?\n  </div>\n(?=    <div class="wmbox")}m, '').sub('</body>') { CONTACT_JS + '</body>' }}
HTML
contact = title_in_margins(contact)
File.write(File.join(SITE, 'contact.html'), arrows(contact))
puts "contact.html  #{contact.bytesize / 1024} KB"

# --- Play (placeholder until there is content) ---
play = <<~HTML
  #{page_head('Play | Okjess').rstrip}
  #{EXTRA_CSS.rstrip}
  </style>
  </head>
  <body>

  #{header}

  <main id="top">
    <section class="hero">
      #{wordmark('Play')}
    </section>
    <!-- Play: content to come -->
  </main>

  #{tail}
HTML
# Play page parked for now (not built)

# --- 404: "404" drawn with little project pictures, "Oh no!" underneath ---
GLYPHS = {
  '4' => ['X...X', 'X...X', 'X...X', 'XXXXX', '....X', '....X', '....X'],
  '0' => ['.XXX.', 'X...X', 'X...X', 'X...X', 'X...X', 'X...X', '.XXX.'],
}
pics = ORDER.flat_map { |s| (P[s][:four] + P[s][:two]).map { |a| img(*a, 512)[:url] } }
pics = pics.each_with_index.sort_by { |_, i| (i * 37) % pics.size }.map(&:first)   # mixed up, but the same every build
n = -1
glyphs = '404'.chars.map do |ch|
  cells = GLYPHS[ch].join.chars.map do |c|
    if c == 'X'
      n += 1
      %(<i class="px" style="--img:url('#{pics[n % pics.size]}'); --d:#{(n * 37) % 600}ms"></i>)
    else
      '<i class="px off"></i>'
    end
  end
  %(<div class="glyph">#{cells.join}</div>)
end.join("\n      ")

NF_CSS = <<CSS

  /* ===== 404 page ===== */
  body.nf-page { min-height: 100vh; display: flex; flex-direction: column; }
  body.nf-page main { flex: 1; display: grid; place-items: center; padding: 22vh var(--pad) 14vh; }
  .nf { display: grid; justify-items: center; gap: 4vh; }
  .nf-404 { display: flex; gap: calc(var(--cell) * 1.1); --cell: clamp(16px, 3vw, 46px); }
  .glyph { display: grid; grid-template-columns: repeat(5, var(--cell)); grid-auto-rows: var(--cell); gap: 4px; }
  .px { display: block; background: #c4c4c4 var(--img) center / cover no-repeat; opacity: 0; transform: scale(.6);
        transition: opacity .5s ease var(--d), transform .8s cubic-bezier(.2, .7, .2, 1) var(--d); }
  .px.off { visibility: hidden; }
  .nf.in .px { opacity: 1; transform: none; }
  .nf .px:hover { transform: scale(1.35); position: relative; z-index: 2; transition-delay: 0s; }
  .nf h1 { font-family: var(--display); font-weight: 500; font-size: clamp(22px, 2.3vw, 38px); letter-spacing: -0.015em; color: var(--fg); }
  .nf a { font-size: 12px; text-transform: uppercase; color: var(--fg); }
  .nf a:hover { text-decoration: underline; text-underline-offset: 3px; }
  @media (max-width: 760px) { .glyph { gap: 3px; } .nf-404 { --cell: clamp(10px, calc((100vw - 80px) / 17.2), 46px); } }   /* phones: the 404 always fits the screen */
CSS

nf = <<~HTML
  #{page_head('Page not found | Okjess').rstrip}
  #{EXTRA_CSS.rstrip}
  #{NF_CSS.rstrip}
  </style>
  </head>
  <body class="nf-page">

  #{header}

  <main id="top">
    <div class="nf" id="nf">
      <div class="nf-404" role="img" aria-label="404">
      #{glyphs}
      </div>
      <h1>Oh no!</h1>
      <a href="index.html">Back to the homepage</a>
    </div>
  </main>
  <script>requestAnimationFrame(function () { requestAnimationFrame(function () { document.getElementById('nf').classList.add('in'); }); });</script>

  #{tail}
HTML
File.write(File.join(SITE, '404.html'), arrows(nf))
puts "404.html  #{nf.bytesize / 1024} KB"

eval(File.read(File.join(__dir__, 'recess.rb'), encoding: 'UTF-8'), binding, '_build/recess.rb')   # the Recess page

# ===== SEO: a title, description, link preview and canonical address for each page; plus sitemap.xml and robots.txt =====
DOMAIN = 'https://okjess.com/'
NAME = 'Jessica Baker'
SEO = {
  'index' => ["Okjess | #{NAME}, Graphic Designer in Toronto",
              "#{NAME} (Okjess) is an independent graphic designer in Toronto, specializing in branding for creative businesses, studios and founders who care about good design.",
              'images/og-image.png'],
  'agency-client-work' => ["Agency + Client Work | Okjess",
              "Agency and client work by #{NAME}: experiential pop-ups, signage, packaging, ads and campaigns for Powerade, Liquid I.V., Cutwater, Welch's, TRESemmé and more.",
              'images/agency/powerade-tent.jpg'],
  'contact' => ["Contact | Okjess",
              "Get in touch with #{NAME}, an independent graphic designer in Toronto. Now booking projects for 2027.",
              'images/og-image.png'],
  PLAY_SLUG => ["#{PLAY_NAME} | Okjess", "Photos, illustrations and personal design projects by #{NAME}.", 'images/og-image.png'],
  '404' => ['Page not found | Okjess', "#{NAME} (Okjess), graphic designer in Toronto.", 'images/og-image.png'],
}
P.each do |slug, p|
  about = p[:about].to_s.gsub(/\s+/, ' ').strip
  desc = about.length > 155 ? about[0, 152].sub(/\s+\S*\z/, '') + '…' : about
  SEO[slug] = ["#{p[:title]}: #{p[:tags].join(', ')} | Okjess", desc, p[:thumb]]
end

def seo_head(slug, title, desc, img)
  url = slug == 'index' ? DOMAIN : "#{DOMAIN}#{slug}"   # clean addresses, the same ones Google already knows from the Framer site
  tags = [%(<link rel="canonical" href="#{url}">),
          %(<meta property="og:url" content="#{url}">),
          %(<meta property="og:site_name" content="Okjess">),
          %(<meta property="og:image" content="#{img.start_with?("http") ? img : DOMAIN + img}">),
          %(<meta name="twitter:card" content="summary_large_image">),
          %(<meta name="author" content="#{NAME}">)]
  tags << %(<meta name="robots" content="noindex">) if slug == '404' || (slug == PLAY_SLUG && !RECESS_LIVE)
  if slug == 'index'
    ld = { '@context' => 'https://schema.org', '@type' => 'Person', 'name' => NAME, 'alternateName' => 'Okjess',
           'jobTitle' => 'Graphic Designer', 'url' => DOMAIN, 'email' => 'mailto:hello@okjess.com',
           'address' => { '@type' => 'PostalAddress', 'addressLocality' => 'Toronto', 'addressRegion' => 'ON', 'addressCountry' => 'CA' },
           'sameAs' => ['https://www.instagram.com/okjessdesign/'] }
    require 'json'
    tags << %(<script type="application/ld+json">#{JSON.generate(ld)}</script>)
  end
  tags.join("\n") + "\n"
end

SEO.each do |slug, (title, desc, img)|
  f = File.join(SITE, "#{slug}.html")
  s = File.read(f, encoding: 'UTF-8')
  s = s.sub(%r{<title>.*?</title>}m) { "<title>#{esc(title)}</title>" }
       .sub(/(<meta name="description" content=")[^"]*/) { $1 + esc(desc) }
       .sub(/(<meta property="og:title" content=")[^"]*/) { $1 + esc(title) }
       .sub(/(<meta property="og:description" content=")[^"]*/) { $1 + esc(desc) }
  s = s.sub('</head>') { seo_head(slug, title, desc, img) + '</head>' } unless s.include?('rel="canonical"')
  File.write(f, s)
end

pages = SEO.keys - ['404'] - (RECESS_LIVE ? [] : [PLAY_SLUG])
File.write(File.join(SITE, 'sitemap.xml'),
  %(<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n) +
  pages.map { |s| "  <url><loc>#{s == 'index' ? DOMAIN : "#{DOMAIN}#{s}"}</loc></url>" }.join("\n") + "\n</urlset>\n")
File.write(File.join(SITE, 'robots.txt'), "User-agent: *\nAllow: /\nDisallow: /index_1.html\nDisallow: /noko-blind-box_1.html\nDisallow: /_build/\n\nSitemap: #{DOMAIN}sitemap.xml\n")
puts 'SEO tags, sitemap.xml, robots.txt'

# Own copies of everything that used to load from Framer's servers (the Framer plan ends Aug 2027).
# Each picture/video is saved once into media/ at the same size the site already used; later builds reuse the saved copy.
MEDIA = File.join(SITE, 'media')
Dir.mkdir(MEDIA) unless Dir.exist?(MEDIA)
FRAMER = %r{https://framerusercontent\.com/(?:images|assets)/([A-Za-z0-9]+)\.([a-z0-9]+)(?:\?scale-down-to=(\d+))?}
def local_name(id, ext, size) size ? "#{id}-#{size}.#{ext}" : "#{id}.#{ext}" end
built = Dir[File.join(SITE, '*.html')].reject { |f| f.end_with?('_1.html') }   # the two _1 files are the templates, left as they are
want = {}
built.each { |f| File.read(f, encoding: 'UTF-8').scan(FRAMER) { want[$&] = local_name($1, $2, $3) } }
todo = want.reject { |_, n| File.size?(File.join(MEDIA, n)) }.to_a
fails = []
4.times.map { Thread.new { while (job = todo.shift)
  url, name = job; out = File.join(MEDIA, name)
  ok = system('curl', '-sfL', '--retry', '2', '--max-time', '180', '-o', out + '.part', url) && File.size?(out + '.part')
  ok ? File.rename(out + '.part', out) : (fails << url; File.delete(out + '.part') rescue nil)
end } }.each(&:join)
abort "could not save from Framer: #{fails.join(' ')}" unless fails.empty?
built.each do |f|
  s = File.read(f, encoding: 'UTF-8')
  t = s.gsub(/(<meta property="og:image" content=")#{FRAMER}/) { $1 + DOMAIN + 'media/' + local_name($2, $3, $4) }   # link previews need the full address
       .gsub(FRAMER) { 'media/' + local_name($1, $2, $3) }
  File.write(f, t) if t != s
end
puts "media/: #{want.size} files used (#{want.size - fails.size} saved locally)"
