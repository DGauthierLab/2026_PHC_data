library(quarto)
library(stringr)

# 1. Read files from the automation script to grab the dates
swr_info <- file.info(list.files("data", pattern = "swrbook.*\\.xlsx$", full.names = TRUE))
most_recent_swr_time <- swr_info$mtime[which.max(swr_info$mtime)]
swrfiledate <- str_extract(most_recent_swr_time, "[0-9]{4}-[0-9]{2}-[0-9]{2}")

phc_info <- file.info(list.files("data", pattern = "^PHC.*\\.xlsx$", full.names = TRUE))
most_recent_file <- rownames(phc_info)[which.max(phc_info$mtime)]
phc_filedate <- str_match(most_recent_file, ".*-([0-9]{4}-[0-9]{2}-[0-9]{2}).*")[2]

# 2. Build your subtitle string
dynamic_subtitle <- paste(swrfiledate, "-", phc_filedate)

# 3. Render the file passing the subtitle variable safely
quarto_render(
  input = "your_document_name.qmd", 
  metadata = list(subtitle = dynamic_subtitle)
)