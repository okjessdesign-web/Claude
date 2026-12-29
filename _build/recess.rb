# ===== The personal work page. One page, three categories (pics, illustrations, designs) picked at the top =====
# Loaded by build.rb. Its name is PLAY_NAME there. Photos live in images/pics/, each in two sizes: name.jpg for the card and name-s.jpg for the grid.
#
# One line per photo, in the order they are seen:  ['file.jpg', 'City', 'Country', 'year', 'a short note', 'who took it']
# nil or a missing note leaves that line of the card blank. Who took it is Jessica Baker unless it says otherwise. The comment is the camera's own file name.
PICS = [
  ['miami-beach-01.jpg', 'Miami Beach', 'USA', '2026', "GTA 6 ads made Miami feel like Vice City?"],   # DSCF1331
  ['miami-beach-02.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1339
  ['miami-beach-04.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1347
  ['miami-beach-05.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1356
  ['miami-beach-06.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1375
  ['miami-beach-07.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1388
  ['miami-beach-10.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1410
  ['miami-beach-12.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1420
  ['miami-beach-13.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1427
  ['miami-beach-14.jpg', 'Miami Beach', 'USA', '2026'],   # DSCF1428
  ['miami-beach-16.jpg', 'Miami Beach', 'USA', '2026', "Very"],   # DSCF1474
  ['miami-beach-19.jpg', 'Miami Beach', 'USA', '2026', "photogenic"],   # DSCF1485
  ['miami-beach-20.jpg', 'Miami Beach', 'USA', '2026', "pelican"],   # DSCF1487
  ['virgin-gorda-01.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026'],   # DSCF1241
  ['virgin-gorda-02.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026'],   # DSCF1242
  ['virgin-gorda-03.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026'],   # DSCF1245
  ['virgin-gorda-04.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026', "I've always wanted to eat a cactus like in the Nacho Libre movie"],   # DSCF1248
  ['virgin-gorda-06.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026'],   # DSCF1255
  ['virgin-gorda-07.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026', "Framed by Justin", 'Handed off'],   # DSCF1275
  ['virgin-gorda-08.jpg', 'Virgin Gorda', 'British Virgin Islands', '2026', "Framed by Justin", 'Handed off'],   # DSCF1279
  ['at-sea-01.jpg', 'At sea', nil, '2026'],   # DSCF1213
  ['dominican-republic-11.jpg', 'Puerto Plata', 'Dominican Republic', '2026', "Stussy model"],   # DSCF1139
  ['dominican-republic-01.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1149
  ['dominican-republic-02.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1155
  ['dominican-republic-03.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1156
  ['dominican-republic-04.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1160
  ['dominican-republic-06.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1162
  ['dominican-republic-07.jpg', 'Puerto Plata', 'Dominican Republic', '2026', "Maybe the most underwhelming jump shot ever lol\nFramed by Justin", 'Handed off'],   # DSCF1173
  ['dominican-republic-08.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1199
  ['dominican-republic-09.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1200
  ['dominican-republic-10.jpg', 'Puerto Plata', 'Dominican Republic', '2026'],   # DSCF1208
  ['coimbra-23.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1031
  ['coimbra-01.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1053
  ['coimbra-02.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1054
  ['coimbra-03.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1055
  ['coimbra-04.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1056
  ['coimbra-05.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1073
  ['coimbra-06.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1077
  ['coimbra-07.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1078
  ['coimbra-08.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1079
  ['coimbra-09.jpg', 'Coimbra', 'Portugal', '2026', "One billionth picture of a palm tree"],   # DSCF1080
  ['coimbra-10.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1084
  ['coimbra-11.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1085
  ['coimbra-12.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1087
  ['coimbra-13.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1094
  ['coimbra-14.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1097
  ['coimbra-15.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1100
  ['coimbra-17.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1103
  ['coimbra-18.jpg', 'Coimbra', 'Portugal', '2026'],   # DSCF1104
  ['guimaraes-08.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF0948
  ['guimaraes-09.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF0981
  ['guimaraes-01.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF0985
  ['guimaraes-02.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF1005
  ['guimaraes-10.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF1012
  ['guimaraes-07.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF1016
  ['guimaraes-03.jpg', 'Guimarães', 'Portugal', '2026'],   # DSCF1023
  ['guimaraes-04.jpg', 'Guimarães', 'Portugal', '2026', "These cats almost made us miss our train. We had to run uphill after this.."],   # DSCF1029
  ['braga-03.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0780
  ['braga-13.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0782
  ['braga-14.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0789
  ['braga-11.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0807
  ['braga-04.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0809
  ['braga-15.jpg', 'Braga', 'Portugal', '2026', "Are you mad at me?"],   # DSCF0813
  ['braga-12.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0836
  ['braga-16.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0849
  ['braga-17.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0852
  ['braga-18.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0854
  ['braga-19.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0860
  ['braga-01.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0862
  ['braga-20.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0867
  ['braga-21.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0882
  ['braga-22.jpg', 'Braga', 'Portugal', '2026'],   # DSCF0899
  ['lisbon-01.jpg', 'Lisbon', 'Portugal', '2026', "Framed by Justin", 'Handed off'],   # DSCF0670
  ['lisbon-03.jpg', 'Lisbon', 'Portugal', '2026'],   # DSCF0693
  ['lisbon-02.jpg', 'Lisbon', 'Portugal', '2026'],   # DSCF0717
  ['porto-17.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0304
  ['porto-01.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0338
  ['porto-18.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0343
  ['porto-19.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0345
  ['porto-02.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0379
  ['porto-03.jpg', 'Porto', 'Portugal', '2026', "Framed by Justin", 'Handed off'],   # DSCF0465
  ['porto-24.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0526
  ['porto-25.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0527
  ['porto-35.jpg', 'Porto', 'Portugal', '2026', "Sorry I didn't mean to make the tour group wait by walking in the complete other direction"],   # DSCF0540, trimmed on the left and bottom to lose an elbow
  ['porto-28.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0557
  ['porto-05.jpg', 'Porto', 'Portugal', '2026', "Layers into Porto. No people, just hanging laundry"],   # DSCF0583
  ['porto-06.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0586
  ['porto-31.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0623
  ['porto-32.jpg', 'Porto', 'Portugal', '2026', "Hehehe"],   # DSCF0624
  ['porto-36.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0737
  ['porto-07.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0744
  ['porto-08.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0754
  ['porto-10.jpg', 'Porto', 'Portugal', '2026'],   # DSCF0756
  ['porto-11.jpg', 'Porto', 'Portugal', '2026', "Free roaming chickens in Porto"],   # DSCF0914
  ['porto-13.jpg', 'Porto', 'Portugal', '2026', "Fun fact, every place I go in the world, I always make sure to grab a pic of the pigeons"],   # DSCF0927
  ['porto-14.jpg', 'Porto', 'Portugal', '2026', "Free roaming chickens in Porto"],   # DSCF0935
  ['toronto-01.jpg', 'Toronto', 'Canada', '2026', "CNE"],   # DSCF0097
  ['toronto-02.jpg', 'Toronto', 'Canada', '2026', "CNE"],   # DSCF0105
  ['aquarium-01.jpg', 'Toronto', 'Canada', '2026', "Ripley's Aquarium"],   # DSCF0167
  ['aquarium-02.jpg', 'Toronto', 'Canada', '2026', "Ripley's Aquarium"],   # DSCF0255
  ['aquarium-03.jpg', 'Toronto', 'Canada', '2026', "Ripley's Aquarium"],   # DSCF0258
]

# The description under the title, one per category. Three lines each; keep a line under about 36 letters so it fits on a phone
DESC = {
  'pics'          => ['A collection of', "photos I've taken on trips,", 'some memories too.'],
  'illustrations' => ['A mix of', 'media and', 'application.'],
  'designs'       => ['Posters, packaging,', 'and other small', 'personal projects.']
}

# The drawings, cut out and stuck to the wall. Pictures are in images/illustrations/, their scissor lines in _build/illustrations.json (made with _build/cut/).
# One line each, in the order they hang:  ['name', 'what it is', size, tilt in degrees, where along the top it is taped (0 left to 1 right)]
ART = [
  ['papaya', 'Papaya cut in half', 0.95, -9, [0.55]],
  ['pomegranate', 'Pomegranates in ink and watercolour', 1.05, 2.5, [0.12, 0.9]],
  ['banana', 'Banana', 0.9, -3, [0.45]],
  ['tiger', 'Pencil sketch of a tiger', 1.3, 2, [0.45]],
  ['cat', 'Black and white cat', 1.0, 2, [0.72]],
  ['crocodile', 'Pencil sketch of a crocodile eating berries', 1.3, -1.5, [0.52]],
  ['sackboy', 'Sackboy running', 1.15, 1.5, [0.42]],
  ['squid', 'Ink drawing of a squid', 1.3, -3, [0.2]],
  ['fish', 'Blue fish', 1.05, 3, [0.3]],
  ['felt-creature', 'Hand-sewn felt creature with big eyes', 1.2, 2, [0.53]],
  ['toucan', 'Toucan with a fish in its beak', 1.25, -2, [0.25, 0.82]],
  ['plums', 'Plums in ink and watercolour', 1.05, -2, [0.5]],
  ['lemur', 'Pencil sketch of a lemur holding up a fruit', 1.3, -1, [0.12, 0.86]],
  ['dragonfruit', 'Dragon fruit', 1.0, 3, [0.48]]
]

# The Designs tab, in order: [file in images/designs, title, description], both shown once it's opened
DESIGNS = [
  ['toppings.webp', 'Toppings', 'A premium jam brand made for charcuterie boards.'],
  ['indigenous-posters.webp', 'Indigenous Poster Series', 'Posters that reframe major Canadian cities through their Indigenous names.'],
  ['los-artropodos.webp', 'Los Artropodos', 'LP cover for a Latin music band, inspired by Mexican motifs.']
]

RECESS_CSS = <<CSS

  /* ===== Personal work ===== */
  main { --in: max(var(--pad), 1.95vw); --half: clamp(45px, 6.5vw, 125px); }   /* title, switch and pictures all start in line with the logo */
  /* title on the left, categories on the right, on one line */
  .hero.pt { flex-direction: row; justify-content: space-between; align-items: baseline; gap: 20px; padding: 122px var(--in) 0; }
  .hero.pt .wmbox { width: auto; flex: none; padding-right: .08em; }   /* room for the last letter, which the tight spacing would cut off */
  .rc-switch { display: flex; flex-wrap: wrap; gap: 4px 26px; }
  .rc-switch button { position: relative; padding: 0; border: 0; background: none; color: var(--ink); opacity: .45; cursor: pointer; transition: opacity .3s ease, color .3s ease;
    font-family: var(--mono); font-weight: 500; font-size: 14px; line-height: 1; text-transform: uppercase; }   /* same type as Menu */
  .rc-switch button::after { content: ""; position: absolute; inset: -14px -10px; }   /* a bigger area to click */
  .rc-switch button:hover { opacity: .75; }
  .rc-switch button[aria-selected="true"] { color: var(--fg); opacity: 1; }
  .rc-switch button:focus-visible, .lb .x:focus-visible { outline: none; text-decoration: underline; text-decoration-thickness: 1px; text-underline-offset: 5px; }   /* keyboard only: an underline instead of a box */
  .rc-t:focus, .rc-i:focus, .rc-d:focus { outline: none; }
  .tabbing .rc-t:focus, .tabbing .rc-i:focus, .tabbing .rc-d:focus { outline: 1px solid var(--ink); outline-offset: 6px; }   /* only for people moving with the Tab key */

  .rc-desc { margin: var(--half) var(--in) 0; transition: opacity .35s ease; font-family: var(--label); font-weight: 500; font-size: clamp(12px, 1vw, 15px); line-height: 1.35; letter-spacing: .01em; text-transform: uppercase; color: var(--fg); }   /* same type as the homepage intro */
  .rc-desc.out { opacity: 0; }
  .rc-desc p[hidden] { display: none; }
  .rc-desc span { display: block; }
  .rc-set { padding: 5vw var(--in) 0; margin: 0 0 9vw; transition: opacity .35s ease; }
  .rc-set[hidden] { display: none; }
  .rc-set.out { opacity: 0; }

  /* the grid: small photos in their own shapes, all the same height, centred in even columns with a lot of room around them */
  .rc-grid { --cell: 1.5; display: grid; grid-template-columns: repeat(6, minmax(0, 1fr)); gap: clamp(48px, 6.6vw, 130px) clamp(40px, 7.6vw, 150px); }
  .rc-t { display: flex; align-items: center; justify-content: center; width: 100%; aspect-ratio: var(--cell); padding: 0; border: 0; border-radius: 0; background: none; cursor: zoom-in; -webkit-tap-highlight-color: transparent; }
  .rc-t img { display: block; flex: none; width: calc(min(1, var(--r) / var(--cell)) * 100%); max-width: none; height: auto; aspect-ratio: var(--r); }   /* as big as fits its space, never cropped or squashed */

  /* photos develop once, the first time you reach them */
  .rc-dev .rc-t img { opacity: 0; filter: sepia(.7) brightness(1.5) contrast(.6); }
  .rc-dev .rc-t.in img { opacity: 1; filter: none; transition: opacity 1.1s ease, filter 2.2s ease .15s; }
  @media (prefers-reduced-motion: reduce) { .rc-dev .rc-t img { opacity: 1; filter: none; } .rc-dev .rc-t.in img, .rc-set { transition: none; } }

  /* the drawings: cut out with scissors, then taped up. Size follows area, so a long fish and a tall cat look equally big */
  .rc-wall { --u: clamp(120px, 15.8vw, 300px); display: flex; flex-wrap: wrap; align-items: center; justify-content: space-around; gap: clamp(48px, 5vw, 96px) 3vw; }
  .rc-i { position: relative; flex: none; width: calc(var(--u) * var(--k)); aspect-ratio: var(--r); padding: 0; border: 0; background: none; cursor: zoom-in; transform: rotate(var(--t)); filter: drop-shadow(0 1px 1px rgba(40, 34, 20, .28)) drop-shadow(0 5px 6px rgba(40, 34, 20, .16)); -webkit-tap-highlight-color: transparent; }
  .rc-i img, .rc-art img { display: block; width: 100%; height: 100%; clip-path: var(--c); }
  .rc-tape { position: absolute; left: var(--x); top: var(--y); width: 58px; height: 19px; margin: -9px 0 0 -29px; transform: rotate(var(--a)); background: linear-gradient(90deg, rgba(255, 255, 255, .22), transparent 12% 88%, rgba(255, 255, 255, .22)), rgba(226, 210, 164, .86);
    clip-path: polygon(0 0, 100% 0, 97% 14%, 100% 30%, 97.5% 46%, 100% 62%, 97% 80%, 100% 100%, 0 100%, 3% 84%, 0 68%, 2.5% 52%, 0 36%, 3% 18%); }

  /* designs: each work lies on a loose sheet of grid paper, all the same height, nothing cropped. On hover the sheet twitches; the work stays still */
  .rc-row { --edge: clamp(20px, 2.2vw, 44px); display: flex; align-items: flex-start; gap: clamp(32px, 4vw, 80px); }
  .rc-row > .rc-d { flex: var(--r) 1 calc(var(--edge) * 2); min-width: 0; }
  .rc-d { position: relative; display: block; box-sizing: border-box; width: 100%; padding: var(--edge); border: 0; background: none; cursor: zoom-in; -webkit-tap-highlight-color: transparent; }
  .rc-d img { position: relative; display: block; width: 100%; height: auto; aspect-ratio: var(--r); }
  .rc-paper { position: absolute; inset: 0; transform: rotate(var(--t)); pointer-events: none; box-shadow: 0 1px 2px rgba(40, 34, 20, .2), 0 8px 14px -8px rgba(40, 34, 20, .22);
    background: linear-gradient(rgba(84, 118, 150, .34) 1px, transparent 1px) 0 0 / 50px 50px, linear-gradient(90deg, rgba(84, 118, 150, .34) 1px, transparent 1px) 0 0 / 50px 50px,
      linear-gradient(rgba(84, 118, 150, .2) 1px, transparent 1px) 0 0 / 10px 10px, linear-gradient(90deg, rgba(84, 118, 150, .2) 1px, transparent 1px) 0 0 / 10px 10px, rgba(249, 249, 246, .86); }
  @media (hover: hover) and (prefers-reduced-motion: no-preference) { .rc-d:hover .rc-paper { animation: rc-twitch 1.5s step-end infinite; } }
  @keyframes rc-twitch {   /* a few quick jerks, then still, then again */
    0% { transform: rotate(calc(var(--t) + 1.1deg)) translate(2px, -1px); } 6% { transform: rotate(calc(var(--t) - .8deg)) translate(-2px, 1px); }
    12% { transform: rotate(calc(var(--t) + .5deg)) translate(1px, 2px); } 18% { transform: rotate(calc(var(--t) - .3deg)) translate(-1px, 0); } 24%, 100% { transform: rotate(var(--t)); }
  }
  @media (max-width: 900px) { .rc-row { flex-direction: column; gap: 52px; } .rc-row > .rc-d { flex: none; } }

  /* a drawing opened: just the drawing, big */
  .rc-art { position: relative; --w: min(calc(100vw - 180px), calc((100vh - 110px) * var(--r)), 1150px); width: var(--w); aspect-ratio: var(--r); cursor: zoom-out; filter: drop-shadow(0 2px 2px rgba(40, 34, 20, .25)) drop-shadow(0 14px 18px rgba(40, 34, 20, .18)); }
  .rc-art.plain { --w: min(calc(100vw - 180px), calc((100vh - 220px) * var(--r)), 1100px); filter: none; }   /* a design opened: the work, with its title and description under it */
  .rc-about { position: absolute; left: 0; top: 100%; width: 100%; max-width: 420px; margin: 16px 0 0; text-align: left; font-family: var(--label); font-weight: 500; font-size: clamp(13px, 1vw, 15px); line-height: 1.35; text-wrap: balance; color: var(--ink); }
  .rc-about b { display: block; font-weight: 500; color: var(--fg); }
  .lb .rc-art img { max-width: none; max-height: none; object-fit: fill; }

  /* opened: an archive card with the photo laid on it. The page behind goes soft and shows faintly through the card */
  .lb { touch-action: none; background: rgba(218, 218, 218, .92); -webkit-backdrop-filter: blur(7px); backdrop-filter: blur(7px); }
  .rc-card { --photo: min(calc(100vh - 176px), calc((100vw - 596px) / var(--r)), calc(1000px / var(--r)));   /* photo height */
    --line: 1px solid rgba(20, 18, 14, .78); position: relative; display: grid; grid-template-columns: 330px auto; gap: 22px; padding: 24px; color: #14120e; cursor: zoom-out;
    background: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='320' height='320'%3E%3Cfilter id='b' x='0' y='0' width='100%25' height='100%25'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='.8' numOctaves='2' seed='3' stitchTiles='stitch'/%3E%3CfeColorMatrix values='0 0 0 0 .35 0 0 0 0 .32 0 0 0 0 .26 0 0 0 .2 -.03'/%3E%3C/filter%3E%3Crect width='320' height='320' filter='url(%23b)'/%3E%3C/svg%3E"), rgba(243, 240, 232, .8);
    box-shadow: 0 0 0 1px rgba(70, 62, 45, .14), 0 22px 40px -26px rgba(50, 42, 25, .5); }
  .rc-info { display: flex; flex-direction: column; min-width: 0; }
  .rc-head { display: flex; justify-content: space-between; align-items: baseline; font-family: var(--display); }
  .rc-head b { padding: 2px 5px 2px 0; font-size: 28px; font-weight: 700; line-height: 1; letter-spacing: -0.05em; opacity: .72; filter: url(#rc-bleed); }   /* printed: the ink bleeds a little into the paper */
  .rc-head .rc-lab { font-size: 12.5px; }
  .rc-lab { font-family: var(--display); font-size: 9.5px; font-weight: 500; line-height: 1; letter-spacing: -0.01em; text-transform: uppercase; white-space: nowrap; }
  .rc-hand { font-family: "Reenie Beanie", cursive; font-size: 31px; line-height: .8; color: #2a1512; }
  .rc-table { display: grid; grid-template-columns: 1fr 1fr; margin-top: 16px; border: var(--line); border-bottom: 0; }
  .rc-table > div { display: flex; align-items: flex-end; gap: 12px; min-height: 40px; padding: 7px 6px 5px; border-bottom: var(--line); grid-column: 1 / -1; }
  .rc-table > .half { grid-column: auto; } .rc-table > .half + .half { border-left: var(--line); }
  .rc-table .rc-hand { position: relative; top: -3px; transform: rotate(var(--t, -1deg)); transform-origin: left bottom; }
  .rc-table > .note { min-height: 92px; align-items: flex-start; flex-wrap: wrap; align-content: flex-start; gap: 9px 12px; }
  .rc-table > .note .rc-hand { top: 0; width: 100%; line-height: .86; white-space: pre-line; }
  .rc-stamp { align-self: flex-end; width: 58px; height: 58px; margin: auto 4px 4px 0; transform: rotate(var(--s)); mix-blend-mode: multiply; opacity: .9; pointer-events: none; }
  .rc-stamp svg { display: block; width: 100%; height: 100%; overflow: visible; }
  .rc-box { position: relative; display: grid; place-items: center; padding: 22px; border: var(--line); }
  .rc-pol { transform: rotate(var(--t)); }
  .lb .rc-pol img { height: var(--photo); width: calc(var(--photo) * var(--r)); max-width: none; max-height: none; transform: none; background: #cbc7ba; }

  @media (max-width: 900px) and (orientation: portrait) {            /* tall screens: the card stacks, details on top */
    .rc-card { --photo: min(calc(100vh - 352px - var(--more, 0px)), calc((100vw - 84px) / var(--r)), calc(560px / var(--r))); grid-template-columns: minmax(0, 1fr); gap: 10px; width: calc(100vw - 32px); max-width: 660px; padding: 14px; }
    .rc-head b { font-size: 25px; }
    .rc-table { margin-top: 10px; }
    .rc-table > div { min-height: 31px; padding: 4px 5px 4px; }
    .rc-table > .note { min-height: 0; flex-wrap: nowrap; align-items: flex-end; }
    .rc-table > .note .rc-hand { top: -3px; }
    .rc-card:has(.long) { --more: 104px; }   /* a long note takes a few lines of its own, so the photo gives up a little height */
    .rc-table > .long { flex-wrap: wrap; align-items: flex-start; gap: 7px; padding: 6px 5px 7px; } .rc-table > .long .rc-hand { top: 0; }
    .rc-hand { font-size: 26px; }
    .rc-box { padding: 12px 10px; }
    .rc-stamp { position: absolute; z-index: 1; right: 22px; top: 48px; width: 42px; height: 42px; margin: 0; }
  }
  @media (max-height: 520px) and (orientation: landscape) {         /* phones held sideways: a shorter card */
    .rc-card { --photo: min(calc(100vh - 92px), calc((100vw - 468px) / var(--r))); grid-template-columns: 250px auto; gap: 12px; padding: 12px; }
    .rc-head b { font-size: 22px; } .rc-table { margin-top: 8px; } .rc-hand { font-size: 24px; }
    .rc-table > div { min-height: 30px; padding: 4px 5px; } .rc-table > .note { min-height: 56px; }
    .rc-stamp { width: 42px; height: 42px; }
    .rc-box { padding: 10px 14px; }
  }
  @media (max-width: 1024px) { .rc-grid { grid-template-columns: repeat(4, minmax(0, 1fr)); } }
  @media (max-width: 760px) {
    .rc-wall { --u: 31vw; gap: 48px 4vw; } .rc-tape { width: 44px; height: 15px; margin: -7px 0 0 -22px; }
    .rc-art { --w: min(calc(100vw - 32px), calc((100vh - 170px) * var(--r))); } .rc-art.plain { --w: min(calc(100vw - 32px), calc((100vh - 300px) * var(--r))); }
    .hero.pt { flex-direction: column; align-items: flex-start; gap: 10px; padding-top: 104px; }
    .rc-switch { gap: 12px 20px; }
    .rc-switch button { font-size: 12px; }
    .rc-set { padding-top: 34px; margin-bottom: 72px; }
    .rc-grid { grid-template-columns: repeat(3, minmax(0, 1fr)); gap: 44px 38px; --cell: 1; }
  }
CSS

RECESS_JS = <<'JS'
<script>
(function () {
  var root = document.documentElement, tabs = [].slice.call(document.querySelectorAll('.rc-switch button'));
  var sets = {}; tabs.forEach(function (t) { sets[t.dataset.cat] = document.getElementById('rc-' + t.dataset.cat); });
  var now = 'pics', busy, desc = document.querySelector('.rc-desc');

  // photos develop when they first come into view
  var cards = [].slice.call(document.querySelectorAll('.rc-t'));
  if ('IntersectionObserver' in window) {
    root.classList.add('rc-dev');
    var io = new IntersectionObserver(function (es) { es.forEach(function (e) { if (e.isIntersecting) { e.target.classList.add('in'); io.unobserve(e.target); } }); }, { rootMargin: '0px 0px -8% 0px' });
    cards.forEach(function (c) { io.observe(c); });
  }

  // the switch: this set clears off, the next one lands. The address remembers it (#designs)
  function pick(cat, quick) {
    if (!sets[cat] || cat === now) return;
    var from = sets[now], to = sets[cat]; now = cat;
    tabs.forEach(function (t) { var on = t.dataset.cat === cat; t.setAttribute('aria-selected', on); t.tabIndex = on ? 0 : -1; });
    from.classList.add('out'); desc.classList.add('out');
    clearTimeout(busy);
    busy = setTimeout(function () {
      for (var k in sets) { sets[k].hidden = sets[k] !== to; sets[k].classList.toggle('out', true); }
      [].forEach.call(desc.children, function (p) { p.hidden = p.dataset.cat !== cat; });
      void to.offsetWidth; to.classList.remove('out'); desc.classList.remove('out');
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

  document.addEventListener('keydown', function (e) { if (e.key === 'Tab') root.classList.add('tabbing'); });
  document.addEventListener('pointerdown', function () { root.classList.remove('tabbing'); });

  // click a photo, a drawing or a design to see it big. The arrows stay within the set you opened
  var lb = document.getElementById('lb'), big = lb.querySelector('.rc-card'), at = 0, list = cards, art = [].slice.call(document.querySelectorAll('.rc-i')), designs = [].slice.call(document.querySelectorAll('.rc-d'));
  function show(i) { at = (i + list.length) % list.length; big.className = list === art ? 'rc-art' : list === designs ? 'rc-art plain' : 'rc-card'; big.innerHTML = list[at].querySelector('template').innerHTML; big.setAttribute('style', list[at].getAttribute('style')); }
  function open(i, from) { list = from; lb.setAttribute('aria-label', from === art ? 'Illustration' : from === designs ? 'Design' : 'Photo'); show(i); lb.classList.add('open'); lb.setAttribute('aria-hidden', 'false'); lb.querySelector('.x').focus({ preventScroll: true }); }
  function close() { lb.classList.remove('open'); lb.setAttribute('aria-hidden', 'true'); list[at].focus({ preventScroll: true }); }
  [cards, art, designs].forEach(function (set) { set.forEach(function (c, i) { c.addEventListener('click', function () { open(i, set); }); }); });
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

# How crooked each card's photo (t) and stamp (s) are, used in turn
TILTS = [['-.6deg', '9deg'], ['.5deg', '-14deg'], ['-.3deg', '12deg'], ['.7deg', '-6deg'], ['-.8deg', '15deg']]
shapes = Hash.new do |h, path|
  pw, ph = `sips -g pixelWidth -g pixelHeight "#{path}"`.scan(/pixel(?:Width|Height): (\d+)/).flatten.map(&:to_f)
  h[path] = pw / ph
end
tiles = PICS.each_with_index.map do |(file, city, country, year, note, by), i|
  src = "images/pics/#{file}"
  small = src.sub('.jpg', '-s.jpg')
  path = File.join(SITE, src)
  r, n = shapes[path], i + 1
  num = format('%02d', n)
  place = [city, country].compact.join(', ')
  alt = esc(["Photo #{num}", place].reject(&:empty?).join(', '))
  url = "#{src}?v=#{File.mtime(path).to_i.to_s(36)}"
  tilt, turn = TILTS[i % TILTS.size]
  tilt = "#{(tilt.to_f * 0.55).round(2)}deg" if r > 1.2   # wide photos tilt less, so they stay inside their box
  line = ->(label, text, cls = nil) { %(<div#{%( class="#{cls}") if cls}><span class="rc-lab">#{label}</span><span class="rc-hand">#{esc(text.to_s)}</span></div>) }
  card = %(<div class="rc-info"><div class="rc-head"><b>#{PLAY_NAME}</b><span class="rc-lab">Pics</span></div>) +
         %(<div class="rc-table">#{line.('Taken by', by || 'Jessica Baker')}#{line.('City', city)}#{line.('Country', country)}#{line.('Year', year, 'half')}#{line.('Photo N°', num, 'half')}#{line.('Notes', note, note.to_s.size > 32 ? 'note long' : 'note')}</div>) +
         %(<span class="rc-stamp" aria-hidden="true"><svg viewBox="0 0 90 90"><use href="#rc-mark"/></svg></span></div>) +
         %(<div class="rc-box"><div class="rc-pol"><img src="#{url}" alt="#{alt}"></div></div>)
  %(        <button class="rc-t" type="button" style="--r:#{r.round(4)};--t:#{tilt};--s:#{turn}" aria-haspopup="dialog"><img src="#{small}?v=#{File.mtime(path).to_i.to_s(36)}" alt="#{alt}" loading="lazy"><template>#{card}</template></button>)
end.join("\n")

require 'json'
cuts = JSON.parse(File.read(File.join(__dir__, 'illustrations.json')))
wall = ART.each_with_index.map do |(name, what, size, tilt, spots), i|
  c = cuts.fetch(name); src = "images/illustrations/#{name}"; ver = File.mtime(File.join(SITE, "#{src}.jpg")).to_i.to_s(36)
  r = c['w'] / c['h'].to_f
  # the drawing's own top edge at x, so the tape sits on paper and not on air
  top = ->(x) { c['d'].each_cons(2).to_a.push([c['d'].last, c['d'].first]).map { |a, b| lo, hi = [a, b].sort_by(&:first); next unless x.between?(lo[0], hi[0]) && hi[0] > lo[0]; lo[1] + (hi[1] - lo[1]) * (x - lo[0]) / (hi[0] - lo[0]) }.compact.min }
  fix = spots.each_with_index.map { |x, j| x *= 100; y = top[x]; a = spots.size > 1 ? [-34, 32][j] : [-4, 5, -7][i % 3]
    %(<span class="rc-tape" style="--x:#{x.round(1)}%;--y:#{y.round(1)}%;--a:#{a}deg" aria-hidden="true"></span>) }.join
  poly = c['d'].map { |x, y| "#{x}% #{y}%" }.join(',')
  %(        <button class="rc-i" type="button" style="--r:#{r.round(4)};--k:#{(Math.sqrt(r) * size).round(3)};--t:#{tilt}deg;--c:polygon(#{poly})" aria-haspopup="dialog"><img src="#{src}-s.jpg?v=#{ver}" alt="#{esc(what)}" loading="lazy">#{fix}<template><img src="#{src}.jpg?v=#{ver}" alt="#{esc(what)}"></template></button>)
end.join("\n")

row = DESIGNS.each_with_index.map do |(file, title, line), i|
  src = "images/designs/#{file}"; path = File.join(SITE, src); r = shapes[path].round(4)
  img = %(<img src="#{src}?v=#{File.mtime(path).to_i.to_s(36)}" alt="#{esc(title)}")
  %(        <button class="rc-d" type="button" style="--r:#{r};--t:#{%w[-1.3deg .8deg -.7deg][i % 3]}" aria-haspopup="dialog"><span class="rc-paper" aria-hidden="true"></span>#{img} loading="lazy"><template>#{img}><p class="rc-about"><b>#{esc(title)}</b>#{esc(line)}</p></template></button>)
end.join("\n")

recess = <<~HTML
  #{page_head("#{PLAY_NAME} | Okjess").rstrip}
  #{EXTRA_CSS.rstrip}
  #{LIGHTBOX_CSS.rstrip}
  #{RECESS_CSS.rstrip}
  </style>
  </head>
  <body>

  #{header}

  <main id="top">
    <section class="hero pt">
      #{wordmark(PLAY_NAME, 'Agency + Client Work')}
      <div class="rc-switch" role="tablist" aria-label="Category">
        <button type="button" role="tab" data-cat="pics" aria-controls="rc-pics" aria-selected="true">Pics</button>
        <button type="button" role="tab" data-cat="illustrations" aria-controls="rc-illustrations" aria-selected="false" tabindex="-1">Illustrations</button>
        <button type="button" role="tab" data-cat="designs" aria-controls="rc-designs" aria-selected="false" tabindex="-1">Designs</button>
      </div>
    </section>

    <div class="rc-desc">#{DESC.map { |cat, lines| %(<p data-cat="#{cat}"#{" hidden" unless cat == "pics"}>#{lines.map { |l| "<span>#{esc(l)} </span>" }.join}</p>) }.join}</div>

    <!-- Photos are listed in PICS in the build folder -->
    <section class="rc-set" id="rc-pics" role="tabpanel" aria-label="Pics">
      <div class="rc-grid">
  #{tiles}
      </div>
    </section>
    <section class="rc-set out" id="rc-illustrations" role="tabpanel" aria-label="Illustrations" hidden>
      <div class="rc-wall">
  #{wall}
      </div>
    </section>
    <section class="rc-set out" id="rc-designs" role="tabpanel" aria-label="Designs" hidden>
      <div class="rc-row">
  #{row}
      </div>
    </section>
  </main>

  <!-- the stamp on the cards: the logo, in slightly uneven ink -->
  <svg width="0" height="0" style="position:absolute" aria-hidden="true"><defs>
    <filter id="rc-inkf" x="-10%" y="-10%" width="120%" height="120%"><feTurbulence type="fractalNoise" baseFrequency=".3" numOctaves="3" seed="9"/><feColorMatrix values="0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -1.5 1.6"/><feComposite in="SourceGraphic" operator="in"/></filter>
    <filter id="rc-bleed" x="-8%" y="-25%" width="116%" height="150%" color-interpolation-filters="sRGB">
      <feTurbulence type="fractalNoise" baseFrequency=".35" numOctaves="2" seed="5" result="n"/>
      <feDisplacementMap in="SourceGraphic" in2="n" scale=".35" xChannelSelector="R" yChannelSelector="G" result="d"/>
      <feGaussianBlur in="d" stdDeviation=".32" result="b"/>
      <feComponentTransfer in="b" result="core"><feFuncA type="linear" slope="2.4" intercept="-.6"/></feComponentTransfer>
      <feGaussianBlur in="d" stdDeviation=".9" result="h"/>
      <feComponentTransfer in="h" result="halo"><feFuncA type="linear" slope=".22"/></feComponentTransfer>
      <feTurbulence type="fractalNoise" baseFrequency=".22" numOctaves="2" seed="11"/><feColorMatrix values="0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 -.45 1.15" result="u"/>
      <feComposite in="core" in2="u" operator="in" result="ink"/>
      <feMerge><feMergeNode in="halo"/><feMergeNode in="ink"/></feMerge>
    </filter>
    <g id="rc-mark" filter="url(#rc-inkf)" stroke="#b32217" stroke-width="9" stroke-linecap="round" fill="none"><path d="M45 4V76M9 40H81M30 25L60 55M60 25L30 55M30 55L8 82"/></g>
  </defs></svg>
  <div class="lb" id="lb" role="dialog" aria-modal="true" aria-label="Photo" aria-hidden="true">
    <div class="rc-card"></div>
    <button class="x" type="button">Close</button>
    <button class="pv" type="button" aria-label="Previous photo">#{ARROW_SVG}</button>
    <button class="nx" type="button" aria-label="Next photo">#{ARROW_SVG}</button>
  </div>
  #{RECESS_JS}
  #{tail}
HTML
recess = title_in_margins(recess).sub('&display=swap"', '&family=Reenie+Beanie&display=swap"').sub('.ag-tile, .rc-p', '.ag-tile, .rc-t, .rc-i, .rc-d')   # the cursor doesn't snap to the photos
File.write(File.join(SITE, "#{PLAY_SLUG}.html"), arrows(recess))
puts "#{PLAY_SLUG}.html  #{recess.bytesize / 1024} KB"
