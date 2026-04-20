# La clausola SQL HAVING
La clausola HAVING è stata aggiunta a SQL perché la parola chiave WHERE non può essere utilizzata con funzioni di aggregazione.

# Sintassi HAVING
SELECT column_name(s)
FROM table_name
WHERE condition
GROUP BY column_name(s)
HAVING condition
ORDER BY column_name(s);

# Esempi di SQL HAVING
La seguente istruzione SQL elenca il numero di clienti in ciascun Paese. Includere solo i Paesi con più di 5 clienti:

Esempio
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
HAVING COUNT(CustomerID) > 5;

La seguente istruzione SQL elenca il numero di clienti in ciascun Paese, ordinato in ordine crescente (include solo i Paesi con più di 5 clienti):

Esempio
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
HAVING COUNT(CustomerID) > 5
ORDER BY COUNT(CustomerID) DESC;

# Altri esempi di HAVING
La seguente istruzione SQL elenca i dipendenti che hanno registrato più di 10 ordini:

Esempio
SELECT Employees.LastName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM (Orders
INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID)
GROUP BY LastName
HAVING COUNT(Orders.OrderID) > 10;

La seguente istruzione SQL indica se i dipendenti "Davolio" o "Fuller" hanno registrato più di 25 ordini:

Esempio
SELECT Employees.LastName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM Orders
INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID
WHERE LastName = 'Davolio' OR LastName = 'Fuller'
GROUP BY LastName
HAVING COUNT(Orders.OrderID) > 25;