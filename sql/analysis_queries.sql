SELECT
    fa.name AS adviser_name,
    c.client_id,
    c.first_name || ' ' || c.last_name AS client_name,
    ia.account_id,
    ia.balance,
    MAX(it.transaction_date) AS last_transaction_date,
    CASE
        WHEN MAX(it.transaction_date) IS NULL THEN 'Dormant'
        WHEN MAX(it.transaction_date) < date('now', '-12 months') THEN 'Inactive'
        ELSE 'Active'
    END AS account_status
FROM Client c
JOIN InvestmentAccount ia ON c.client_id = ia.client_id
JOIN FinancialAdviser fa ON ia.adviser_id = fa.adviser_id
LEFT JOIN InvestmentTransaction it ON ia.account_id = it.account_id
GROUP BY
    fa.name,
    c.client_id,
    client_name,
    ia.account_id,
    ia.balance
	

ORDER BY fa.name, account_status;



