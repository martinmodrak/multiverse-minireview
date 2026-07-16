googlesheets4::gs4_deauth()
raw <- googlesheets4::read_sheet("https://docs.google.com/spreadsheets/d/1VOkrf2CEHNeVajfYlzJ-Zw7N8squsAx0P3RPocT2Xzw",  range = "A2:AG85")
to_save <- raw |> dplyr::select(-...11, -checked, -`check-problem`,  -ends_with("snippet"),  -ends_with("snippets"), -tracing_visualisation_notes
)
readr::write_csv(to_save, file = "review_data.csv")
