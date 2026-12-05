# Portfolio Risk & Return Simulator

A quantitative risk analysis project built around Monte Carlo simulation and Value-at-Risk (VaR), estimated three different ways and backtested against real market data.

## Portfolio

Six assets, equal weighted: NVDA (tech), ASML (semiconductors), JPM (financials), SPY (broad US market), TLT (long-term bonds), GLD (gold). They span equities, bonds and gold, but they overlap (NVDA and ASML are both in semiconductors, and SPY holds NVDA and JPM). I chose them with hindsight, which likely flatters the returns.

## Monte Carlo Simulation

![Monte Carlo Distribution](excel/charts/monte_carlo_distribution.png)

10,000 simulated one year outcomes for the portfolio, built using Cholesky decomposition so the simulated returns stay correlated the same way the real assets are. The red line marks the 5th percentile, which is where the VaR threshold comes from.

## Key Results

- Portfolio Sharpe ratio of 1.07 (21.64% annual return, 20.22% volatility, 2019 to 2024), assuming a 0% risk-free rate. The return is the weighted average of annualised log returns
- TLT has a negative correlation with the four equity holdings over the sample (between -0.02 and -0.30). NVDA and SPY have a correlation of 0.70
- VaR calculated three ways: historical (1.94% daily), parametric (2.01% daily), and Monte Carlo (8.51% annual)
- The historical VaR was exceeded on 5.04% of days (76 of 1,508). This is an in-sample check, so a rate close to 5% is expected and does not show the model works on new data

## Method Notes and Limitations

All three VaR methods assume the future looks like the past. The parametric method also assumes normally distributed returns, which understates extreme moves. Correlations between risk assets tend to rise in a crisis, which weakens diversification. The backtest is in sample. The Monte Carlo VaR covers one year with buy-and-hold weights and uses the 2019 to 2024 average returns as the expected return, so it depends heavily on that strong period and is not comparable with the daily figures. With the expected log return set to zero instead, a re-simulation from the reported volatilities and correlations gives an annual 95% VaR of about 25%, against 8.51%.

## Tools and Methods

- Data pulled with yfinance, 6 years of daily prices
- Python (pandas, numpy) for log returns, annualized volatility, and Cholesky decomposition to simulate correlated returns in the Monte Carlo model
- Historical, parametric, and Monte Carlo VaR, plus Expected Shortfall and a VaR backtest
- Results exported to an Excel workbook with risk metrics, portfolio weights, and the correlation matrix

## Project Structure

- data/prices.csv is created by the first notebook (price data is not committed; a new download can give slightly different numbers)
- notebooks/01_get_data.ipynb pulls the price data from yfinance
- notebooks/02_returns_and_stats.ipynb covers returns, volatility, correlation, and the Sharpe ratio
- notebooks/03_monte_carlo.ipynb runs the Monte Carlo simulation, VaR, Expected Shortfall, the backtest, and the Excel export
- excel/portfolio_risk_summary.xlsx is the summary workbook
- excel/charts/monte_carlo_distribution.png is the simulation chart

## Reproducing This Project

1. Install the packages: `pip install -r requirements.txt`
2. Run the notebooks in order: 01_get_data.ipynb, then 02_returns_and_stats.ipynb, then 03_monte_carlo.ipynb
3. The Excel file and chart will be generated in the excel folder