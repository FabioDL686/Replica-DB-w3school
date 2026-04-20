## L'operatore NOT
L'operatore NOT viene utilizzato in combinazione con altri operatori per dare il risultato opposto, detto anche risultato negativo.

Esempio
Seleziona solo i clienti che NON provengono dalla Spagna:

SELECT * FROM Customers
WHERE NOT Country = 'Spain';

Nell'esempio precedente, l'operatore NOT viene utilizzato in combinazione con l'operatore =, ma può essere utilizzato in combinazione con altri operatori di confronto e/o logici. Vedere gli esempi seguenti.

## Sintassi
SELECT column1, column2, ...
FROM table_name
WHERE NOT condition;

## NOT LIKE
Esempio
Seleziona i clienti che non iniziano con la lettera 'A':

SELECT * FROM Customers
WHERE CustomerName NOT LIKE 'A%';

## NOT BETWEEN
Esempio
Seleziona i clienti con un customerID non compreso tra 10 e 60:

SELECT * FROM Customers
WHERE CustomerID NOT BETWEEN 10 AND 60;

## NOT IN
Esempio
Clienti selezionati che non provengono da Parigi o Londra:

SELECT * FROM Customers
WHERE City NOT IN ('Paris', 'London');

## NOT >
Esempio
Seleziona i clienti con un CustomerId non superiore a 50:

SELECT * FROM Customers
WHERE NOT CustomerID > 50;

## NOT <
Esempio
Seleziona i clienti con un CustomerID non inferiore a 50:

SELECT * FROM Customers
WHERE NOT CustomerId < 50;