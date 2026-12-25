USE LedgerCore
GO
CREATE TABLE dbo.Transactions
(
	TransactionId INT IDENTITY(1,1) PRIMARY KEY,
	TransactionType NVARCHAR(20) NOT NULL,
	Description NVARCHAR(200) NULL,
	CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),

	CONSTRAINT CK_Transactions_TransactionType
    CHECK (TransactionType IN (N'Deposit', N'Withdrawal', N'Transfer'))
);
