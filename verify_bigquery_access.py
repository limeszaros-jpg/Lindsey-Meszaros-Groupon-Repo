"""
Step 3 verification: confirm BigQuery access to the ingestion_saltedcx dataset.
Run this after Privacy Team approval is received.

Usage:
    python verify_bigquery_access.py
"""

from google.cloud import bigquery

PROJECT = "prj-grp-dataview-prod-1ff9"
DATASET = "ingestion_saltedcx"


def verify_access():
    client = bigquery.Client(project=PROJECT)

    print(f"Checking tables in {PROJECT}.{DATASET} ...\n")
    tables = list(client.list_tables(f"{PROJECT}.{DATASET}"))

    if not tables:
        print("No tables found — dataset exists but may be empty, or access is still pending.")
        return

    print(f"{'Table ID':<50} {'Rows':>12}")
    print("-" * 64)
    for table in tables:
        ref = client.get_table(table.reference)
        print(f"{table.table_id:<50} {ref.num_rows:>12,}")

    print("\nAccess confirmed. Proceed to Step 4.")


if __name__ == "__main__":
    verify_access()
