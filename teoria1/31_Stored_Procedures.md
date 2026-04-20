# Procedure archiviate SQL per SQL Server
# Che cosa è una stored procedure?
Una stored procedure è un codice SQL preparato che è possibile salvare, in modo che possa essere riutilizzato più volte.

Quindi, se hai una query SQL che scrivi più e più volte, salvala come stored procedure e poi chiamala per eseguirla.

È anche possibile passare parametri a una stored procedure, in modo che la stored procedure possa agire in base ai valori dei parametri passati.

# Sintassi della stored procedure
CREATE PROCEDURE procedure_name
AS
sql_statement
GO;

# Eseguire una stored procedure
EXEC procedure_name;

# Esempio di stored procedure
La seguente istruzione SQL crea una stored procedure denominata "SelectAllCustomers" che seleziona tutti i record dalla tabella "Clienti":

Esempio
CREATE PROCEDURE SelectAllCustomers
AS
SELECT * FROM Customers
GO;

Eseguire la stored procedure sopra come segue:
EXEC SelectAllCustomers;

# Stored procedure con un parametro
La seguente istruzione SQL crea una stored procedure che seleziona i clienti di una determinata città dalla tabella "Clienti":

Esempio
CREATE PROCEDURE SelectAllCustomers @City nvarchar(30)
AS
SELECT * FROM Customers WHERE City = @City
GO;

Eseguire la stored procedure sopra come segue:
EXEC SelectAllCustomers @City = 'London';

# Stored procedure con più parametri
Impostare più parametri è semplicissimo. Basta elencare ogni parametro e il tipo di dati, separandoli con una virgola, come mostrato di seguito.

La seguente istruzione SQL crea una stored procedure che seleziona i clienti di una determinata città con un determinato codice postale dalla tabella "Clienti":

Esempio
CREATE PROCEDURE SelectAllCustomers @City nvarchar(30), @PostalCode nvarchar(10)
AS
SELECT * FROM Customers WHERE City = @City AND PostalCode = @PostalCode
GO;

Eseguire la stored procedure sopra come segue:
EXEC SelectAllCustomers @City = 'London', @PostalCode = 'WA1 1DP';