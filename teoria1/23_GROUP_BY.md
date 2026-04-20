# GROUP BY
L'istruzione GROUP BY raggruppa le righe che hanno gli stessi valori in righe di riepilogo, ad esempio "trova il numero di clienti in ogni paese".

L'istruzione GROUP BY viene spesso utilizzata con funzioni di aggregazione ( COUNT(), MAX(), MIN(), SUM(), AVG()) per raggruppare il set di risultati in base a una o più colonne.

# Sintassi GROUP BY
SELECT column_name(s)
FROM table_name
WHERE condition
GROUP BY column_name(s)
ORDER BY column_name(s);

# Esempi di GROUP BY
La seguente istruzione SQL elenca il numero di clienti in ciascun Paese:

Esempio
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country;

La seguente istruzione SQL elenca il numero di clienti in ciascun Paese, ordinati in ordine decrescente:

Esempio
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
ORDER BY COUNT(CustomerID) DESC;

# Esempio di GROUP BY con JOIN
La seguente istruzione SQL elenca il numero di ordini inviati da ciascun spedizioniere:

Esempio
SELECT Shippers.ShipperName, COUNT(Orders.OrderID) AS NumberOfOrders FROM Orders
LEFT JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID
GROUP BY ShipperName;