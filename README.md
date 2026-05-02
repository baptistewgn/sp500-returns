# S&P 500 Monthly Returns — Statistical Analysis (1928–2024)

> **Compléments et Critique d'une Approche Vulgarisée**  
> A rigorous statistical complement to simplified financial content.

This project analyzes the statistical distribution of S&P 500 monthly returns from 1928 to 2024 using the four central moments (mean, variance, skewness, kurtosis). It was written in response to a YouTube video that used simple bar charts to argue for the long-term upward bias of the S&P 500 — and provides the quantitative foundations that the video's approach lacked.

The report is written in French. The code and this README are in English.

---

## Key Findings

| Statistic | Value | Interpretation |
|-----------|-------|----------------|
| Monthly mean | **0.64%** | ~8% annualized positive drift |
| Volatility (std dev) | **5.36%** | Significant short-term risk |
| Skewness | **0.11** | Right-skewed — exceptional bull months dominate |
| Kurtosis | **7.76** | Leptokurtic — fat tails, extreme events more frequent |

The analysis confirms the long-term upward bias of the S&P 500 and explains *why* it exists through statistical moments — something bar chart approaches cannot do.

---

## Repository Structure

```
sp500-returns/
├── code/
│   └── SP500returns.R          # R analysis script
├── images/
│   ├── performanceSummary.png  # Cumulative returns, drawdowns
│   └── distributionReturns.png # Return distribution histogram
├── latex/
│   └── sp500-returns.tex       # LaTeX source for the report
└── report/
    └── sp500-returns.pdf       # Compiled PDF report
```

---

## Reproducing the Analysis

### Requirements

- **R** (≥ 4.0)
- Internet connection (data pulled live from Yahoo Finance)

### Install R packages

```r
install.packages("quantmod")
install.packages("PerformanceAnalytics")
```

### Run the script

```r
source("code/SP500returns.R")
```

This will:
1. Download S&P 500 adjusted monthly prices from Yahoo Finance (ticker: `^GSPC`)
2. Compute simple monthly returns
3. Print statistical moments to the console
4. Display two charts: performance summary and return distribution

### Recompile the PDF

```bash
cd latex/
pdflatex sp500-returns.tex
pdflatex sp500-returns.tex  # run twice for TOC
```

---

## Data Source

| Field | Detail |
|-------|--------|
| Asset | S&P 500 Index |
| Ticker | `^GSPC` (Yahoo Finance) |
| Frequency | Monthly (month-end close) |
| Period | January 1928 – June 2024 |
| Access | `quantmod::getSymbols()` — no local data file needed |
| Return type | Simple returns: r_t = (p_t − p_{t−1}) / p_{t−1} |

No data files are committed to this repository. All data is fetched programmatically from Yahoo Finance at runtime.

---

## Visualizations

### Performance Summary
![Performance Summary](images/performanceSummary.png)

*Cumulative wealth index, monthly returns, and drawdowns from 1928 to 2024.*

### Return Distribution
![Return Distribution](images/distributionReturns.png)

*Histogram of monthly returns with mean (red line) and 99% / 99.9% VaR markers.*

---

## Context and Motivation

This analysis complements the YouTube video [*Stratégie Rentable à Copier Facilement et Automatiquement*](https://www.youtube.com/watch?v=88OHa9UWuwo&t=1s) by Elliot Hewitt (YoungTraderWealth), published December 22, 2024. The video makes intuitive arguments for S&P 500 investing using frequency bar charts. This project provides the statistical framework that underpins those intuitions.

The goal is not to critique the video author but to demonstrate how rigorous time-series statistics can validate and enrich simplified financial narratives.


## Author

Baptiste W. — December 2024
