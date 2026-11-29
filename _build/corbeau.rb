# Builds the CORBEAU concept site (okjess.com/corbeau/): home, menu, about, book a table.
# Usage: ruby _build/corbeau.rb <site folder>    (look + motion live in corbeau/corbeau.css and corbeau/corbeau.js)
# Copy, menu, prices, hours and events are from the Framer site.
SITE = ARGV[0] or abort 'site folder?'
OUT = File.join(SITE, 'corbeau')
DOMAIN = 'https://okjess.com/corbeau/'
ARROW = %(<svg viewBox="0 0 22 10" fill="none" stroke="currentColor" stroke-width="1" aria-hidden="true"><path d="M0 5h21M17 1l4 4-4 4"/></svg>)
RING = %(<svg viewBox="0 0 100 60" preserveAspectRatio="none" aria-hidden="true"><path d="M54 5 C 22 3, 3 17, 6 33 C 9 51, 41 58, 67 53 C 91 48, 99 33, 92 19 C 85 6, 60 2, 36 9"/></svg>)
def circled(t) %(<span class="circled">#{t}#{RING}</span>) end
CROW = %(<img class="crow" src="img/crow.png" alt="">)   # plain image (masks don't show when opened from files)
ADDRESS = '70 Rue Saint-Paul, Montreal, QC H3Z 2R6'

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
    <meta property="og:image" content="#{DOMAIN}img/photo-cocktail.jpg">
    <meta name="theme-color" content="#efebe0">
    <link rel="icon" href="img/crow.png" type="image/png">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400&family=Azeret+Mono:wght@500&family=Schibsted+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    <link rel="preload" href="fonts/lindsey-signature.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="stylesheet" href="corbeau.css">
    </head>
    <body>
    <div class="desk-only" role="dialog" aria-modal="true" aria-labelledby="desk-t">
      <a class="desk-logo" href="../" aria-label="Okjess home"><svg viewBox="-6 -6 102 102" aria-hidden="true"><g stroke="currentColor" stroke-width="9" stroke-linecap="round" fill="none"><line x1="45" y1="4" x2="45" y2="76"/><line x1="9" y1="40" x2="81" y2="40"/><line x1="30" y1="25" x2="60" y2="55"/><line x1="60" y1="25" x2="30" y2="55"/><line x1="30" y1="55" x2="8" y2="82"/></g></svg></a>
      <div>
        <p class="desk-k">Corbeau &mdash; concept site</p>
        <h1 id="desk-t">Please view on a desktop browser.</h1>
        <p class="desk-s">This site is made for bigger screens. Open okjess.com/corbeau on your computer to see it properly.</p>
      </div>
      <div class="desk-links"><a href="../corbeau-mocktail-lounge">See the Corbeau case study &rarr;</a><a href="../">Back to Okjess &rarr;</a></div>
    </div>
  H
end

def nav(cur)
  l = ->(h, t, k) { %(<a class="label" href="#{h}"#{cur == k ? ' aria-current="page"' : ''}>#{t}</a>) }
  <<~H
    <header class="nav">
      <div class="side">#{l['menu.html', 'Menu', 'menu']}#{l['about.html', 'About', 'about']}</div>
      <a class="logo" href="index.html"><img src="img/logo-nav.png" alt="Corbeau, mocktail lounge"></a>
      <div class="side r">#{l['book-a-table.html', 'Book a table', 'book']}#{l['book-a-table.html#reserve', 'Reserve', 'reserve']}</div>
    </header>
  H
end

FOOT = <<~H
  <footer class="foot">
    <div><h4 class="label">Socials</h4><ul><li>Instagram</li><li>TikTok</li><li>X (Twitter)</li></ul></div>
    <div><h4 class="label">Address</h4><ul><li>70 Rue Saint-Paul</li><li>Montreal, QC</li><li>H3Z 2R6</li></ul></div>
    <div><h4 class="label">Contact us</h4><ul><li>Phone</li><li>Email</li><li>Postal</li></ul></div>
    <div class="end">#{CROW}<a class="label" href="../corbeau-mocktail-lounge">A concept by Okjess</a></div>
  </footer>
  <div class="foot-sign label"><span>Corbeau mocktail lounge</span><span>Since 2018</span></div>
  <script src="corbeau.js" defer></script>
  </body>
  </html>
H

def page(slug, title, desc, cur, body)
  html = head(slug, title, desc) + nav(cur) + "<main>\n" + body + "</main>\n" + FOOT
  File.write(File.join(OUT, "#{slug}.html"), html)
  puts "corbeau/#{slug}.html  #{(html.bytesize / 1024.0).round} KB"
end

MENU = [
  ['Seasonal', '13.00', :paper, 'art-morningbird', [
    ['Sundown', 'Peach juice, mango puree, vanilla, grapefruit, kombucha, pink salt.'],
    ['Knockout', 'Tart cherry juice, coconut water, nectarine, cinnamon, agave, kombucha.'],
    ['Morning Bird', 'Fig, lemon, honey, ginger juice, kombucha, elderberry puree, pineapple.'],
    ['Solana', 'Plum, plum syrup, peach nectar, kombucha, aloe juice, pineapple water.'],
    ['Lagoon', 'Coconut cream, passion fruit puree, lime juice, vanilla syrup, tangerine, kombucha.']]],
  ['Favourites', '11.00', :art, 'art-rosemary', [
    ['Flamingo', 'Orange juice, lemon, yuzu puree, honey, kombucha, pomelo, pink salt.'],
    ['Pink Harbour', 'Peach puree, goji juice, honey, vanilla, nectarine, kombucha, pink salt.'],
    ['Southside', 'Raspberry, ginger, rosemary, aloe, lime, coconut water, elderberry, kombucha.'],
    ['Easy Breezy', 'Lychee puree, coconut milk, agave, mango nectar, raspberry, sedum.'],
    ['The Pinery', 'Cranberry puree, kombucha, pomegranate juice, raspberry syrup, pine.']]],
  ['Originals', '9.00', :art, 'art-lavender', [
    ['Blue Moon', 'Blueberry, spirulina, matcha, vanilla syrup, pineapple puree, kombucha, lavender.'],
    ['Hightide', 'Pomegranate juice, cherry puree, agave, coconut water, kombucha, mint.'],
    ['Thyme Time', 'Kumquat, thyme, yuzu puree, melon juice, agave, lemon, sparking pineapple water.'],
    ['Night Cap', 'Tart cherry juice, hibiscus and elderberry tea, elderberry puree, lemon, rosemary.'],
    ['Uptown', 'Tangerine juice, mandarin puree, blood orange, coconut milk, kombucha.']]],
  ['Bites', nil, :art, 'art-bruschetta', [
    ['Torched Brulee Sushi', 'Fresh salmon, avocado, spicy sriracha and cucumber, torched to crispy perfection.', '20.00'],
    ['Peach Bruschetta', 'Artisan baguette topped with olive oil, prosciutto, burrata, peach, and finished with a drizzle of honey.', '18.00'],
    ['French Charcuterie', 'A collection of our finest french cheeses and cured meats, with a scatter of seasonal fruits and herbs.', '25.00'],
    ['Honeyed Baba Ganoush', 'Eggplant spread with tahini, lemon juice and olive oil, served with fired pita.', '18.00'],
    ['Crispy Coconut Prawns', 'Atlantic prawns covered in a sweet and salty coconut coating, paired with our house made chili chutney.', '18.00']]],
]
def find(name) MENU.each { |sec, price, _, _, items| items.each { |n, d, p| return [sec, p || price, d] if n == name } }; nil end

# featured on the home page as specification cards: [drink, artwork, handwritten note]
FEATURED = [['Blue Moon', 'art-lavender', 'buzz-free'], ['Southside', 'art-rosemary', 'gut-friendly'], ['Peach Bruschetta', 'art-bruschetta', 'Bites']]
SECTIONS = %w[Seasonal Favourites Originals Bites]

ABOUT_1 = 'From a bold 2018 vision to a celebrated lounge, Corbeau reinvents social drinking. Our buzz-free, gut-friendly creations blend wellness with sophistication; mocktails that are luxurious, refreshing, and unforgettable.'
ABOUT_2 = 'At Corbeau, we believe in mindful connection. Our lounge is a safe, welcoming space where wellness meets enjoyment; healthy, thoughtful drinks that nourish the body and spark conversation.'

def ticket_hours
  <<~H
    <div class="ticket rv">
      <div class="t-head">Opening <b>Hours</b></div>
      <div class="t-row" style="--n:2"><div class="t-cell"><span class="label">Monday &ndash; Thursday</span><span class="hand">5 pm &ndash; 10 pm</span></div><div class="t-cell"><span class="label">Friday &ndash; Sunday</span><span class="hand">5 pm &ndash; Midnight</span></div></div>
    </div>
  H
end
def ticket_events
  <<~H
    <div class="ticket rv">
      <div class="t-head">Event <b>Details</b></div>
      <div class="t-row"><div class="t-cell"><span class="label">Bottomless brunches</span><span class="hand">First weekend of every month</span></div></div>
      <div class="t-row" style="--n:2"><div class="t-cell"><span class="label">DJ set</span><span class="hand">Every other weekend</span></div><div class="t-cell"><span class="label">Time</span><span class="hand">9 pm &ndash; Midnight</span></div></div>
      <div class="t-row"><div class="t-cell"><span class="label">Location</span><span class="hand">70 Rue Saint-Paul, Montreal</span></div></div>
    </div>
  H
end

# ------------------------------------------------------------------ home
page('index', 'Corbeau | Mocktail Lounge, Montreal', 'Corbeau is a buzz-free mocktail lounge in Montreal, since 2018. Delicious drinks, no buzz. 70 Rue Saint-Paul.', 'home', <<~H)
  <section class="desk"><div class="desk-in">
    <div class="note l rv"><span class="label">/ Find us</span><p>70 Rue Saint-Paul<br>Montreal, QC<br>H3Z 2R6</p><span class="hand">Since 2018</span></div>
    <svg class="postmark" viewBox="0 0 120 120" aria-hidden="true"><defs><path id="pmring" d="M60 60 m-41 0 a41 41 0 1 1 82 0 a41 41 0 1 1 -82 0"/></defs><circle cx="60" cy="60" r="52" fill="none" stroke="currentColor" stroke-width="1.6"/><circle cx="60" cy="60" r="31" fill="none" stroke="currentColor" stroke-width="1"/><text font-family="Outfit, sans-serif" font-size="9.4" letter-spacing="2.4" fill="currentColor"><textPath href="#pmring">CORBEAU &#183; MOCKTAIL LOUNGE &#183; MONTREAL &#183;</textPath></text><text x="60" y="58" text-anchor="middle" font-family="Gyst, serif" font-size="17" fill="currentColor">No. 18</text><text x="60" y="73" text-anchor="middle" font-family="Outfit, sans-serif" font-size="7.5" letter-spacing="2" fill="currentColor">SINCE 2018</text></svg>
    <div class="stack" role="button" tabindex="0" aria-label="Flip through the photos">
      <div class="print card"><div><p class="hand">Delicious drinks,<br>no buzz.</p><p class="label">Corbeau &nbsp;/&nbsp; Mocktail lounge</p></div></div>
      <div class="print"><img src="img/photo-lounge.jpg" alt="Guests at a table in the Corbeau lounge"><div class="cap"><span class="label">No. 03</span><span class="hand">the lounge</span></div></div>
      <div class="print"><img src="img/photo-cheers.jpg" alt="Two glasses raised in a toast"><div class="cap"><span class="label">No. 02</span><span class="hand">cheers</span></div></div>
      <div class="print"><img src="img/photo-cocktail.jpg" alt="A guest holding a pink mocktail"><div class="cap"><span class="label">No. 01</span><span class="hand">buzz-free</span></div></div>
    </div>
    <div class="note r rv"><p>Our buzz-free, gut-friendly creations blend wellness with sophistication; mocktails that are luxurious, refreshing, and unforgettable.</p><a class="link label" href="book-a-table.html#reserve">Reserve your spot #{ARROW}</a></div>
  </div></section>

  <section class="verse">
    <div class="row"><span class="rv">A safe,</span><span></span><span class="rv">welcoming</span></div>
    <div class="row"><span class="rv">space where</span><div class="coin">#{CROW}</div><span class="rv">wellness</span></div>
    <div class="row"><span class="rv">meets</span><span></span><span class="rv">enjoyment.</span></div>
    <p class="foot label rv">Corbeau &nbsp;/&nbsp; Since 2018</p>
  </section>

  <section class="cards">
    <div class="head"><h2 class="serif rv">From the menu</h2><a class="link label rv" href="menu.html">See the full menu #{ARROW}</a></div>
    <div class="card-row">
  #{FEATURED.each_with_index.map { |(name, art, say), i|
      sec, price, desc = find(name)
      marks = SECTIONS.map { |s| %(<span><span class="box#{s == sec ? ' on' : ''}"></span>#{s}</span>) }.join
      %(    <article class="spec rv">
        <div class="pic"><img src="img/#{art}.png" alt="Watercolour of #{name}" loading="lazy"></div>
        <div class="scrawl" data-in><span class="num">#{circled(format('%02d', i + 1))}</span><span class="say">#{say}</span></div>
        <dl><div><dt>Name</dt><dd>#{name}</dd></div><div><dt>Price</dt><dd>#{price}</dd></div></dl>
        <div><span class="label">Menu</span><div class="marks" style="margin-top:8px">#{marks}</div></div>
        <p class="blurb">#{desc}</p>
        <p class="addr">#{ADDRESS}<br>Corbeau mocktail lounge</p>
      </article>) }.join("\n")}
    </div>
  </section>

  <section class="scene">
    <div class="print-frame rv"><video src="img/lounge.mp4" poster="img/lounge-poster.jpg" muted loop playsinline preload="none" data-auto aria-hidden="true"></video><span class="hand">evenings at Corbeau</span></div>
    <div class="txt rv"><span class="label">About us</span><p>#{ABOUT_2}</p><a class="link label" href="about.html">Our story #{ARROW}</a></div>
  </section>

  <section class="details">
    <div class="say rv"><h2 class="serif">Reservations<br>+ events</h2><p class="hand">Want to book an event with us? Just call!</p><a class="stub" href="book-a-table.html#reserve"><span class="serif">Reserve</span>#{ARROW}</a></div>
    <div style="display:grid;gap:26px">#{ticket_hours}#{ticket_events}</div>
  </section>
H

# ------------------------------------------------------------------ menu
page('menu', 'Menu | Corbeau', 'The Corbeau menu: seasonal, favourite and original mocktails, plus bites. Buzz-free and gut-friendly.', 'menu', <<~H)
  <section class="page-head"><h1 class="serif rv">Food + drink</h1><p class="hand rv">delicious drinks, no buzz.</p></section>
  <section class="menu">
  #{MENU.map { |sec, price, kind, art, items|
      cap = { 'Seasonal' => 'Morning Bird, fig and honey', 'Favourites' => 'Southside, raspberry and rosemary', 'Originals' => 'Blue Moon, blueberry and lavender', 'Bites' => 'Peach Bruschetta, peach and burrata' }[sec]
      pic = %(<figure class="wc#{kind == :paper ? ' paper' : ''}"><img src="img/#{art}.png" alt="Watercolour: #{cap}" loading="lazy"><figcaption class="label">#{cap}</figcaption></figure>)
      rows = items.map { |n, d, p| %(<div class="item"><span class="name">#{n}</span><span class="price">#{p || price}</span><p>#{d}</p></div>) }.join
      %(  <div class="course"><div class="art rv">#{pic}</div><div class="list rv"><h2 class="hand">#{sec}#{price ? %( <span class="label">#{price} each</span>) : ''}</h2>#{rows}</div></div>) }.join("\n")}
  </section>
H

# ------------------------------------------------------------------ about
page('about', 'About | Corbeau', ABOUT_1, 'about', <<~H)
  <section class="page-head"><h1 class="serif rv">About us</h1><p class="hand rv">our story</p></section>
  <section class="story">
    <div class="prints"><div class="print rv"><img src="img/photo-lounge.jpg" alt="The Corbeau lounge" loading="lazy"><div class="cap"><span class="label">Montreal</span><span class="hand">the lounge</span></div></div><div class="print rv"><img src="img/photo-cheers.jpg" alt="Two glasses raised in a toast" loading="lazy"><div class="cap"><span class="label">No. 02</span><span class="hand">cheers</span></div></div></div>
    <div class="txt">
      <p class="rv">#{ABOUT_1}</p>
      <p class="rv">#{ABOUT_2}</p>
      <div class="since rv" data-in><span class="label">Since</span><span class="hand">#{circled('2018')}</span></div>
    </div>
  </section>
H

# ------------------------------------------------------------------ book a table
page('book-a-table', 'Book a Table | Corbeau', 'Reservations and events at Corbeau: opening hours, bottomless brunches, DJ sets, and booking a table.', 'book', <<~H)
  <section class="page-head"><h1 class="serif rv">Reservations<br>+ events</h1><p class="hand rv">Want to book an event with us? Just call!</p></section>
  <section class="book">
    <div class="art rv"><img src="img/art-rosemary.png" alt="" loading="lazy"></div>
    <div class="forms">
      #{ticket_hours}
      #{ticket_events}
      <form class="ticket rv" id="reserve" data-reserve>
        <div class="t-head">Reserve</div>
        <div class="t-row"><label class="t-cell"><span class="label">Add your email or phone number</span><input type="text" name="contact" required autocomplete="email" placeholder="hello@&hellip;"></label></div>
        <div class="t-row" style="--n:2"><label class="t-cell"><span class="label">Date</span><input type="date" name="date" required></label><label class="t-cell"><span class="label">Time</span><input type="time" name="time" required step="900"></label></div>
        <p class="done hand" style="padding-left:16px">Thank you! Corbeau is a concept lounge, so no table was booked.</p>
        <div style="padding:0 16px 16px"><button class="btn send" type="submit">Reserve #{ARROW}</button></div>
      </form>
    </div>
  </section>
H
