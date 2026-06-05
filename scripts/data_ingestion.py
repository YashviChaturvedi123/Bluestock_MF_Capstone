import pandas as pd

datasets = {
    "fund": "../data/raw/01_fund_master.csv",
    "nav": "../data/raw/02_nav_history.csv",
    "aum": "../data/raw/03_aum_by_fund_house.csv",
    "sip": "../data/raw/04_monthly_sip_inflows.csv",
    "category": "../data/raw/05_category_inflows.csv",
    "folio": "../data/raw/06_industry_folio_count.csv",
    "investor": "../data/raw/08_investor_transactions.csv",
    "portfolio": "../data/raw/09_portfolio_holdings.csv"
}

for name, path in datasets.items():
    df = pd.read_csv(path)

    print("\n" + "="*60)
    print(name.upper())
    print("="*60)

    print("\nShape:")
    print(df.shape)

    print("\nData Types:")
    print(df.dtypes)

    print("\nFirst 5 Rows:")
    print(df.head())