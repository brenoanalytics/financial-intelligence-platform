# Financial Intelligence Platform

Business Intelligence solution for receivables analysis, collections monitoring and financial KPIs.

![Dashboard overview](images/dashboard-overview.svg)

## Problem

Companies often manage receivables, overdue accounts and collection actions through scattered spreadsheets. This makes it hard to answer simple operational questions:

- How much is currently receivable?
- Which customers are overdue?
- Which accounts should be prioritized today?
- What is the aging distribution?
- Which collection actions were already performed?

## Solution

This demo presents a financial intelligence platform focused on:

- Receivables portfolio analysis
- Overdue monitoring
- Collection prioritization
- Customer-level grouping
- Financial KPIs
- Aging curve
- Synthetic reporting data

All data in this repository is fictional and safe for public demonstration.

## Demo Dashboard

Open:

```text
dashboard/index.html
```

The sidebar navigation is interactive, so each section can be opened for screenshots:

- Executive Dashboard
- Receivables Portfolio
- Overdue Monitoring
- Customer Ranking
- Reports

Main KPIs:

- Total receivable
- Overdue amount
- Overdue customers
- Collection recovery curve
- Customer ranking

![Collections workbench](images/collections-workbench.svg)

## Project Structure

```text
financial-intelligence-platform

README.md

/dashboard
  index.html

/sql
  schema.sql
  demo_queries.sql

/python
  demo_metrics.py

/images
  dashboard-overview.svg
  collections-workbench.svg
```

## Technologies

- SQL
- Python
- HTML
- CSS
- Business Intelligence concepts
- Financial analytics

## Data Privacy

This repository does not include private company files, real customers, API credentials, operational spreadsheets or production databases.

The dashboard uses synthetic data created only to demonstrate the analytical model and interface.

## Portfolio Notes

This project demonstrates:

- Financial data modeling
- Receivables and overdue portfolio logic
- KPI design
- Customer ranking
- Aging analysis
- Operational collections workflow
- Public demo preparation without exposing sensitive data

## How to Run

No server is required for the static demo.

Open `dashboard/index.html` in a browser.

To run the Python demo:

```bash
python python/demo_metrics.py
```

## License

Demo project for portfolio purposes.
