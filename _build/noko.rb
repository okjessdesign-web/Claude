# Builds the NOKO concept site (okjess.com/noko/): home, collections, about, seaside.
# Usage: ruby _build/noko.rb <site folder>     (shared look + motion live in noko/noko.css and noko/noko.js)
SITE = ARGV[0] or abort 'site folder?'
OUT = File.join(SITE, 'noko')
DOMAIN = 'https://okjess.com/noko/'
require 'digest'
V = Digest::MD5.hexdigest(%w[noko.css noko.js].map { |f| File.read(File.join(OUT, f)) }.join)[0, 8]   # cache-buster: changes whenever the css/js changes

ARROW = %(<svg viewBox="0 0 22 12" fill="none" stroke="currentColor" stroke-width="1.2" aria-hidden="true"><path d="M0 6h20M15 1l5 5-5 5"/></svg>)
def icon(name, cls = '') %(<img class="icon #{cls}" src="img/icon-#{name}.png" alt="">) end   # plain images (masks don't show when opened from files)

def head(slug, title, desc)
  url = slug == 'index' ? DOMAIN : "#{DOMAIN}#{slug}"
  <<~H
    <!doctype html>
    <html lang="en">
    <head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
    <title>#{title}</title>
    <meta name="description" content="#{desc}">
    <link rel="canonical" href="#{url}">
    <meta property="og:title" content="#{title}">
    <meta property="og:description" content="#{desc}">
    <meta property="og:url" content="#{url}">
    <meta property="og:image" content="#{DOMAIN}img/logo-lockup.png">
    <meta name="theme-color" content="#050505">
    <link rel="icon" href="img/mark-dog.png" type="image/png">
    <script>try { if (sessionStorage.getItem('noko-melt')) document.documentElement.classList.add('melting'); } catch (e) {}</script>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@200;300;400&family=Azeret+Mono:wght@300;400;500&family=Schibsted+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    <link rel="preload" href="fonts/poster-cut-neue.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="stylesheet" href="noko.css?v=#{V}">
    </head>
    <body>
    <div class="desk-only" role="dialog" aria-modal="true" aria-labelledby="desk-t">
      <a class="desk-logo" href="../" aria-label="Okjess home"><svg viewBox="-6 -6 102 102" aria-hidden="true"><g stroke="currentColor" stroke-width="9" stroke-linecap="round" fill="none"><line x1="45" y1="4" x2="45" y2="76"/><line x1="9" y1="40" x2="81" y2="40"/><line x1="30" y1="25" x2="60" y2="55"/><line x1="60" y1="25" x2="30" y2="55"/><line x1="30" y1="55" x2="8" y2="82"/></g></svg></a>
      <div>
        <p class="desk-k">NOKO &mdash; concept site</p>
        <h1 id="desk-t">Please view on a desktop browser.</h1>
        <p class="desk-s">This site is made for bigger screens. Open okjess.com/noko on your computer to see it properly.</p>
      </div>
      <div class="desk-links"><a href="../noko-blind-box">See the Noko case study &rarr;</a><a href="../">Back to Okjess &rarr;</a></div>
    </div>
  H
end

def nav(cur)
  l = { 'collections' => 'Collections', 'about' => 'About', 'index#progress' => 'Progress' }
  links = l.map { |href, t| %(<a href="#{href.sub(/^index/, 'index.html').sub(/^(collections|about)$/, '\1.html')}"#{cur == href ? ' aria-current="page"' : ''}>#{t}</a>) }.join
  <<~H
    <header class="nav">
      <a class="home glass" href="index.html" aria-label="Noko home"><img src="img/mark-dog-tight.png" alt=""></a>
      <nav class="links glass" aria-label="Main">#{links}</nav>
      <a class="btn glass shop" href="seaside.html">Shop Seaside #{ARROW}</a>
    </header>
  H
end

DROP = <<~H
  <section class="drop" id="drop">
    <div class="glow" aria-hidden="true"></div>
    <div class="lens glass refract" aria-hidden="true"></div>
    <h2 class="thin ghost" data-rise>Never want to<br>miss a drop?</h2>
    <div class="side">
      <p>Keep updated on our socials, find us at your local NOKO pop-up, or order&nbsp;online.</p>
      <form class="glass refract" data-drop><label class="mono" for="em" hidden>Email</label><input id="em" type="email" required placeholder="Email address" autocomplete="email"><button class="btn solid" type="submit">Notify me #{ARROW}</button></form>
      <p class="ok mono" hidden>You&rsquo;re on the list. See you at the next drop.</p>
    </div>
  </section>
H

FOOT = <<~H
  <footer class="foot">
    <div class="cols">
      <div><h4 class="mono">Questions</h4><ul><li>Customer support</li><li>Tell us how we did</li><li><a href="index.html#progress">Animals supported</a></li></ul></div>
      <div><h4 class="mono">Socials</h4><ul><li>Instagram</li><li>X (Twitter)</li><li>TikTok</li></ul></div>
      <div><h4 class="mono">Contact us</h4><ul><li>Email</li><li>Phone</li><li>Address</li></ul></div>
      <div class="credit mono"><span>NOKO is a concept brand</span><a href="../noko-blind-box">Designed by Okjess</a></div>
    </div>
    <p class="big display ghost" aria-hidden="true">Noko</p>
  </footer>
  <script src="noko.js?v=#{V}" defer></script>
  </body>
  </html>
H

def page(slug, title, desc, cur, body)
  html = head(slug, title, desc) + nav(cur) + %(<main>\n) + body + DROP + %(</main>\n) + FOOT
  File.write(File.join(OUT, "#{slug}.html"), html)
  puts "noko/#{slug}.html  #{(html.bytesize / 1024.0).round} KB"
end

ANIMALS = [['Eastern Cougar', 'cougar', 'Forest'], ['Orca', 'orca', 'Seaside'], ['Black-footed Ferret', 'ferret', 'Caves'], ['Blanding’s Turtle', 'turtle', 'Forest'],
           ['Pacific Great Blue Heron', 'heron', 'Seaside'], ['Bobolink', 'bobolink', 'Forest'], ['Peary Caribou', 'caribou', 'Forest'], ['Burrowing Owl', 'owl', 'Caves'],
           ['Porbeagle Shark', 'shark', 'Seaside'], ['Collared Pika', 'pika', 'Caves']]

# ------------------------------------------------------------------ home
page('index', 'NOKO | Art that gives back', 'NOKO is a blind box series of hand-sculpted, hand-painted figures. 30% of every purchase goes to endangered animals. Now dropping: the Seaside Collection.', 'index', <<~H)
  <section class="hero">
    <video class="hero-vid" src="img/jellyfish.mp4" poster="img/jellyfish.jpg" muted loop playsinline preload="none" data-auto aria-hidden="true"></video>
    <div class="hero-shade"></div>
    <div class="hero-foot mono"><span>(01) Seaside collection</span><span>Available March&ndash;May, 2026</span></div>
    <p class="hero-intro mono"><b>(noun)</b>A small, curious &ldquo;child of nature.&rdquo; Hand-sculpted blind box figures for endangered animals.</p>
    <h1 class="hero-word display ghost" data-speed="-.12">Noko</h1>


    <div class="hero-card glass refract card blobby">
      <ul><li>Handmade by artists.</li><li>30% of proceeds go to endangered animals.</li><li>Limited collections.</li></ul>
      <a class="btn glass" href="seaside.html">Shop Seaside Collection #{ARROW}</a>
    </div>
  </section>

  <section class="def" data-track>
    <h2 class="def-word thin ghost" data-rise>Noko</h2>
    <p class="def-pron mono">Noko (のこ / noh-koh) &mdash; noun</p>
    <div class="def-card glass refract card blobby-r" data-from>
      <p class="label mono">Definition:</p>
      <p class="big">A small, curious &ldquo;child of nature.&rdquo;</p>
      <p class="body">Derived from the Japanese phrasing no ko (の子), meaning &ldquo;child of.&rdquo; Used to describe gentle, creature-like spirits or figures symbolizing the offspring of the natural world&mdash; embodiments of life, innocence, and the fragile balance between species and their environment.</p>
    </div>
    #{icon('scorpion', 'float f1').sub('class="icon', 'data-to data-speed=".18" class="icon')}
    #{icon('rhino', 'float f2').sub('class="icon', 'data-to data-speed="-.1" class="icon')}
    #{icon('puffin', 'float f3').sub('class="icon', 'data-to data-speed=".3" class="icon')}
  </section>

  <section class="diff">
    <p class="kicker mono"><span>What makes Noko different</span><span class="muted">(03)</span></p>
    <div class="diff-row"><span class="n mono">(01)</span><h3 class="thin ghost" data-rise>Handmade<br>by artists.</h3><img class="box" src="img/box-seaside.png" alt="Noko blind box, Seaside Collection" data-speed=".14" data-liquid></div>
    <div class="diff-row"><span class="n mono">(02)</span><h3 class="thin ghost" data-rise>30% of proceeds go to<br>endangered animals.</h3><img class="box" src="img/box-forest.png" alt="Noko blind box, Forest Collection" data-speed="-.1" data-liquid></div>
    <div class="diff-row"><span class="n mono">(03)</span><h3 class="thin ghost" data-rise>Limited<br>collections.</h3><img class="box" src="img/box-caves.png" alt="Noko blind box, Caves Collection" data-speed=".2" data-liquid></div>
  </section>

  <section class="prog" id="progress">
    <div class="prog-head"><span class="prog-n display ghost">10</span><h2 class="mono">&lt;Animals successfully rehabilitated&gt;</h2></div>
    <ul class="prog-list">
  #{ANIMALS.each_with_index.map { |(n, img, w), i| %(    <li data-img="img/animal-#{img}.jpg"#{img == 'shark' ? ' data-pos="10% 45%"' : ''}><span class="mono muted">#{format('%02d', i + 1)}</span><span class="nm">#{n}</span><img class="thumb#{img == 'shark' ? ' face' : ''}" src="img/animal-#{img}.jpg" alt="" loading="lazy"></li>) }.join("\n")}
    </ul>
    <p class="note mono">*Individual animals under the care of NOKO keepers.</p>
    <div class="blobpic" aria-hidden="true"><div class="in"><img alt="" src="img/animal-cougar.jpg"></div></div>
  </section>
H

# ------------------------------------------------------------------ collections
COLLS = [['Seaside', 'seaside', true], ['Forest', 'forest', false], ['Desert', 'desert', false], ['Caves', 'caves', false]]
page('collections', 'Collections | NOKO', 'Browse NOKO blind box collections: the current Seaside Collection, plus Forest, Desert and Caves.', 'collections', <<~H)
  <section class="page-hero">
    <h1 class="thin ghost" data-rise>Browse by<br><span class="indent">collection</span></h1>
    <p class="aside mono">Drops are limited and released as collections, like the current Seaside Collection, while past ones are archived.</p>
  </section>
  <section class="colls">
  #{COLLS.each_with_index.map { |(n, k, now), i|
    tag = now ? %(<span class="tag mono">Current drop &rarr;</span>) : %(<span class="tag glass mono">Archived &rarr;</span>)
    inner = %(<span class="num display ghost">#{format('%02d', i + 1)}</span><div class="stage"><img class="a" src="img/box-#{k}.png" alt="Noko blind box, #{n} Collection" data-liquid></div><div class="meta"><h2 class="name display">#{n}<br><span class="mono muted">Collection</span></h2>#{tag}</div>)
    %(  <a class="coll#{now ? ' now' : ''}" href="#{k}.html">#{inner}</a>)
  }.join("\n")}
  </section>
H

# ------------------------------------------------------------------ about
page('about', 'About | NOKO', 'NOKO is a blind box project rooted in care for endangered animals. Every figure is hand-sculpted and painted, and 30% of every purchase goes to conservation.', 'about', <<~H)
  <section class="page-hero">
    <h1 class="thin ghost" data-rise>We make art<br><span class="indent">that gives back</span></h1>
  </section>
  <section class="about-intro">
    <div class="pic"><img src="img/box-tall.png" alt="Noko blind box" data-liquid data-speed=".08">#{icon('fox').sub('class="icon', 'data-speed="-.15" class="icon')}</div>
    <div class="txt">
      <p>Noko is a blind box project rooted in care for endangered animals and the people working to rehabilitate them. Each drop focuses on a specific group of animals, with 30% of every purchase going directly toward conservation and recovery efforts.</p>
      <p class="muted">But this isn&rsquo;t your typical collectible. Every figure is hand-sculpted and painted, created slowly and intentionally. That process turns each piece into something more than a toy&mdash;it&rsquo;s a small work of art with a purpose behind it.</p>
    </div>
  </section>
  <section class="care">
    <h2 class="display ghost" data-rise>Real care,<br><span class="indent">real outcomes</span></h2>
    <p class="lede">Through every Noko purchase, we&rsquo;re able to support hands-on rehabilitation efforts for endangered species. These are animals that have been protected, treated, and, when possible, successfully returned to their natural environments.</p>
    <div class="names glass refract blobby">
      <h3 class="mono">Animals Successfully Rehabilitated</h3>
      <p class="list">#{ANIMALS.map(&:first).join(', ')}.</p>
      <p class="foot2">Each name reflects the care, time, and dedication behind real rehabilitation; showing how small contributions can support something much bigger.</p>
    </div>
  </section>
  <section class="marquee" aria-hidden="true"><div class="row">#{(%w[manta puffin hammerhead albatross seal octopus scorpion camel rhino fox sit] * 2).map { |n| icon(n) }.join}</div></section>
  <section class="drops">
    <p>Drops are limited and released as collections, like the current <a href="seaside.html">Seaside Collection</a>, while past ones are archived. Each animal has its own identity within the system, reflected through custom icons and design elements that carry across the brand.</p>
    <p class="muted">Everything is connected&mdash;from the moment you open a box to the impact it supports. It&rsquo;s about creating something simple, thoughtful, and lasting&mdash;an experience that feels good to be part of.</p>
  </section>
H

# ------------------------------------------------------------------ collection pages (same layout for all four)
# copy, dates, animals, icons and videos all come from the Framer site's collection pages
COLL_PAGES = [
  ['seaside', 'Seaside', 'Current drop', 'Available March&ndash;May, 2026',
   'These coastal and marine animals face overfishing, pollution, and habitat loss. Each figure is unique, handmade from clay, and hand-painted. 30% of your purchase supports marine rehabilitation, protecting breeding grounds and cleaning coastlines for safer seas.',
   [['Atlantic Puffin', 'puffin'], ['Hammerhead Shark', 'hammerhead'], ['Roughy Umbrella Octopus', 'octopus'], ['Waved Albatross', 'albatross'], ['Monk Seal', 'seal'], ['Manta Ray', 'manta']]],
  ['forest', 'Forest', 'Archive', 'Available May&ndash;July, 2025',
   'These forest animals face deforestation, fires, and illegal hunting. Each figure is unique, handmade from clay, and hand-painted. 30% of your purchase supports forest rehab centers, protecting habitats and helping these species thrive.',
   [['Red Deer', 'forest-deer'], ['Sumatran Striped Rabbit', 'forest-rabbit'], ['Kakapo', 'forest-kakapo'], ['Gobi Bear', 'forest-bear'], ['Amur Leopard', 'forest-leopard'], ['Black Squirrel Monkey', 'forest-monkey']]],
  ['desert', 'Desert', 'Archive', 'Available August&ndash;November, 2025',
   'These desert animals face poaching, habitat loss, and climate challenges. Each figure is unique, handmade from clay, and hand-painted. 30% of your purchase supports desert restoration, replenishing scarce water sources and protecting fragile arid habitats.',
   [['Addax', 'desert-addax'], ['Bactrian Camel', 'desert-camel'], ['North African Ostrich', 'desert-ostrich'], ['Mojave Desert Tortoise', 'desert-tortoise'], ['Riverine Rabbit', 'desert-rabbit'], ['Black Rhino', 'desert-rhino']]],
  ['caves', 'Caves', 'Archive', 'Available December&ndash;February 2026',
   'These cave animals face habitat disturbance, pollution, and human impact. Each figure is handmade from clay and painted by hand. 30% of your purchase supports cave habitat protection, restoring clean water and safe underground spaces.',
   [['Cave Wrinkled Ground Frog', 'caves-frog'], ['Beauty Rat Snake', 'caves-snake'], ['Townsend’s Big Eared Bat', 'caves-bat'], ['Brazilian Cave Scorpion', 'caves-scorpion'], ['Devils Hole Pupfish', 'caves-pupfish'], ['Jollyville Plateau Salamander', 'caves-salamander']]],
]
VIDEO = { 'seaside' => '../media/Rrg2qJAJHJRopyiIjcKx4pVZ3Ik.mp4', 'caves' => 'img/caves.mp4', 'desert' => 'img/desert.mp4', 'forest' => 'img/forest.mp4' }
COLL_PAGES.each_with_index do |(k, name, status, when_, desc, animals), i|
  now = k == 'seaside'
  nk, nname = COLL_PAGES[(i + 1) % COLL_PAGES.size].values_at(0, 1)
  media = %(<video src="#{VIDEO[k]}" poster="img/#{k}-poster.jpg" muted loop playsinline preload="none" data-auto aria-hidden="true"></video>)
  btn = now ? %(<a class="btn solid" href="#drop">Purchase now #{ARROW}</a>) : %(<a class="btn solid" href="seaside.html">Shop the current drop #{ARROW}</a>)
  boxes = %w[seaside-a seaside-b seaside-c seaside-d]   # the same four box shots appear on every collection page on the Framer site
  tiles = animals.map { |n, src| %(    <div class="tile">#{icon(src)}<p class="mono">#{n}</p></div>) }.join("\n")
  page(k, "#{name} Collection | NOKO", "The NOKO #{name} Collection: hand-sculpted, hand-painted blind box figures. 30% of every purchase supports animal rehabilitation.", k, <<~H)
    <section class="sea-hero" style="--c:var(--#{k})">
      <div class="sea-top">
        <div class="sub mono"><span>(#{format('%02d', i + 1)}) #{status}</span><span class="muted">#{when_}</span></div>
        <h1 class="display ghost" data-rise>#{name}</h1>
        <span class="mono muted">Collection</span>

      </div>
      <div class="frame">#{media}</div>
      <div class="sea-info">
        <p>#{desc.sub(/ (?=\S+\z)/, '&nbsp;')}</p>
        #{btn}
      </div>
    </section>
    <section class="support">
      <div class="head"><h2 class="thin ghost" data-rise>Animals<br>supported</h2><p class="mono muted">(#{format('%02d', animals.size)}) in this collection</p></div>
      <div class="grid">
    #{tiles}
      </div>
    </section>
    <section class="boxes">
      <div class="strip">
    #{boxes.map { |b| %(    <figure><img src="img/box-#{b}.png" alt="Noko blind box, #{name} Collection" loading="lazy"></figure>) }.join("\n")}
      </div>
      <div class="promise"><p>Handmade by artists.</p><p>30% of proceeds go to endangered animals.</p><p>Limited collections.</p></div>
    </section>
    <section class="next"><a href="#{nk}.html"><span class="mono muted">Next collection</span><span class="display ghost">#{nname} &rarr;</span></a></section>
  H
end
