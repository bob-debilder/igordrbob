# igordrbob.ca — website source

This is the Quarto source for https://igordrbob.ca, published from the GitHub repository bob-debilder/igordrbob.
Run `quarto preview --no-browser` from this directory to inspect the website.
Run `quarto render` to produce the static site in `_site/`.

The original Menagerie project directories have not been edited. The cartoon gallery includes the nine cartoons recovered from the expanded A Life of Desmond edition, four later accepted works, two accepted alternate Comedi-ant versions, and seventeen earlier review copies and one rejected work. Review copies are overlaid with a visible REVIEW COPY stamp on the gallery and enlargement views. The rejected-artwork section is reserved for explicit editorial rejection and uses a red REJECTED stamp; RC-005 (Desmond’s Cantaloupe Market Woes) was explicitly rejected on 2026-12-28. For the music section the twelve original demo recordings, printed scores, and project notes were copied from the local Karhu & Perkele project unchanged.

Before publishing, review content and source links. The approved public version uses the automatic Menagerie publish-time stamp. The user has authorized inclusion of clearly marked review copies and a separately designated rejected-artwork section. Never classify a review copy as rejected without explicit editorial approval.

The homepage selects an accepted cartoon from the explicit list in `index.qmd` using a pseudorandom seed based on the visitor’s local date and time (minute precision) when the page loads. No network request or timer is used. The rotation uses one canonical image per accepted work (thirteen currently); alternate and review versions are excluded.

The fourth-edition A Life of Desmond book preview is on the Cartoons page; the previous editions remain unchanged in the archive. The 26-page preview with title page, provisional publication details, and Callie Katt’s foreword includes all fifteen accepted images and preserves the original album-art appendix. Review copy IDs RC-001 to RC-019 are permanent and tracked in editorial/review-register.csv. Do not renumber or recycle them when editorial decisions are made.

Music now contains two album projects and their preserved artwork, the fictional Finnish/English Karjalainen images, the fictional Peachland Post mock review, and twelve original working Desmond songs. Desmond scores are guide lead sheets, with instrumental MP3 and MIDI demos rather than vocal recordings.

## Standing cartoon editorial workflow

Whenever Dr Bob explicitly accepts a new cartoon, record the permanent editorial identity and accepted version, add it to the accepted website gallery and the current working edition of A Life of Desmond (before the album-art appendix, preserving existing pages and previous editions), then regenerate the PDF and page-turning preview. Distinct accepted works join the homepage rotation; accepted alternate versions remain in the appendix/version study rather than weighting the rotation. Retain review and rejected copies outside the book. Publication requires separate approval.

## New artwork signature standard

For every newly drawn cartoon, include the actual drawing date in handwritten lettering directly below the Igor & Bob signature, in ISO format YYYY-MM-DD (e.g., 2026-12-28). Date the drawing, not its acceptance or publication. Keep previous artwork unchanged.

The book back cover uses the approved original portrait “Igor & Dr Bob’s Cat Supervisor” (Igor, Bob, and Callie), unchanged and unnumbered, with the caption “Bob, Igor, and Callie” beneath the portrait. Preserve it as the final page in future editions.

Album artwork display standard: never render an album image wider than 50% of the browser viewport, including mobile layouts. Preserve original downloadable artwork and its aspect ratio.

Music artist pages are separate, with a small clickable cover on the Music index. Canonical Disappointments personnel: Desmond (bass and principal lead vocals), Gerald (ukulele, banjo, mountain dulcimer and occasional lead vocals), Ella (drums). The band history is a working fictional draft; no formation date has been assigned.

Desmond lyric standard: each song has at least four distinct verses. All twelve tracks use V1–C–V2–C–V3–C–instrumental verse–V4–C in the MP3/MIDI working guide; lead sheets and MusicXML specify the recurring verse and chorus melody.

The back cover also includes the existing Szczupak Press pike publisher's mark and wordmark beneath the portrait.

The approved front-cover illustration (dated 2026-12-28) shows Desmond, Gerald, Ella, and the fruit barrow. The cover retains its title and subtitle and includes the workout-themed line “An exercise in lowering expectations.” The original cover artwork, back portrait, and publisher logo are archived in editorial/book-source.

## Publishing

Commit and push reviewed source changes to main, then run `./publish.sh` from the repository root to render and deploy to gh-pages. The script computes a hash of rendered content before inserting the UTC timestamp, compares it with the previous publication, and preserves the existing published timestamp when content is unchanged. GitHub Pages serves the gh-pages branch at igordrbob.ca.
