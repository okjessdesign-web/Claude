# Builds the SEEKERS concept site (okjess.com/seekers/): home (about + schedule), register, speakers.
# Usage: ruby _build/seekers.rb <site folder>    (look + motion live in seekers/seekers.css and seekers/seekers.js)
# Copy, prices, schedule and speakers are from the Framer site (the schedule was pictures there; here it is text).
SITE = ARGV[0] or abort 'site folder?'
OUT = File.join(SITE, 'seekers')
DOMAIN = 'https://okjess.com/seekers/'
ARROW = %(<svg viewBox="0 0 22 10" fill="none" stroke="currentColor" stroke-width="1.1" aria-hidden="true"><path d="M0 5h21M17 1l4 4-4 4"/></svg>)
def shape(k, c = 'teal', cls = '') %(<img class="shape #{k} #{cls}" src="img/ic-#{k}-#{c}.png" alt="">) end   # plain pre-coloured images (masks don't show when opened from files)
WAVE_UNUSED = %(<svg viewBox="0 0 800 26" preserveAspectRatio="none" aria-hidden="true"><path d="M0 13 Q25 1 50 13 T100 13 T150 13 T200 13 T250 13 T300 13 T350 13 T400 13 T450 13 T500 13 T550 13 T600 13 T650 13 T700 13 T750 13 T800 13" fill="none" stroke="currentColor" stroke-width="1.5"/></svg>)

def head(slug, title, desc, intro = false)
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
    <meta property="og:image" content="#{DOMAIN}img/forest-poster.jpg">
    <meta name="theme-color" content="#ffffff">
    <link rel="icon" href="img/logo-mark.png" type="image/png">
    #{intro ? %(<script>try { if (!sessionStorage.getItem('seekers-intro') && !matchMedia('(prefers-reduced-motion: reduce)').matches && !matchMedia('(max-width: 760px), (pointer: coarse) and (max-height: 500px)').matches) document.documentElement.classList.add('intro'); } catch (e) {}</script>) : ''}
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400&family=Outfit:wght@300;400&family=Azeret+Mono:wght@500&family=Schibsted+Grotesk:wght@500;700&display=swap" rel="stylesheet">
    <link rel="preload" href="fonts/seitu.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="stylesheet" href="seekers.css">
    </head>
    <body>
    <div class="desk-only" role="dialog" aria-modal="true" aria-labelledby="desk-t">
      <a class="desk-logo" href="../" aria-label="Okjess home"><svg viewBox="-6 -6 102 102" aria-hidden="true"><g stroke="currentColor" stroke-width="9" stroke-linecap="round" fill="none"><line x1="45" y1="4" x2="45" y2="76"/><line x1="9" y1="40" x2="81" y2="40"/><line x1="30" y1="25" x2="60" y2="55"/><line x1="60" y1="25" x2="30" y2="55"/><line x1="30" y1="55" x2="8" y2="82"/></g></svg></a>
      <div>
        <p class="desk-k">Seekers &mdash; concept site</p>
        <h1 id="desk-t">Please view on a desktop browser.</h1>
        <p class="desk-s">This site is made for bigger screens. Open okjess.com/seekers on your computer to see it properly.</p>
      </div>
      <div class="desk-links"><a href="../collective-moments">See the Seekers case study &rarr;</a><a href="../">Back to Okjess &rarr;</a></div>
    </div>
  H
end

def nav(cur)
  items = [['speakers.html', 'Speakers', 'speakers'], ['index.html#schedule', 'Schedule', 'schedule'], ['index.html#about', 'About', 'about']]
  <<~H
    <header class="nav">
      <a class="home" href="index.html" aria-label="Seekers home">#{shape('binos')}</a>
      <button class="menu-btn label" type="button" aria-expanded="false">Menu</button>
      <ul class="links label">#{items.map { |h, t, k| %(<li><a href="#{h}"#{cur == k ? ' aria-current="page"' : ''}>#{t}</a></li>) }.join}<li><a class="btn" href="register.html"#{cur == 'register' ? ' aria-current="page"' : ''}>Register #{ARROW}</a></li></ul>
    </header>
  H
end

FOOT = <<~H
  <footer class="foot">
    <div class="foot-top">
      <a class="foot-logo" href="index.html" aria-label="Seekers home"><img class="wordmark-sm" src="img/wordmark-white.png" alt="Seekers"></a>
      <div class="foot-cta"><p>Toronto, March 5&ndash;7, 2026</p><a class="btn white" href="register.html">Register #{ARROW}</a></div>
    </div>
    <div class="cols">
      <div><h4 class="label">Register</h4><ul><li><a href="register.html">Toronto 2026</a></li><li>Vancouver 2027</li><li>Ottawa 2028</li></ul></div>
      <div><h4 class="label">Contact</h4><ul><li>Email</li><li>Phone</li><li>Address</li></ul></div>
      <div><h4 class="label">About Us</h4><ul><li>Socials</li><li>Testimonials</li><li>Founders</li></ul></div>
      <div><h4 class="label">Explore</h4><ul><li><a href="speakers.html">Speakers</a></li><li><a href="index.html#schedule">Schedule</a></li><li><a href="index.html#about">About</a></li></ul></div>
    </div>
    <div class="foot-base label"><span>Seekers, Ageless Adventure Expo</span><a href="../collective-moments">A concept by Okjess</a></div>
  </footer>
  <script src="seekers.js" defer></script>
  </body>
  </html>
H

def page(slug, title, desc, cur, body, intro = false)
  html = head(slug, title, desc, intro) + nav(cur) + "<main>\n" + body + "</main>\n" + FOOT
  File.write(File.join(OUT, "#{slug}.html"), html)
  puts "seekers/#{slug}.html  #{(html.bytesize / 1024.0).round} KB"
end

# [kind, host, what, where + when]   — from the three schedule pictures on the Framer site
DAYS = [
  [['Dream Workshop', 'Expedia', 'Plan your dream trip, with the help of a travel agent!', 'Hall A: 10am–3pm'],
   ['Travel Lottery', 'Exodus Travels', 'Free scratch tickets', 'Hall B: 12pm–2pm'],
   ['Discovery Panel', 'Lonely Planet', 'Q&amp;A with Ted Gibbons', 'Theatre B: 2pm–3pm'],
   ['Keynote Speaker', 'National Geographic', 'Nancy Desmond on respectful photography', 'Theatre B: 3pm–4pm'],
   ['Travel Bingo', 'Lonkey Planet', 'Mingle and play!', 'Hall A: 4pm–5pm'],
   ['Keynote Speaker', 'ElderTreks', 'Richard Wu on the comfortable and affordable travel experience', 'Theatre B: 3pm–4pm']],
  [['Dream Workshop', 'Expedia', 'Plan your dream trip, with the help of a travel agent!', 'Hall A: 10am–3pm'],
   ['Travel Lottery', 'Exodus Travels', 'Free scratch tickets', 'Hall B: 12pm–2pm'],
   ['Discovery Panel', 'Lonely Planet', 'Q&amp;A with Ted Gibbons', 'Theatre B: 2pm–3pm'],
   ['Keynote Speaker', 'National Geographic', 'Nancy Desmond on respectful photography', 'Theatre B: 3pm–4pm'],
   ['Travel Bingo', 'Lonkey Planet', 'Mingle and compete with some lighthearted laughs and snacks!', 'Hall A: 4pm–5pm'],
   ['Keynote Speaker', 'ElderTreks', 'Richard Wu on the comfortable and affordable travel experience', 'Theatre B: 3pm–4pm']],
  [['Loot Workshop', 'Expedia', 'Design and pack your own travel lootbag!', 'Hall A: 10am–3pm'],
   ['Travel Lottery', 'Exodus Travels', 'Free scratch tickets', 'Hall B: 12pm–2pm'],
   ['Discovery Panel', 'History Canada', 'Q&amp;A with Robert Blake', 'Theatre B: 2pm–3pm'],
   ['Keynote Speaker', 'National Geographic', 'Carter Raine on foreign politics and safety', 'Theatre B: 3pm–4pm'],
   ['Travel Games', 'Expedia', 'Win free trips, experiences, mingle, and compete!', 'Hall A: 4pm–5pm'],
   ['Keynote Speaker', 'SunWing', 'Anna Kamski on leisure and kicking back', 'Theatre B: 3pm–4pm']],
]
DATES = ['March 5', 'March 6', 'March 7']
PASSES = [['Regular Pass', '$80', ['Full access to keynotes', 'Event and game access', 'Freebie lottery travel tickets']],
          ['Travel Pass', '$100', ['Special access to workshops', 'One on one Q&amp;A with speakers', 'Travel loot bag included']],
          ['Group Pass (5 people)', '$250', ['Experience Seekers as a group', 'Meet likeminded travelers', 'Travel pass included']]]
FAQ = [['How does Seekers work?', 'Seekers is 55+ exposition that welcomes all kinds of adventure. You simply sign up here, meet us at Meridian Hall, Toronto, on your chosen date, and attend all the keynotes and activities you like!'],
       ['What is the group pass?', 'The group pass allows you to register as a group up to 5 people. With this pass, you also have the same perks as the travel pass.'],
       ['What pass should I choose?', 'The regular pass will allow you to experience Seekers at its core; keynotes, games, vendors, and panelists. The travel pass takes this up a notch, with special workshop access and one on one talks with select speakers.']]
SPEAKERS = [['Ted Gibbons', 'Lonely Planet', 'ted', 'A longtime contributor to Lonely Planet, Ted Gibbons proves that curiosity doesn’t retire. He shares stories and practical insights on embracing adventure later in life; traveling with confidence, laughs, and a sense of fun at any age.'],
            ['Nancy Desmond', 'National Geographic', 'nancy', 'A National Geographic photographer who has traveled extensively across the globe, Nancy Desmond brings a sharp eye and grounded perspective to travel. Her talks focus on navigating the world safely, respectfully, and thoughtfully—especially for older travelers exploring unfamiliar places.'],
            ['Richard Wu', 'ElderTreks', 'richard', 'Featured on ElderTreks, Richard Wu specializes in designing meaningful adventures for mature travelers. He offers practical guidance on traveling smarter—maximizing value, staying comfortable, and choosing experiences that are both enriching and budget conscious.']]

DAY_ICON = %w[plane ship gondola]

# ------------------------------------------------------------------ home
page('index', 'Seekers | Ageless Adventure Expo, Toronto 2026', 'Seekers is a travel expo for adults 55+ who are adventurous and eager to explore. March 5–7, 2026 at Meridian Hall, Toronto.', 'home', <<~H, true)
  <section class="hero" id="top">
    <video src="img/forest.mp4" poster="img/forest-poster.jpg" muted loop playsinline preload="none" data-auto aria-hidden="true"></video>
    <div class="center"><h1 class="wordmark"><img src="img/wordmark-white.png" alt="Seekers"></h1><span class="label">Ageless Adventure Expo</span></div>
    <div class="bar"><span class="label">March 5&ndash;7, 2026 &nbsp;/&nbsp; Meridian Hall, Toronto</span><a class="btn white" href="register.html">Register today #{ARROW}</a></div>
    <div class="cover">#{shape('binos', 'white')}</div>
  </section>
  <button class="intro-skip label" type="button">Skip intro</button>

  <section class="lead">
    <div><h2 class="head rv">Looking for the trip of a lifetime?</h2><p class="soft rv">You&rsquo;re in the right place.</p></div>
    <dl class="facts rv"><div><dt class="label">Dates</dt><dd>March 5&ndash;7, 2026</dd></div><div><dt class="label">Venue</dt><dd>Meridian Hall, Toronto ON</dd></div><div><dt class="label">Presented by</dt><dd>National Geographic, Lonely Planet, and ElderTreks</dd></div><div><dt class="label">Coming next</dt><dd>Vancouver 2027 &nbsp;/&nbsp; Ottawa 2028</dd></div></dl>
  </section>

  <section class="about" id="about">
    <div class="pillar">
      <div class="pic rv-img"><img src="img/traveller-coast.jpg" alt="A traveller smiling on a sunny coast" loading="lazy"></div>
      <div class="txt"><div class="art rv">#{shape('ship', 'sea')}</div><span class="label rv">01</span><h2 class="head rv">Experience.</h2><p class="rv">Leisure-driven travel focused on comfort, culture, and connection&mdash;exploring the world at your own pace.</p></div>
    </div>
    <div class="pillar flip">
      <div class="pic rv-img"><img src="img/traveller-hiker.jpg" alt="A traveller on a forest trail" loading="lazy"></div>
      <div class="txt"><div class="art rv">#{shape('gondola', 'sea')}</div><span class="label rv">02</span><h2 class="head rv">Adventure.</h2><p class="rv">From bold expeditions to gentle firsts, Seekers celebrates every kind of adventure and every way to travel.</p></div>
    </div>
  </section>

  <section class="start">
    <h2 class="head rv">Let&rsquo;s get you<br>started here</h2>
    <a class="btn white rv" href="register.html">See the passes #{ARROW}</a>
  </section>

  <section class="sched" id="schedule">
    <div class="sched-head">
      <h2 class="head rv">Seekers<br>schedule</h2>
      <div class="meta label rv"><span>March 5&ndash;7, 2026</span><span class="soft">Meridian Hall, Toronto ON</span></div>
    </div>
    <div class="days">
  #{DAYS.each_with_index.map { |sess, i| %(    <article class="day">
        <div class="top"><span class="label">#{DATES[i]}</span><h3>Day #{i + 1}: Toronto 2026</h3></div>
        <div class="icon">#{shape(DAY_ICON[i], i == 2 ? 'teal' : 'white')}</div>
        <div class="list">#{sess.map { |k, h, w, t| %(<div class="s"><span class="label">#{k}</span><span class="host">#{h}</span><span class="what">#{w}</span><span class="when label">#{t}</span></div>) }.join}</div>
        <div class="bottom"><span class="label">Seekers 2026</span><span class="big">#{format('%02d', i + 1)}</span></div>
      </article>) }.join("\n")}
    </div>
    <p class="presented label soft rv">Presented by National Geographic, Lonely Planet, and ElderTreks</p>
  </section>
H

# ------------------------------------------------------------------ register
PASS_ICON = %w[plane ship binos]
page('register', 'Register | Seekers 2026', 'Register for Seekers 2026 in Toronto: Regular Pass $80, Travel Pass $100, Group Pass $250.', 'register', <<~H)
  <section class="page-top">
    <div><h1 class="head rv">Register for<br>Seekers 2026</h1><p class="soft rv">We can&rsquo;t wait to have you!</p></div>
    <dl class="facts rv"><div><dt class="label">Dates</dt><dd>March 5&ndash;7, 2026</dd></div><div><dt class="label">Venue</dt><dd>Meridian Hall, Toronto ON</dd></div><div><dt class="label">Presented by</dt><dd>National Geographic, Lonely Planet, and ElderTreks</dd></div><div><dt class="label">Coming next</dt><dd>Vancouver 2027 &nbsp;/&nbsp; Ottawa 2028</dd></div></dl>
  </section>
  <section class="quote">
    <blockquote class="rv">&ldquo;Seekers expanded my horizons, and inspired me to take charge on my travel goals. I&rsquo;ve never looked back since!&rdquo;<cite class="label soft">Kathy Duggal, Seekers 2025</cite></blockquote>
  </section>
  <section class="passes">
    <div class="h"><h2 class="head rv">Pricing</h2><span class="label soft rv">Seekers 2026, Toronto ON</span></div>
    <div class="pass-row">
  #{PASSES.each_with_index.map { |(n, p, perks), i| %(    <div class="pass rv"><div class="ico">#{shape(PASS_ICON[i], i == 0 ? 'teal' : 'white')}</div><span class="label">#{n}</span><span class="price">#{p}</span><ul>#{perks.map { |x| "<li>#{x}</li>" }.join}</ul><button class="btn" type="button" data-signup>Sign up #{ARROW}</button></div>) }.join("\n")}
    </div>
  </section>
  <section class="faq">
    <h2 class="head rv">FAQ</h2>
    <div>#{FAQ.map { |q, a| %(<details class="rv"><summary>#{q}</summary><p>#{a}</p></details>) }.join}</div>
  </section>
  <div class="toast label" role="status">Thanks! Seekers is a concept event, so passes aren&rsquo;t on sale.</div>
H

# ------------------------------------------------------------------ speakers
page('speakers', 'Speakers | Seekers 2026', 'Featured speakers at Seekers 2026: Ted Gibbons of Lonely Planet, Nancy Desmond of National Geographic and Richard Wu of ElderTreks.', 'speakers', <<~H)
  <section class="page-top">
    <div><h1 class="head rv">Featured<br>speakers</h1><p class="soft rv">All at Seekers 2026!</p></div>
    <dl class="facts rv"><div><dt class="label">Lonely Planet</dt><dd>Ted Gibbons</dd></div><div><dt class="label">National Geographic</dt><dd>Nancy Desmond</dd></div><div><dt class="label">ElderTreks</dt><dd>Richard Wu</dd></div><div><dt class="label">Where</dt><dd>Theatre B, Meridian Hall</dd></div></dl>
  </section>
  <section class="speakers">
  #{SPEAKERS.each_with_index.map { |(n, org, k, bio), i| %(  <article class="speaker"><div class="pic rv-img"><img src="img/speaker-#{k}.jpg" alt="#{n}" loading="lazy"></div><div class="txt"><span class="label soft rv">#{format('%02d', i + 1)} &nbsp;/&nbsp; #{org}</span><h2 class="head rv">#{n}</h2><p class="rv">#{bio}</p></div></article>) }.join("\n")}
  </section>
  <section class="closer">
    <div class="words"><p class="rv">Learn from those who&rsquo;ve gone before, then go your own way.</p><a class="btn white rv" href="register.html">Register now #{ARROW}</a></div>
  </section>
H
