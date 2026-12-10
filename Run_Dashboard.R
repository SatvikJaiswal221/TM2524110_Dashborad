# Run_Dashboard.R - launches the investor dashboard.
# From the project root:  source("app/Run_Dashboard.R")
if (!file.exists("app/app.R") && file.exists("app.R")) setwd("..")
if (!file.exists("app/dashboard_data.rds")) {
  message("Dashboard data not found - running the full analysis first (scripts/Run_All.R).")
  source("scripts/Run_All.R")
}
shiny::runApp("app", launch.browser = TRUE)
