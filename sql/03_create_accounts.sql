USE LedgerCore
GO
CREATE TABLE dbo.Accounts
(
	AccountId INT IDENTITY(1,1) PRIMARY KEY,
	CustomerId INT NOT NULL,
	AccountType NVARCHAR(20) NOT NULL,
	Currency CHAR(3) NOT NULL,
	OpenedOn DATE NOT NULL,

 CONSTRAINT FK_Accounts_Customers
 FOREIGN KEY (CustomerId) REFERENCES dbo.Customers (CustomerId),

 CONSTRAINT CK_Accounts_AccountType
        CHECK (AccountType IN (N'Checking', N'Savings')),

CONSTRAINT CK_Accounts_Currency
		CHECK(Currency = 'EUR')
);
GO