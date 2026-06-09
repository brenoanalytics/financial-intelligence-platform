from datetime import date, timedelta

today = date.today()

receivables = [
    {"customer": "Northline Retail Group", "amount": 42860, "due": today - timedelta(days=96), "status": "Open"},
    {"customer": "Blue Harbor Textiles", "amount": 31240, "due": today - timedelta(days=44), "status": "Contacted"},
    {"customer": "Urban Market Supplies", "amount": 18910, "due": today - timedelta(days=29), "status": "Promise"},
    {"customer": "Prime Apparel Co.", "amount": 16520, "due": today - timedelta(days=81), "status": "Legal Review"},
    {"customer": "Central Fashion Outlet", "amount": 24500, "due": today + timedelta(days=8), "status": "Open"},
]

open_items = [item for item in receivables if item["status"] != "Paid"]
overdue = [item for item in open_items if item["due"] < today]

total_receivable = sum(item["amount"] for item in open_items)
overdue_amount = sum(item["amount"] for item in overdue)
overdue_customers = len({item["customer"] for item in overdue})

print("Financial Intelligence Platform - Demo Metrics")
print(f"Total receivable: ${total_receivable:,.2f}")
print(f"Overdue amount: ${overdue_amount:,.2f}")
print(f"Overdue customers: {overdue_customers}")

print("\nCustomer ranking:")
for item in sorted(overdue, key=lambda row: row["amount"], reverse=True):
    days = (today - item["due"]).days
    print(f"- {item['customer']}: ${item['amount']:,.2f} | {days} overdue days | {item['status']}")
