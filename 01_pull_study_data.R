library(readxl) # for reading data from supplementary table
library(dplyr) # for combining data across studies
library(readr) # for writing result to .csv file
library(here) # for creating relative paths

# read tabs for each study from Table S1 from Wang et al.
# supplementary information, saved as "Table S1.xlsx"
study_data <- lapply(3:10, function(i) {
  readxl::read_xlsx(here::here("raw_data", "Table S1.xlsx"), sheet = i)
})

# set all variables as characters in order to combine data across studies
# original data had some variables in different data types across studies
study_data_clean <- lapply(study_data, function(df) {
  df %>% dplyr::mutate(dplyr::across(dplyr::everything(), as.character))
})

# combine lists for each study into a single data frame
sample_metadata <- dplyr::bind_rows(study_data_clean)

# save data frame as a .csv file
readr::write_csv(
  sample_metadata,
  file = here("processed_data", "sample_metadata.csv")
)
