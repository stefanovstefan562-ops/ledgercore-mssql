USE LedgerCore
GO
CREATE TABLE dbo.LedgerEntries
(
	EntryId INT IDENTITY(1,1) PRIMARY KEY,
	TransactionId INT NOT NULL,
	AccountId INT NOT NULL,
	Amount DECIMAL(18,2) NOT NULL,

	CONSTRAINT FK_LedgerEntries_Transactions
		FOREIGN KEY (TransactionId) REFERENCES dbo.Transactions (TransactionId),
	CONSTRAINT FK_LedgerEntries_Accounts
		FOREIGN KEY (AccountId) REFERENCES dbo.Accounts (AccountId),
	CONSTRAINT CK_LedgerEntries_Amount
		CHECK (Amount <> 0)
);
