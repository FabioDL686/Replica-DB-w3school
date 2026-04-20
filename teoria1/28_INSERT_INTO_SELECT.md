# L'istruzione INSERT INTO SELECT
L'istruzione INSERT INTO SELECT copia i dati da una tabella e li inserisce in un'altra tabella.
L'istruzione INSERT INTO SELECT richiede che i tipi di dati nelle tabelle di origine e di destinazione corrispondano.

Nota: i record esistenti nella tabella di destinazione non saranno interessati.

# Sintassi INSERT INTO SELECT
Copia tutte le colonne da una tabella a un'altra tabella:

INSERT INTO table2
SELECT * FROM table1
WHERE condition;

Copia solo alcune colonne da una tabella a un'altra tabella:

INSERT INTO table2 (column1, column2, column3, ...)
SELECT column1, column2, column3, ...
FROM table1
WHERE condition;

# Esempi di SQL INSERT INTO SELECT
Esempio
Copia "Fornitori" in "Clienti" (le colonne che non sono riempite con dati conterranno NULL):

INSERT INTO Customers (CustomerName, City, Country)
SELECT SupplierName, City, Country FROM Suppliers;

Esempio
Copia "Fornitori" in "Clienti" (compila tutte le colonne):

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
SELECT SupplierName, ContactName, Address, City, PostalCode, Country FROM Suppliers;

Esempio
Copiare solo i fornitori tedeschi in "Clienti":

INSERT INTO Customers (CustomerName, City, Country)
SELECT SupplierName, City, Country FROM Suppliers
WHERE Country='Germany';