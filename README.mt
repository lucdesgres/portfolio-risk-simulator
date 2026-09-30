# Portfolio Risk & Return Simulator

A quantitative risk analysis project built around Monte Carlo simulation and Value-at-Risk (VaR), estimated three different ways and backtested against real market data.

## Portfolio

I picked 6 assets that would actually diversify each other, rather than just well known names: NVDA (tech), ASML (semiconductors), JPM (financials), SPY (broad market benchmark), TLT (long term bonds), GLD (gold). Equal weighted across all six.

## Monte Carlo Simulation

![Monte Carlo Distribution](excel/charts/monte_carlo_distribution.png)

10,000 simulated one year outcomes for the portfolio, built using Cholesky decomposition so the simulated returns stay correlated the same way the real assets are. The red line marks the 5th percentile, which is where the VaR threshold comes from.

## Key Results

- Portfolio Sharpe ratio of 1.07, with a 21.64% annual return against 20.22% volatility (2019 to 2024)
- The correlation matrix shows real diversification. TLT is negatively correlated with the equities (between -0.02 and -0.30), which is what you'd want a bond allocation to do. NVDA and SPY move together more closely at 0.70
- VaR calculated three ways: historical (1.94% daily), parametric (2.01% daily), and Monte Carlo (8.51% annual)
- Backtesting the historical VaR gave an actual exceedance rate of 5.04% against an expected 5.00% at 95% confidence, so the model holds up well on this data

## Method Notes and Limitations

All three VaR methods assume the future looks like the past, which is a real limitation. The parametric method also assumes returns are normally distributed, which understates how often extreme moves actually happen. This matters more than usual here because correlations between assets tend to rise during a crisis, which weakens the diversification the correlation matrix currently shows. The backtest result is also in sample, meaning the same data was used to build and test the model, so a fairer test would check the VaR estimate against a separate period it hadn't seen. The Monte Carlo VaR is measured over a full year, so it isn't directly comparable to the daily figures without adjusting for time horizon and compounding.

## Tools and Methods

- Data pulled with yfinance, 6 years of daily prices
- Python (pandas, numpy) for log returns, annualized volatility, and Cholesky decomposition to simulate correlated returns in the Monte Carlo model
- Historical, parametric, and Monte Carlo VaR, plus Expected Shortfall and a VaR backtest
- Results exported to an Excel workbook with risk metrics, portfolio weights, and the correlation matrix

## Project Structure

- data/prices.csv holds the raw price data
- notebooks/01_get_data.ipynb pulls the price data from yfinance
- notebooks/02_returns_and_stats.ipynb covers returns, volatility, correlation, and the Sharpe ratio
- notebooks/03_monte_carlo.ipynb runs the Monte Carlo simulation, VaR, Expected Shortfall, the backtest, and the Excel export
- excel/portfolio_risk_summary.xlsx is the summary workbook
- excel/charts/monte_carlo_distribution.png is the simulation chart

## Reproducing This Project

1. Run the notebooks in order: 01_get_data.ipynb, then 02_returns_and_stats.ipynb, then 03_monte_carlo.ipynb
2. The Excel file and chart will be generated in the excel folder