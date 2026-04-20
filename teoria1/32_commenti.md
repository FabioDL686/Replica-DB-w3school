# Commenti SQL
I commenti vengono utilizzati per spiegare sezioni di istruzioni SQL o per impedirne l'esecuzione.

Nota: i commenti non sono supportati nei database di Microsoft Access!

# Commenti su una sola riga
I commenti su una sola riga iniziano con --.

Qualsiasi testo compreso tra -- e la fine della riga verrà ignorato (non verrà eseguito).

L'esempio seguente utilizza un commento di una sola riga come spiegazione:

-- Select all:
SELECT * FROM Customers;

L'esempio seguente utilizza un commento su una sola riga per ignorare la fine di una riga:

SELECT * FROM Customers -- WHERE City='Berlin';

L'esempio seguente utilizza un commento su una sola riga per ignorare un'istruzione:

-- SELECT * FROM Customers;
SELECT * FROM Products;

# Commenti multi-riga
I commenti su più righe iniziano /*e terminano con */.

Qualsiasi testo compreso tra /* e */ verrà ignorato.

L'esempio seguente utilizza un commento su più righe come spiegazione:

/*Select all the columns
of all the records
in the Customers table:*/
SELECT * FROM Customers;

L'esempio seguente utilizza un commento su più righe per ignorare numerose istruzioni:

/*SELECT * FROM Customers;
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Categories;*/
SELECT * FROM Suppliers;

Per ignorare solo una parte di un'istruzione, utilizzare anche il commento /* */.

L'esempio seguente utilizza un commento per ignorare parte di una riga:

SELECT CustomerName, /*City,*/ Country FROM Customers;

L'esempio seguente utilizza un commento per ignorare parte di un'istruzione:

SELECT * FROM Customers WHERE (CustomerName LIKE 'L%'
OR CustomerName LIKE 'R%' /*OR CustomerName LIKE 'S%'
OR CustomerName LIKE 'T%'*/ OR CustomerName LIKE 'W%')
AND Country='USA'
ORDER BY CustomerName;
