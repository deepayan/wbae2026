
library(rvest)

save_url <- function(url, dest)
{
    session <- read_html_live(url)
    session$html_elements("html") |> as.character() |> cat(file = dest)
    message("Saved URL ", url)
}

getAC <- function(i)
{
    Sys.sleep(runif(1))
    URL <- sprintf("https://results.eci.gov.in/ResultAcGenMay2026/RoundwiseS25%d.htm", i)
    DEST <- sprintf("%03d.html", i)
    save_url(URL, DEST)
}

