# L'operatore SQL EXISTS
L'operatore EXISTS viene utilizzato per verificare l'esistenza di un record in una sottoquery.
L'operatore EXISTS restituisce TRUE se la sottoquery restituisce uno o più record.

# Sintassi EXISTS
SELECT column_name(s)
FROM table_name
WHERE EXISTS
(SELECT column_name FROM table_name WHERE condition);

# Esempi di SQL EXISTS
La seguente istruzione SQL restituisce TRUE ed elenca i fornitori con un prezzo del prodotto inferiore a 20:

Esempio
SELECT SupplierName
FROM Suppliers
WHERE EXISTS (SELECT ProductName FROM Products WHERE Products.SupplierID = Suppliers.supplierID AND Price < 20);

La seguente istruzione SQL restituisce TRUE ed elenca i fornitori con un prezzo del prodotto pari a 22:

Esempio
SELECT SupplierName
FROM Suppliers
WHERE EXISTS (SELECT ProductName FROM Products WHERE Products.SupplierID = Suppliers.supplierID AND Price = 22);