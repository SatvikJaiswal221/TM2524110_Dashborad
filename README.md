# Equity Portfolio Construction, Performance Attribution and Interactive Dashboard Development Using R Shiny

**Student:** Satvik Jaswal | **Roll number:** TM2524110 | **Programme:** MBA – Data Science & Business Analytics, Batch 2025–27, Semester III
**Institute:** Balaji Institute of Technology and Management (BITM), Sri Balaji University, Pune
**Subject:** Financial Analytics (individual practical assignment, **25 marks**, of which the R Shiny dashboard carries **10 marks**)

> **Historical simulation / backtest.** All decisions are dated to the formation close of **31 July 2026** and use only information published by then. Performance is measured from **3 August 2026 to 30 October 2026** (first and last NSE sessions; 31 October 2026 was a Saturday). This is an educational exercise, not investment advice.

## 1. Project overview

An INR 20,00,000 long-only portfolio of five NSE-listed companies goes through these stages:
1. Fundamental value screening of 19 NIFTY 50 companies and a weighted scorecard.
2. Intrinsic valuation and margin of safety for the five final companies.
3. Technical entry timing.
4. Construction and optimisation of four allocations (equal weight, minimum variance, maximum Sharpe, risk parity).
5. Performance, risk, contribution and Brinson–Fachler attribution against the NIFTY 50.
6. An interactive 12-page R Shiny dashboard built with shinydashboard.

| Company | NSE / Yahoo ticker | Sector | Final weight |
|---|---|---|---|
| HDFC Bank | HDFCBANK.NS | Financial Services | 35.0% |
| Infosys | INFY.NS | Information Technology | 5.0% |
| Tata Power Company | TATAPOWER.NS | Power | 5.0% |
| Mahindra & Mahindra | M&M.NS | Automobile and Auto Components | 34.8% |
| Dr. Reddy's Laboratories | DRREDDY.NS | Healthcare | 20.3% |

**Benchmark:** NIFTY 50 (^NSEI). All five holdings are NIFTY 50 constituents.
**Objective:** long-term capital appreciation (more than 3 years), moderate risk, no leverage, no short selling.
**Final allocation:** Maximum Sharpe, chosen by a pre-formation hold-out test.

**Key results**

| Measure | Value |
|---|---|
| Final value | INR 18,96,668 (loss of INR 1,03,332) |
| Return | Portfolio -5.17% vs NIFTY 50 -5.46% (active +0.29 pp) |
| Beta / volatility | 0.79 / 13.33% |
| Maximum drawdown | 10.62% |
| 1-day VaR 95% | 1.81% |

Only Mahindra & Mahindra passed the 15% margin-of-safety value test (Infosys marginal; HDFC Bank, Tata Power and Dr. Reddy's failed); this is disclosed throughout.

## 2. Requirements

- R 4.3 or later, and RStudio (recommended).
- Internet access for the first run (Yahoo Finance via `quantmod`).
- Required packages: quantmod, xts, zoo, TTR, quadprog, dplyr, forecast, tseries, shiny, shinydashboard, DT, plotly, ggplot2.
- Optional packages (cross-checks / alternative engines): PerformanceAnalytics, PortfolioAnalytics, ROI, ROI.plugin.quadprog, ROI.plugin.glpk, rugarch, openxlsx, tidyquant.

The package versions used for the submitted run are in `Environment/sessionInfo.txt`.

## 3. How to run

Open R or RStudio with the **project root** (this folder) as the working directory, then run:

```r
source("scripts/00_Install_Packages.R")   # once
source("scripts/Run_All.R")               # full analysis, about 1–2 minutes
shiny::runApp("app")                      # dashboard (or source("app/Run_Dashboard.R"))
```

**Data acquisition.** `01_Data_Download_Cleaning.R` downloads 25 Yahoo symbols (the 5 stocks, ^NSEI, 5 sector indices and 14 peers) from 1 June 2023 to 2 November 2026. The raw files are saved in `data/Raw_Prices/`. If a download fails, the script reuses those saved files, so the project also runs offline.

**Fundamental inputs.** These are stored as CSV files in `data/Fundamental_Data/`, with source, unit and publication date for each.

## 4. The R Shiny dashboard (10 marks)

`app/app.R` is a shinydashboard application with a sidebar menu of 12 pages: executive overview, stock selection, fundamental analysis, technical analysis, portfolio construction, performance, risk analytics, risk-adjusted metrics, tail risk, attribution, forecasts and scenarios, and methodology and data. It recalculates all metrics from the stored prices, weights and holdings (no hard-coded results). Controls include strategy, date range, stock and sector filters, VaR confidence, sample and horizon, and a market-move scenario slider. Charts are interactive (plotly), and tables download as CSV or Excel. Screenshots of every page are in `output/Dashboard_Screenshots/`.

## 5. Script order (Run_All.R)

| Order | Script | Purpose |
|---|---|---|
| – | 00_Config.R / 00_Functions.R | Central dates, tickers, limits and risk-free rate; transparent metric and optimiser functions |
| 1 | 01_Data_Download_Cleaning.R | Download, data-quality checks, cleaning, common dates, estimation/evaluation split |
| 2 | 09_Fundamental_Scorecard_Valuation.R | Ratios, universe screen, cost of equity, DCF / justified P/B / relative P/E, margin of safety, scorecard |
| 3 | 10_Technical_Analysis_Indicators.R | SMA/EMA/RSI/MACD/Bollinger/ATR/volume, entry rule, charts |
| 4 | 02A_Portfolio_Optimization.R | Four allocations, efficient frontier, hold-out selection, sensitivity |
| 5 | 02A_2_Portfolio_Construction_Comparison.R | Integer-share NAV simulation with entry timing, costs and cash |
| 6 | 02_Portfolio_Return_Analytics.R | Daily, weekly and monthly returns; NAV; P&L; charts |
| 7 | 03_Return_and_Risk_Analytics.R | Risk and risk-adjusted metrics; VaR/ES (95%, 99%) |
| 8 | 04_Portfolio_Return_and_Risk_Contribution.R | Stock and sector contribution; risk contribution; reconciliation |
| 9 | 05_Brinson_Attribution_Analysis.R | Brinson–Fachler with NIFTY 50 sector weights and sector-index proxies |
| 10 | 02C / 08 | Position monitoring; rebalancing comparison |
| 11 | 02D / 02E / 02F / 02G | EWMA and historical mean; ARIMA; GARCH(1,1); scenarios (supplementary) |
| 12 | 06_Final_Data_Consolidation.R | `data/PA_data_v3.rds` and `app/dashboard_data.rds` |
| 13 | 07_Validation_Checks.R | 38 automated checks (36 pass, 2 notes) |

## 6. Folder guide

| Folder / file | Contents |
|---|---|
| `data/` | Raw and cleaned prices, fundamentals, benchmark and sector proxies, indicators, weights, returns, the source register (`Data_Sources.csv`) and RDS files (`PA_data_v1`–`v3`) |
| `scripts/` | All R source files |
| `app/` | `app.R` (shinydashboard, 12 pages), `Run_Dashboard.R` and `dashboard_data.rds` |
| `output/` | Graphs, Tables, Optimization, Risk_Analytics, Attribution, Forecasting, Validation and genuine Dashboard_Screenshots |
| `reports/` | `TM2524110_Satvik_Jaswal_Financial_Analytics_Report` (Word and PDF), `TM2524110_Executive_Summary.pdf`, `TM2524110_Investment_Research_and_Scorecard.xlsx` (31 sheets, 26/26 checks against R pass) |
| `reports/Fundamental_Research/` | `TM2524110_Stock_Selection_Research` (Word and PDF): how the five stocks were chosen, plus scorecard and valuation CSVs |
| `Environment/` | `Portfolio_Analytics.RData` and `sessionInfo.txt` |
| `Submission_Checklist.txt` | Coverage checklist for the 25-mark assessment |

## 7. Key assumptions

- **Periods:**
  - Estimation window: 1 August 2024 to 31 July 2026 (492 daily returns).
  - Formation: 31 July 2026 close.
  - Evaluation: 3 August to 30 October 2026 (62 sessions).
- **Risk-free rate:** RBI 91-day T-bill cut-off yield of 5.3402% (auction of 29 July 2026). The daily rate is (1.053402)^(1/252) − 1. The minimum acceptable return for Sortino is the daily risk-free rate.
- **Cost of equity:** 10-year G-Sec yield of 6.85% + beta × 6.5% equity risk premium (the ERP is an assumption).
- **Constraints:** long-only, fully invested, 5%–35% per stock, at most 35% per sector, 0.15% one-way transaction cost, integer shares.
- **Holding rule:** buy-and-hold. Cash waiting for entry, and any residual cash, earns the T-bill rate.
- **Entry rule:** buy when Close ≥ SMA50, MACD ≥ signal line and RSI(14) ≤ 70 at a close, and execute at the next open. If there is no signal within 15 sessions, buy anyway (time stop).
- **Prices and dividends:** stock returns use Yahoo adjusted close (dividends treated as reinvested). The NIFTY 50 is a price index (no dividends).

## 8. Known limitations

- A 3-month evaluation window is too short to judge the strategy, and ratios based on 62 observations are weak.
- There is possible survivorship bias in the universe.
- Optimised weights carry estimation error.
- The benchmark is a price index while stock returns include dividends.
- Brinson sector returns are proxies, and the return of unheld sectors is a derived plug.
- Valuations are sensitive to the assumptions.
- Capex is taken from Screener.in's cash-flow statement (CFO minus free cash flow); net cash and cash balances come from company releases.

## 9. Troubleshooting

- **"Please set the working directory…":** run the scripts from the project root, for example with `setwd("path/to/TM2524110_Satvik_Jaswal_Financial_Analytics_Assignment")`.
- **Yahoo download fails:** the saved files in `data/Raw_Prices/` are used automatically. If they are missing, connect to the internet and re-run.
- **A package is missing:** re-run `00_Install_Packages.R`. Packages such as PerformanceAnalytics and rugarch are optional.
- **The dashboard says the data file was not found:** run `scripts/Run_All.R` first. It writes `app/dashboard_data.rds`.

## 10. Acknowledgements

- The methodology was adapted from the faculty's *Chapter 3 Portfolio Analytics* Track B Phase 1 and Phase 2A scripts (noted in each script header).
- Reference assignments were used only to understand the expected structure.
- Generative AI (Claude) assisted with research, coding and drafting, as disclosed in the report declaration.
