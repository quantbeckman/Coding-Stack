dir.create("deskbill/R", recursive = TRUE,
           showWarnings = FALSE)
writeLines(c("Package: deskbill",
  "Version: 0.1.0", "Title: Ticket Costs",
  "Author: Research Desk",
  "Maintainer: Desk <desk@example.org>",
  "Description: Totals after ticket costs.",
  "License: MIT + file LICENSE"),
  "deskbill/DESCRIPTION")
writeLines(c("YEAR: 2027",
  "COPYRIGHT HOLDER: Quant Beckman"),
  "deskbill/LICENSE")
writeLines("export(net)", "deskbill/NAMESPACE")
