# Title      : S&P 500 Analysis - Statistical Moments and Plots
# Author     : Baptiste W.
# Date       : Dec, 2024
# Description: This script computes statistical moments and plots
#              for the S&P 500 monthly returns (1928-2024).
# Linked Document:  Analyse des Rendements du S&P 500 Complements et Critique d une Approche Vulgarisee

# ---- Install required packages if not already installed ---- #
# Uncomment the following lines to install packages if needed:
# install.packages("quantmod")              # For financial data and time series
# install.packages("PerformanceAnalytics")  # For performance and risk metrics

# ---- Load required libraries ---- #
library("quantmod") # Financial data and time series processing
library("PerformanceAnalytics") # Performance analysis and statistical tools

# ---- Data Collection: S&P 500 Adjusted Prices ---- #
getSymbols("^GSPC",
           from = "1928-01-01",
           to = "2024-06-30")

GSPC_daily <- GSPC[, 6] # Extract adjusted close prices
GSPC_monthly <- to.monthly(GSPC_daily)[, 4] # Convert to monthly data, keep closing prices
colnames(GSPC_monthly) <- "Close_price"      

# ---- Simple Return Computation ---- #
GSPC_simple_returns <- Return.calculate(GSPC_monthly, method = "simple")  # Compute simple returns
GSPC_simple_returns <- GSPC_simple_returns[(-1)]

# ---- Compute and Display Statistical Moments ---- #
cat("Statistical Moments for S&P 500 Monthly Returns:\n",
    " Mean       :", mean(GSPC_simple_returns), "\n",
    " Variance   :", var(GSPC_simple_returns), "\n",
    " Volatility :", sd(GSPC_simple_returns), "\n",
    " Skewness   :", skewness(GSPC_simple_returns), "\n",
    " Kurtosis   :", kurtosis(GSPC_simple_returns), "\n")

# ---- Performance and Distribution Plots ---- #

# Performance Summary: Wealth Index and Risk-Adjusted Returns
charts.PerformanceSummary(GSPC_simple_returns,
                          main = "S&P 500 Performance Summary",
                          wealth.index = TRUE)
# Histogram of Returns: Add Mean Line and Risk Metrics
chart.Histogram(GSPC_simple_returns,
                main = "Distribution of Monthly Returns (S&P 500)",
                xlab = "Returns",
                ylab = "Frequency",
                methods = "add.risk",          
                note.lines = mean(GSPC_simple_returns),  
                note.labels = "Mean Return",
                note.color = "red",
                border.col = "black",
                element.color = "black",
                p = 0.99)

# End of Script