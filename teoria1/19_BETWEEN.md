# L'operatore BETWEEN
L'operatore BETWEEN seleziona i valori all'interno di un intervallo specificato. I valori possono essere numeri, testo o date.

L'operatore BETWEEN è inclusivo: sono inclusi i valori iniziale e finale. 

Esempio
Seleziona tutti i prodotti con un prezzo compreso tra 10 e 20:

SELECT * FROM Products
WHERE Price BETWEEN 10 AND 20;

# Sintassi
SELECT column_name(s)
FROM table_name
WHERE column_name BETWEEN value1 AND value2;

# NOT BETWEEN 
Per visualizzare i prodotti al di fuori dell'intervallo dell'esempio precedente, utilizzare NOT BETWEEN:

Esempio
SELECT * FROM Products
WHERE Price NOT BETWEEN 10 AND 20;

# BETWEEN con IN
La seguente istruzione SQL seleziona tutti i prodotti con un prezzo compreso tra 10 e 20. Inoltre, CategoryID deve essere 1, 2 o 3:

Esempio
SELECT * FROM Products
WHERE Price BETWEEN 10 AND 20
AND CategoryID IN (1,2,3);

# BETWEEN con valori di testo
La seguente istruzione SQL seleziona tutti i prodotti con un ProductName in ordine alfabetico tra Carnarvon Tigers e Mozzarella di Giovanni:

Esempio
SELECT * FROM Products
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;

La seguente istruzione SQL seleziona tutti i prodotti con un ProductName compreso tra Carnarvon Tigers e Chef Anton's Cajun Seasoning:

Esempio
SELECT * FROM Products
WHERE ProductName BETWEEN "Carnarvon Tigers" AND "Chef Anton's Cajun Seasoning"
ORDER BY ProductName;

# NOT BETWEEN con valori di testo
La seguente istruzione seleziona tutti i prodotti con un ProductName non compreso tra Carnarvon Tigers e Mozzarella di Giovanni:

Esempio
SELECT * FROM Products
WHERE ProductName NOT BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;

# BETWEEN con le date
La seguente istruzione seleziona tutti gli ordini con una OrderDate compresa tra '01-luglio-1996' e '31-luglio-1996':

Esempio
SELECT * FROM Orders
WHERE OrderDate BETWEEN DATE '1996-07-01' AND DATE '1996-07-31'

WHERE OrderDate BETWEEN '1996-07-01' AND '1996-07-31';