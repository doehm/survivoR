
<img src='https://cranlogs.r-pkg.org/badges/survivoR'/><img src='https://cranlogs.r-pkg.org/badges/grand-total/survivoR'/><img src='https://www.r-pkg.org/badges/version/survivoR'/>

# survivoR <img src='dev/images/hex-flame-final.png' align="right" height="240" />

77 seasons. 1219 people. 1 package!

survivoR is a collection of data sets detailing events across 77 seasons
of Survivor US, Australia, South Africa, New Zealand and UK. It includes
castaway information, vote history, immunity and reward challenge
winners, jury votes, advantage details and a lot more.

For analysis and updates you can follow me on Bluesky
[@danoehm.bsky.social](https://bsky.app/profile/danoehm.bsky.social)

For those that aren’t R users you can get the data by [downloading as an
xlsx](https://survivorstatsdb.com/download).

For those that don’t want to do the wrangling, check out the
[survivorstatsdb](https://survivorstatsdb.com).

You can also access the data in [JSON
format](https://github.com/doehm/survivoR/tree/master/dev/json) to feed
directly into applications

If Python is your preferred language, checkout [Matt
Stiles’](https://github.com/stiles) Github, he has a
[survivoR2py](https://github.com/stiles/survivoR2py/blob/main/scripts/convert_data.py)
module which allows you to read in the data sets as pandas data frames.

You can reach me directly at <danieloehm@gmail.com>.

# Installation

Install from CRAN (**v2.4.1**) or Git (**v2.4.1**).

If Git \> CRAN I’d suggest install from Git. We are constantly improving
the data sets so the github version is likely to be slightly improved.

``` r
install.packages("survivoR")
```

``` r
devtools::install_github("doehm/survivoR")
```

# Next release

The next release will be at the conclusion of Season 52.

# News: survivoR 2.4.1

- Complete US51 data
- Confessional time modelled for missing seasons
- Devin and Eric were tied for 2nd place however to keep the data clean
  and ensure existing code doesn’t break I need to list one castaway
  before the other and `order` and `place` fields are sequential. Since
  Eric received one more vote than Devin I have listed him as 3rd and
  Devin 2nd, however the `results` field still says Runner-up.
- For the tied destinies (episode 8), simiarly to season 50 I have
  recorded them as one tribal (same `sog_id`) but two votes that occur
  simultaneously. This way consistency will be maintained when
  summarising the `vote_history` table. For example counting how many
  votes a castaway recieved during the season doesn’t need to consider
  the tied destinies episode differently, a simple `count` of the `vote`
  field will yield the correct number. This does mean that a player will
  get either two successful boots or two votes on the wrong side of the
  vote even though only one parchment was used. This is ok given the
  alternative.

# survivorstatsdb

[**Analyse the data**](https://survivorstatsdb.com): All the data in one
place to quickly compare and rank players across seasons.

<a href='https://survivorstatsdb.com/'><img src='https://raw.githubusercontent.com/doehm/survivoR/refs/heads/master/dev/images/ssdb2.png'></a>

# Confessional timing

If you are interested in counting/timing confessionals, I have a new app
on the Survivor Stats Db.

<a href='https://survivorstatsdb.com/confessional-timing'><img src='https://raw.githubusercontent.com/doehm/survivoR/refs/heads/master/dev/images/new-conf-app.gif'></a>

The old app is still included in the package. To launch the app, first
install the package and run the following:

``` r
library(survivoR)
launch_confessional_app()
```

# Dataset overview

There are 21 data sets included in the package:

| \# | Dataset | Description |
|:---|:---|:---|
| 1 | `castaways` | Core season-by-season tracking of player placements and days lasted. |
| 2 | `castaway_details` | Demographic information including age, hometown, and occupation. |
| 3 | `castaway_scores` | Performance metrics and fantasy league scoring summaries for each player. |
| 4 | `challenge_results` | Individual and tribal outcomes for reward, immunity, and duel challenges. |
| 5 | `challenge_description` | The names, categories (e.g., puzzle, endurance), and mechanics of each challenge. |
| 6 | `challenge_summary` | Aggregated challenge performance statistics and win rates. |
| 7 | `boot_order` | The chronological elimination order and exit type (vote, medevac, quit) for each season. |
| 8 | `boot_mapping` | A relational mapping that links eliminations to specific episodes and tribal councils. |
| 9 | `confessionals` | The exact count of confessional interviews given by each player per episode. |
| 10 | `vote_history` | A complete ledger of who voted for whom at every Tribal Council. |
| 11 | `advantage_movement` | Tracking the discovery, transfer, and playing of hidden immunity idols and advantages. |
| 12 | `advantage_details` | The specific rules, powers, and characteristics of different game advantages. |
| 13 | `advantage_timeline` | A chronological log of exactly when advantages were found, played, flushed, or expired. |
| 14 | `jury_votes` | The Final Tribal Council voting breakdown by each individual jury member. |
| 15 | `episodes` | Broadcast metadata including episode titles, air dates, and viewership numbers. |
| 16 | `tribe_mapping` | Player tribe affiliations across original camps, tribe swaps, and the merge. |
| 17 | `tribe_colours` | Hex codes and official names for the buff colors assigned to every tribe. |
| 18 | `season_summary` | High-level season metadata including themes, locations, filming dates, and the winner. |
| 19 | `survivor_auction` | Records of items bought, winning bidders, and prices paid during the Survivor Auction. |
| 20 | `survivor_details` | Broad franchise-level details and overarching metadata spanning the show’s history. |
| 21 | `journeys` | Records of players temporarily leaving camp for Exile Island, Summits, or other cross-tribe excursions. |
| 21 | `loved_ones` | Details on the loved ones across the seasons including their name, relationship to the player and if they participated in the challenge |

# Issues

Given the variable nature of the game of Survivor and changing of the
rules, there are bound to be edges cases where the data is not quite
right. Before logging an issue please install the git version to see if
it has already been corrected. If not, please log an issue and I will
correct the datasets.

New features will be added, such as details on exiled castaways across
the seasons. If you have a request for specific data let me know in the
issues and I’ll see what I can do.

# Contributors

A big thank you to:

#### Package contributor and maintainers

- **Carly Levitz** for ongoing data collection and curation.

#### Data contributors

- [**Dario Mavec**](https://github.com/dariomavec) for developing the
  face detection model for estimating total screen time
- [**Matt
  Stiles**](https://github.com/stiles/survivor-voteoffs?tab=readme-ov-file)
  for collecting and contributing the acknowledgment features on the
  `castaways` data frame.
- **Camilla Bendetti** for collating the personality type data for each
  castaway.
- **Uygar Sozer** for adding the filming start and end dates for each
  season.
- **Holt Skinner** for creating the castaway ID to map people across
  seasons and manage name changes.
- **Kosta Psaltis** for the original race data.
- Confessional time data from Reddit user
  [**nintendolost**](https://www.reddit.com/user/nintendolost/) and
  other confessional app users

# References

Data was sourced from
[Wikipedia](https://en.wikipedia.org/wiki/Survivor_(American_TV_series))
and the [Survivor Wiki](https://survivor.fandom.com/wiki/Main_Page).
Other data, such as the tribe colours, was manually recorded and entered
by myself and contributors.

<!-- Torch graphic in hex: [Fire Torch Vectors by Vecteezy](https://www.vecteezy.com/free-vector/fire-torch) -->
