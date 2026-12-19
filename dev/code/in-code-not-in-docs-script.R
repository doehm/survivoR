library(tidyverse)

in_code <- "episode episode_date episode_label episode_length
          episode_number_overall episode_title imdb_rating n_ratings
          season version version_season viewers"

in_docs <- "episode episode_date episode_label episode_length
          episode_number_overall episode_summary episode_title
          imdb_rating n_ratings season version version_season viewers"

in_code <- str_split_1(in_code, " ")
in_code <- in_code[in_code != ""]
in_code <- str_remove(in_code, "\n")

in_docs <- str_split_1(in_docs, " ")
in_docs <- in_docs[in_docs != ""]
in_docs <- str_remove(in_docs, "\n")

# in code not in docs
in_code[!in_code %in% in_docs]

# in docs not in code
in_docs[!in_docs %in% in_code]


