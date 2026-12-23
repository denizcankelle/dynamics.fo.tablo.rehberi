-- VAT check: recorded VAT against the VAT calculated from base and rate
-- Lists only rows whose difference is above TOLERANCE. An empty result means no differences.
-- Compares tax transactions in the transaction currency. Differences are normal for partly deductible and reverse charge tax codes.
WITH P AS (
    SELECT 'usmf' AS COMPANY, CAST('2026-01-01' AS date) AS PERIOD_START, CAST('2026-12-31' AS date) AS PERIOD_END, 0.05 AS TOLERANCE
), TAX_LINES AS (
    SELECT v.Voucher AS DOC_NO, v.TransDate AS DOC_DATE, v.TaxCode AS PARTNER, v.TaxValue AS RATE, v.TaxBaseAmountCur AS TAX_BASE_AMT, v.TaxAmountCur AS VAT_AMT
    FROM P
    JOIN TaxTrans v ON v.DataAreaId = P.COMPANY AND v.TransDate BETWEEN P.PERIOD_START AND P.PERIOD_END
)
SELECT v.DOC_NO AS VOUCHER, v.DOC_DATE AS DOCUMENT_DATE, v.PARTNER AS TAX_CODE,
       v.RATE AS VAT_RATE, v.TAX_BASE_AMT AS TAX_BASE, v.VAT_AMT AS RECORDED_VAT,
       ROUND(v.TAX_BASE_AMT * v.RATE / 100, 2) AS CALCULATED_VAT,
       ROUND(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100, 2) AS DIFFERENCE
FROM TAX_LINES v
CROSS JOIN P
WHERE ABS(v.VAT_AMT - v.TAX_BASE_AMT * v.RATE / 100) > P.TOLERANCE
ORDER BY DOCUMENT_DATE, VOUCHER;
