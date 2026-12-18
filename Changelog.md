## 1.6.5
- **Security:** symlinks inside the vault are only followed if their target stays inside the vault (`NOTES_PATH`). Before, a symlinked file or folder could expose files outside the vault, and a symlink to a hidden folder (`HIDE_FOLDERS` or dot folder) bypassed the hiding. Symlinks resolving into a hidden folder are now treated as hidden as well, symlinks pointing to a parent folder (loops) are skipped. If you have symlinked folders from outside into your vault, they are no longer shown, move them into the vault instead
- **Security:** fixed stored XSS via vault folder and file names: folder names in the navigation, paths in the search results and the graph data are now HTML escaped
- **Security:** the search term is now HTML escaped in the search results as well, matches keep their original case
- thanks to Liam Giannini ([@Liam-G](https://github.com/Liam-G)) and [@bakayaroww](https://github.com/bakayaroww) for responsibly reporting these issues
- **Docker:** rebuilt the Perlite Docker image on the current PHP base image (`php:fpm-alpine`, now PHP 8.6.1), which includes the PHP security release of 17 December 2026. The `nginx:stable` image is now nginx 1.30.9 (security fixes from November and December 2026). Please pull both images (`docker compose pull && docker compose up -d`). If you run Perlite without Docker, update PHP to 8.6.1 / 8.5.14 / 8.4.29 / 8.3.38 and nginx to 1.30.9 or newer
- updated jQuery to 4.1.0, mermaid to 13.0.0, vis-network to 10.1.7, KaTeX to 0.19.1 and highlight.js to 11.13.0. Mermaid 13 no longer renders math, Font Awesome icons, full HTML labels or the hand-drawn look in diagrams (shown as plain text instead) and is stricter with invalid diagram syntax. Diagrams keep the previous dark look (`classic-dark` theme)
- fixed vis-network being loaded twice
- JS libraries are now fetched with npm (`perlite/.scripts/assets.sh`) instead of composer, source maps are no longer shipped
- removed composer: Parsedown 1.7.4 is now bundled in `perlite/.src/Parsedown.php` (namespace `Perlite`), the `vendor/` folder is gone. If you update an existing installation by copying the files, you can delete `perlite/vendor/`, `composer.json` and `composer.lock`
- search: single search hits are now clickable, the note is opened, all matches are highlighted and it scrolls to the clicked hit. Hits inside a Mermaid block jump to the rendered diagram. Clicking the file name also highlights all matches

## 1.6.4
- **Security / Docker:** rebuilt the Perlite Docker image on the patched PHP base image (`php:fpm-alpine`, PHP 8.5.12) to fix two critical PHP remote code execution vulnerabilities, [CVE-2026-109618](https://github.com/php/php-src/security/advisories/GHSA-w8hw-w9fx-j79w) (RCE via OOM corruption) and [CVE-2026-109619](https://github.com/php/php-src/security/advisories/GHSA-6wmf-4rv5-p3rp) (RCE via stale global state), CVSS 4.0: 9.2, see the [PHP announcement](https://www.php.net/archive/2026.php#2026-10-21-5). Please pull the new image (`docker compose pull && docker compose up -d`). If you run Perlite without Docker, update PHP to 8.5.12 / 8.4.27 / 8.3.36 / 8.2.35
- fence code block / list fix
- fixed wrong image tag in compose test file
- new: a `custom.css` in the vault root is loaded after all system styles and themes to override them
- fixed internal Markdown links with spaces. Perlite now removes surrounding <…> from the link target before resolving it.
- fixed nested task lists (`- [ ]` / `- [x]`), indented tasks were rendered flat on one level. Task items are now rendered like the Obsidian reading view (nested lists, checked state), mixed lists of tasks and normal items and numbered task lists work as well
- fixed task items in loose lists (e.g. tasks after a blank line following a normal list), the text was rendered on a new line below the checkbox
- copying a heading link (click on `#` next to a heading) now shows the same "URL copied to clipboard!" tooltip as the "Copy URL" button instead of the green check mark
- profile section: without any `.env` file (e.g. Docker without `.env`) the default `logo.svg` is shown, with a `.env` and an empty `SITE_LOGO` the profile section is hidden
- `SITE_LOGO` now supports `svg`, `png`, `jpg` and `jpeg`, the logo can also be loaded from the vault (e.g. `SITE_LOGO=Notes/logo.png` with Docker), see [.env Settings](perlite/Demo/Documentation/03-Env-Settings.md#custom-logo-from-the-vault)

## 1.6.3
- Set Mermaid default htmlLabels to false
- Fixed browser printing (printed only a blank page), only the current note is printed now, code highlighting is kept
- new user setting `Print colors` (Perlite settings, stored in the browser): print the light variant of the active theme (default), as on screen or black & white
- **Docker:** the vault path is now only set via `NOTES_PATH` in the `.env` (host path, e.g. `./perlite/Demo` or `/srv/obsidian/MyVault`), the compose files mount it themselves, no need to change the volumes anymore. Existing `.env` files with `NOTES_PATH=Demo` have to be changed to `NOTES_PATH=./perlite/Demo` (or your vault path)
- without Docker, `NOTES_PATH` can also be given relative to the `.env` file (e.g. `./perlite/Demo`), so the same `.env` works for both setups
- new setting `VAULT_NAME` for the vault name shown in the UI (default: folder name of the vault)


## 1.6.2
- Support default (Gitlab / Github) Markdown Images
- Fixed broken links in tables, merged PR [#184](https://github.com/secure-77/Perlite/pull/184) thanks to @Nick-LCY
- Fixed Intended Fence Code Block rendering
- implemented support for Footnotes [#9](https://github.com/secure-77/Perlite/issues/9)
- Fixed internal default Markdown Links
- Extended YAML Frontmatter support
- Fixed callouts with no content [#182](https://github.com/secure-77/Perlite/issues/182)
- updated katex to 0.18.9
- updated highlight.js to 11.12.0
- updated mermaid to 11.15.0
- updated vis-network to 10.1.2
- all settings are now configured in a single `.env` file (see `.env.example`), used by docker compose and read directly by helper.php without docker, `settings.php` has been removed
- new setting `TREE_VISIBLE_EXTENSIONS` to show other files (e.g. `pdf,docx`) next to the notes in the navigation, clicking them downloads the file [#181](https://github.com/secure-77/Perlite/issues/181)
- read-only support for Obsidian Canvas (`.canvas`) files: text, note (embedded), image, link and group cards, edges with labels and colors, pan & zoom (drag / wheel, ctrl + wheel or pinch to zoom), the right side-dock is collapsed while a canvas is open
- canvas embeds: video and audio files are played inline, YouTube / Vimeo links are embedded, new setting `CANVAS_IFRAME_EMBEDS` (`off`, `click`, `auto`, default `click`) to embed websites of link cards as sandboxed iframe

## 1.6.1
- Support Zettelkasten Filenames, use with caution! - PR [#159](https://github.com/secure-77/Perlite/pull/159) thanks to @smtucker
- replaced deprecated utf8_decode() - PR [#164](https://github.com/secure-77/Perlite/pull/164) thanks to @dewillepl 
- fixed theme issue [#167](https://github.com/secure-77/Perlite/issues/167)
- implemented issue (additional highlight.js support) [#173](https://github.com/secure-77/Perlite/issues/173)
- sustainable mb_strlen / strlen / utf8_decode fix
- added headline copy link button [#156](https://github.com/secure-77/Perlite/issues/156)
- show random button only when graph-data is availible [#168](https://github.com/secure-77/Perlite/issues/168)
- fixed some pop hover issues (use with 100%) and show content
- implemented hidden text feature [#160](https://github.com/secure-77/Perlite/issues/160)
- eleminated regex-based post-processing by implementing it into PerliteParsedown, this fixed issue [#177](https://github.com/secure-77/Perlite/issues/177)
- implemented support for internal Markdown Links [#170](https://github.com/secure-77/Perlite/issues/170)
- implemented support for parameter based obsidian image attribute syntax to fix issue [#142](https://github.com/secure-77/Perlite/issues/142)
- implemented support for "nice" internal links, this way always the filename only will be displayed without the path
- fixed issue [#172](https://github.com/secure-77/Perlite/issues/172)
- updated katex to 0.16.27
- updated vis-network to 9.1.13
- update mermaid to 11.12.2 and re-integrate the dependency directly
- update to the latest app.css + style adjustments, fixed tags display issue
- removed depedency for php yaml extension


## 1.6
- get rid of mb_strlen, fixed issue [#151](https://github.com/secure-77/Perlite/issues/151) thanks to @Sephral
- hide X / Twitter when not set, issue [#152](https://github.com/secure-77/Perlite/issues/152), thanks to @EKNr1
- implemented settings.php, issue [#119](https://github.com/secure-77/Perlite/issues/119), thanks to @EKNr1
- implemented pretty urls, issue [#140](https://github.com/secure-77/Perlite/issues/140)
- removed not used Dockerfile
- fixed issue [#148](https://github.com/secure-77/Perlite/issues/148)
- fixed issue [#149](https://github.com/secure-77/Perlite/issues/149)
- implemented highlight support [#150](https://github.com/secure-77/Perlite/issues/150)
- implemented TOC mobile support [#141](https://github.com/secure-77/Perlite/issues/141)
- implemented Tags in side view [#122](https://github.com/secure-77/Perlite/issues/122)
- added possibility to allow access to MD files in hidden folders via HIDDEN_FILE_ACCESS variable, thanks to @EKNr1 for the idea.
- updated katex to 0.16.22
- updated highlight.js to 11.11.1
- updated mermaid to 11.6.0

\
**Important Update Note**\
As Perlite is now using pretty URLs you need to change your Nginx / Webserver config to make perlite work again after this release! This affects also the docker version, you need to get the latest [perlite.conf](https://github.com/secure-77/Perlite/blob/main/web/config/perlite.conf)
Please take a look at the [updated wiki](https://github.com/secure-77/Perlite/wiki/01---Setup-(no-Docker)#adjust-the-nginx-config) for more details.


## 1.5.9
- added YouTube link support [#133](https://github.com/secure-77/Perlite/issues/133) thanks to @rsubr
- added image postion support thanks to @ar0x4
- fixed direct page links [#90](https://github.com/secure-77/Perlite/issues/90)
- added support for webp images [#126](https://github.com/secure-77/Perlite/issues/126)
- fixed kartex problem PR [#131](https://github.com/secure-77/Perlite/pull/131) thanks to @Yaro2709
- fixed obsidian edit link thanks to klgzzz
- changed site title to use the env. variable site_title
- fixed issue [#128](https://github.com/secure-77/Perlite/issues/128) thanks to @rgaricano
- added m4a support thanks to @rgaricano
- added img link support to external urls issue [#89](https://github.com/secure-77/Perlite/issues/89)
- added tasks support, issue [#118](https://github.com/secure-77/Perlite/issues/118)
- updated mermaid to 11.2.1
- updated katex to 0.16.11
- updated highlight.js to 11.10.0
- changed base image for perlite_web to nginx:stable, issue [#100](https://github.com/secure-77/Perlite/issues/100)


## 1.5.8
- merged PR #111 thanks to @selfiens
- merged PR #112 thanks to @selfiens
- merged PR #106 thanks to @Shardbyte
- updated obsidian app.css
- fixed yaml frontmatter [#107](https://github.com/secure-77/Perlite/issues/107)
- added support for alternate image text [#92](https://github.com/secure-77/Perlite/issues/92)
- added support for collapsed callouts [#113](https://github.com/secure-77/Perlite/issues/113)
- added support for embedded pdf and videos [#105](https://github.com/secure-77/Perlite/issues/105)
- added random node function [#109](https://github.com/secure-77/Perlite/issues/109)
- added support for absolut pathes [#90](https://github.com/secure-77/Perlite/issues/90)
- updated Demo Documetns and Themes
- updated build.sh to force composer updates
- updated highlight.js to 11.9.0
- updated katex to 0.16.9
- updated vis-network to 9.1.9
- added new custom logo and social media section
- fixed issue Folder arrow marker randomly disappears [#94](https://github.com/secure-77/Perlite/issues/94)
- changed to show TOC and local Graph at the same time


## 1.5.7
- added social media meta tags and variables
- added github action for docker build process and arm support, issue #65
- improved loading performance, the graph linking will only be done at the first page load, issue #97
- provided a python script to perform as alternative for the link generation, issue #97
- included mermaid 10.3.0 via cdn as composer had issues to load it
- updated highlight.js to 11.8.0
- updated katex to 0.16.8
- updated jquery to 3.7.1
- fixed issue #74 (custom heading links)
- fixed heading references in links to other notes
- implemented copy code button issue #68
- added a little padding for the headers
- merged PR #102 (thx to @selfiens)
- seperated php composer into two files (npm-assets and php-assets)
- fixed issue #91


## 1.5.6
- fixed heading references (issue #74)
- added safemode environment variable (PR #88) thanks to @NotGovernor
- added default side panel size related of screen size (issue #85)


## 1.5.5
- updated some html structure to fit the latest app.css and theme styles
- updated app.css
- removed Bootstrap dependency
- fixed ampersand problem in global graph (issue #47)
- added default font size environment variable (issue #80)
- added escape key function for modal close button (PR #82) thank to @stellarix
- added homepage environment variable (PR #84) thanks to @NotGovernor
- added composer
- added build script
- updated highlight.js to 11.7.0
- updated jquery to 3.7.0
- updated mermaid to 8.12.1
- updated vis-network to 9.1.6


## 1.5.4
- fixed img max width
- fixed image modal (issue #58)
- fixed double links to nodes (issue #45) thanks to @catrone3
- added svg format, thanks to @lennartbrandin
- added variable for allowed file link types, thanks to @dbohn
- changed the gprah render solver from barnesHut to forceAtlas2Based to improve perfomance (issue #66)
- added graph loading text
- added option and default behavior to disable Pop Hovers
- added default behavior to show table of content instead of local graph


## 1.5.3
- support file links with exclamation mark and aliases (issue #55)
- support image resizing (issue #54)
- fixed $refName missing php variable (PR #56)


## 1.5.2
- fixed $closing variable error
- set focus to search field
- fixed #Header reference in internal links (Issue #32)
- fixed error with links to non existing files (Graph)
- fixed ampersand problem in internal links and graph (Issue #47)
- added mousehover for internal links, feature request #43 
- added popup feature for internal links on mobile (setting), feature request #43 
- fixed padding-right issue on mobile view
- moved some instructions to the wiki
- added light mode (in the settings)
- updated katex to 0.16.4
- fixed problem with two _ (underscorces) per line in katex context


## 1.5.1
- fixed tags containing a hyphen or slash (Issue #39)
- fixed docker-compose-dev.yml config
- fixed callouts and contiuned quotes (Issue #40 and #27)
- fixed logo position
- Demo Vault is default if no NOTES_PATH is defined
- fixed line breaks if LINE_BREAKS isn´t defined


## 1.5
- Complete redesign based on obsidian css
- support for Obsidian themes
- added tag search
- added metadata support
- added different settings for the graph styling
- added different settings for the viewer, like text size
- settings stored in local browser storage
- updated JQuery to version 3.6.1
- updated HighlightJS to version 11.6.0
- updated Docker image to use latest php:fpm-alpine version (8.1.11)
- updatet Nginx config to allow Themes
- added docker compose variable for markdown linebreaks


## 1.4.5 RC
- added "edit button", enable it via cookie, thx to @Tooa


## 1.4.4
- some code cleanup
- replaced mermaid.min.js with the correct one (29.1.)
- implemented start page (README.md) for non mobile view
- hide graph display, when node has no graph
- some visual graph updates
- changed order: folders are now always on top
- fixed sort order to be case insensitive
- adjusted the docker image and container naming
- updated the nginx version to 1.22 and php to 7.4.30 for docker
- adjusted blockquote style and added callouts support (thanks to @Tooa)
- fixed sidebar menu height
- fixed problem with direct links and `&` chars
- fixed a graph linking error when some files are missing from the metadata.json


## 1.4.3
- added mermaid 8.7.0 (mermaid.min.js)
- changed order for folders and files with underscores (they are now on top)
- added sec77/perlite:latest to the docker hub
- changed the docker compose files, the hub images is used now
- updated vis-js to version 9.1.2
- fixed problems with multiple links in one line


## 1.4.2
- enabled simple line break in parsedown
- fixed sidebar height
- fixed max img width & height
- removed # from title
- added Perlite Discord Server
- added support for custom internal Obsidian link names
- improved style of tables
- url update in browser


## 1.4.1
- some code cleanup
- added separate perlite.svg for the about header
- changed nginx docker config
- fixed multibyte utf basename to support chinese characters in file name and path
- fixed menu collapse problem when folder name contains dots or begins with a number
- fixed image size in mobile view
- fixed image line break issue
- fixed full graph view when current node has no links and no-link filter is enabled
- changed color of current node in the graph view
- LaTeX support 
    - added katex.min.js
    - added katex.min.css
    - added fonts
    - added auto-render.min.js
- fixed navigator when file or folder names are to long


## 1.4
- updated highlight.js to 11.4.0
- updated Bootstrap JS files to 5.1.3
- changed default (dark) theme from darkly to Bootswatch theme "slate"
- fixed direct links when Perlite is in a subfolder of the root direcotry
- removed the flatly theme, a11y-light theme and disabled the "light mode"
- many layout redesigns like
    - changed the header size
    - moved the searchbar to the navbar
    - added Nerd Fonts as default Font
    - added a right navbar for the graph
    - highlight current navbar entry
    - set focus on current navbar entry if called by a link
    - other small layout changes
- added separated scrollbars for navbar and content
- added rel="noopener noreferrer" attributes for external links
- added icon for external links
- added a visual graph via vis.js
    - metadata.json parsing (only adds nodes if they really exists in the folder structure)
    - show graph and direct links for every note in the right navbar
    - added modal for full graph view
    - added filter (hide nodes without link) in the full graph view (saved via cookie)
- improved the search
    - enabled case insensitive
    - included filename for the search
    - removed the "open recent search" (because its unnecessary)
- updated the Readme
- updated the Demo Documents


## 1.3
- added support for inplace links
- added support for PDF files / links
- changed in place image behaviour
- new logo
- added favicon
- adjust image view in about modal
- changed "About" behaviour
- added changelog
- outsourced docker instructions from readme
- changes link behaviour (added link get parameter to fix problems with unwanted queries)
- removed "not allowed" content
- added cookie for theme settings
- adjust mobile margins


## 1.2
- added Docker  
- added direct Links  
- changed base dir logic  
- update Readme


## 1.1
- added mobile responsive
- added search
- added theme support and darkmode 


## 1.0
- First prod. ready release
