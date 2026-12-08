# Southfield site

```
index.html  home page (styled by home.css and schedule.css; tabs in home.js, worship schedule in schedule.js); stays at the root so a server serves it for the bare domain. Its paths have no ../ and its nav links into pages/
404.html  page not found (styled by resource.css and not-found.css; question from catechism.js); shown by nginx for any missing address, so its paths all start with /
pages/  every HTML page; they link to each other directly and reach css/, js/, assets/ through ../
  our-congregation.html   our-leadership.html   our-denomination.html   contact.html (Contact in the nav; worship times, location, phone, email)
  scriptural-doctrine.html   scriptural-worship.html   scriptural-living.html   how-can-i-be-saved.html
  covenant-membership.html   covenant-baptism.html   ordination-vows.html   sabbath-guide.html   (Resources menu; add future resource pages here)
  worship-with-us.html   (Worship With Us in the nav; monthly schedule, the Lord’s Supper and communion interviews; styled by resource.css and schedule.css)
  infant-baptism.html   church-membership.html   choosing-a-church.html   (not in the nav; linked from Our Congregation, styled by resource.css)
  history-thompson.html   history-edgar.html   (not in the nav; linked from Our History > Written Histories, styled by history-doc.css)
css/  site.css (tokens and colors, reset, footer)  nav.css (shared navbar)  doctrine.css  worship.css  living.css  saved.css  contact.css  home.css  schedule.css (worship schedule; Home and Worship With Us)  congregation.css  leadership.css  denomination.css  resource.css (all Resources pages)  history.css  history-doc.css (written histories)  not-found.css (404 page)
js/   site.js (navbar, footer year)     nav-theme.js   home.js   schedule.js (worship schedule; Home and Worship With Us)   worship.js  saved.js  history-doc.js  catechism.js (404 page: a random Shorter Catechism question)
assets/images/  assets/docs/ (PDFs, linked directly)
```

**Naming rules**
- `site-*` classes and `--site-*` variables are shared (navbar, footer, gutter, nav height).
- `doctrine-*` / `worship-*` classes belong to one page only. Page stylesheets use the shared tokens in `css/site.css` directly; only genuinely page-specific values get a prefixed variable (e.g. `--sav-*` on the saved page).
- Each page sets `<body class="page-doctrine">` or `page-worship`; page "skins" for the shared navbar and footer are scoped under that class.
- State classes: `is-open`, `is-engaged`, `is-mobile-open`, `is-missing`.
- New pages go in `pages/` and must prefix shared files with `../` (`../css/site.css`, `../js/site.js`, `../assets/images/...`). Paths inside `css/` files are relative to the CSS file, so they don't change.

**Colors**
- The site's look is Modern in the Evergreen palette, set by the tokens in `:root` in `css/site.css`. The color picker, the other palettes (Oxblood, Midnight, Navy) and the Classic and Classic Type styles are kept on the `themes` branch.

**Publishing**
- Edits here are not live until published: run `./publish.sh`. It copies only `index.html`, `404.html`, `css/`, `js/`, `pages/` and `assets/` to `/var/www/srpc`, which nginx serves (`/etc/nginx/sites-available/srpc`, on 127.0.0.1:8090). A new top-level folder the site needs must be added to the list in `publish.sh`.
- `404.html` is the page nginx shows for any missing address (`error_page` in the nginx config). Because it can appear at any depth, every path in it starts with `/` (`/css/site.css`, `/pages/contact.html`) instead of `../`; keep it that way when copying nav or footer changes into it.
- Everything else in the repo (`.git`, this README, `publish.sh`, Jonathon's mockup) is never served.
