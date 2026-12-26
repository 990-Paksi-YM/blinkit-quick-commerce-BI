# Data directory

This folder is intentionally provided without raw customer/order data.

Expected local files:

```text
data/
├── raw/          # Original source files (keep local unless redistribution is permitted)
└── processed/    # Analysis-ready export, e.g. cube_blinkit_data.csv
```

For the starter notebook, place the analysis-ready file at:

`data/processed/cube_blinkit_data.csv`

Before committing any dataset to a public repository:

1. Check the source website's license and redistribution rules.
2. Remove names, email addresses, full addresses, phone numbers, and any other personal or confidential fields.
3. Confirm that the dataset is permitted for public use.
4. Prefer a source link and a reproducible download/processing instruction over committing a large or restricted dataset.

The supplied project presentation describes approximately 5,000 order records from March 2023 to November 2024, but the original CSV was not included with the supplied files.
