USE LedgerCore;
GO

CREATE OR ALTER VIEW dbo.vw_AccountBalances
AS
SELECT a.AccountId, a.AccountType, COALESCE(SUM(le.Amount), 0) AS Balance
FROM dbo.Accounts AS a
LEFT JOIN dbo.LedgerEntries AS le ON le.AccountId = a.AccountId
GROUP BY a.AccountId, a.AccountType;
GO