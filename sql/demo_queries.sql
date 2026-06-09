-- Total receivable
SELECT
  SUM(amount) AS total_receivable,
  COUNT(*) AS open_invoices
FROM receivables
WHERE collection_status <> 'Paid';

-- Overdue portfolio
SELECT
  SUM(amount) AS overdue_amount,
  COUNT(*) AS overdue_invoices
FROM receivables
WHERE due_date < CURRENT_DATE
  AND collection_status <> 'Paid';

-- Customer ranking by overdue exposure
SELECT
  c.customer_name,
  c.segment,
  COUNT(r.receivable_id) AS invoices,
  MAX(CURRENT_DATE - r.due_date) AS max_overdue_days,
  SUM(r.amount) AS overdue_amount
FROM receivables r
JOIN customers c ON c.customer_id = r.customer_id
WHERE r.due_date < CURRENT_DATE
  AND r.collection_status <> 'Paid'
GROUP BY c.customer_name, c.segment
ORDER BY overdue_amount DESC;

-- Aging curve
SELECT
  CASE
    WHEN due_date >= CURRENT_DATE THEN 'Current'
    WHEN CURRENT_DATE - due_date BETWEEN 1 AND 30 THEN '1-30 days'
    WHEN CURRENT_DATE - due_date BETWEEN 31 AND 60 THEN '31-60 days'
    WHEN CURRENT_DATE - due_date BETWEEN 61 AND 90 THEN '61-90 days'
    ELSE '90+ days'
  END AS aging_bucket,
  SUM(amount) AS amount
FROM receivables
WHERE collection_status <> 'Paid'
GROUP BY aging_bucket;
