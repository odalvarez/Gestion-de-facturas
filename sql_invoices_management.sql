CREATE DATABASE invoicesManagement;
GO

USE invoicesManagement;
GO

CREATE TABLE invoices (
    id INT IDENTITY PRIMARY KEY,
    invoiceName VARCHAR(255),
    invoiceNumber VARCHAR(255),
    invoiceExpiration DATE,
    invoiceStatus INT DEFAULT 1,
	invoiceTotal VARCHAR(255),
	invoiceDescription VARCHAR(500),
    createdAt DATETIME DEFAULT GETDATE(),
    updatedAt DATETIME DEFAULT GETDATE()
);
GO

CREATE INDEX idx_invoiceNumber ON invoices (invoiceNumber);
GO

CREATE PROCEDURE listInvoices (
    @id INT = NULL
)
AS
BEGIN
    SELECT
        *
    FROM
        invoices
    WHERE
        (@id IS NULL AND invoiceStatus != 0) OR (@id IS NOT NULL AND id = @id)
    ORDER BY
        id;
END;
GO

CREATE PROCEDURE checkInvoiceNumber (
	@invoiceNumber VARCHAR(255),
    @id INT = NULL 
)
AS
BEGIN
    SELECT
        count(*)
    FROM
        invoices
    WHERE
        invoiceNumber = @invoiceNumber
        AND (@id IS NULL OR id != @id)
		AND invoiceStatus != 0;
END
GO

CREATE PROCEDURE insertInvoices (
    @invoiceName VARCHAR(255),
    @invoiceNumber VARCHAR(255),
    @invoiceExpiration DATE,
	@invoiceTotal VARCHAR(255),
	@invoiceDescription VARCHAR(500)
)
AS
BEGIN
    INSERT INTO invoices (
        invoiceName,
        invoiceNumber,
        invoiceExpiration,
		invoiceTotal,
		invoiceDescription
    )
    VALUES (
        @invoiceName,
        @invoiceNumber,
        @invoiceExpiration,
		@invoiceTotal,
		@invoiceDescription
    );
END
GO

CREATE PROCEDURE editInvoices (
    @id INT,
    @invoiceName VARCHAR(255),
    @invoiceNumber VARCHAR(255),
    @invoiceExpiration DATE,
	@invoiceTotal VARCHAR(255),
	@invoiceDescription VARCHAR(500)
)
AS
BEGIN
    UPDATE invoices
    SET
        invoiceName = @invoiceName,
        invoiceNumber = @invoiceNumber,
        invoiceExpiration = @invoiceExpiration,
		invoiceTotal = @invoiceTotal,
		invoiceDescription = @invoiceDescription,
        updatedAt = GETDATE()
	WHERE
		id = @id;
END
GO

CREATE PROCEDURE updateDeletedInvoices (
    @id INT
)
AS
BEGIN
    UPDATE invoices
    SET
        invoiceStatus = 0
	WHERE 
		id = @id;
END
GO