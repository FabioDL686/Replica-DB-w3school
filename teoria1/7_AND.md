## L'operatore SQL AND
La clausola WHERE può contenere uno o più operatori AND.

L' operatore AND viene utilizzato per filtrare i record in base a più di una condizione, ad esempio se si desidera restituire tutti i clienti dalla Spagna che iniziano con la lettera 'G':

Esempio
Seleziona tutti i clienti dalla Spagna che iniziano con la lettera 'G':
SELECT *
FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%';

## Sintassi
SELECT column1, column2, ...
FROM table_name
WHERE condition1 AND condition2 AND condition3 ...;

## AND contro OR
L' operatore AND visualizza un record se tutte le condizioni sono VERE.

L' operatore OR visualizza un record se una qualsiasi delle condizioni è VERA.

## Tutte le condizioni devono essere vere
La seguente istruzione SQL seleziona tutti i campi in Customers cui Country è "Brasile" AND City è "Rio de Janeiro" AND CustomerID è maggiore di 50:

Esempio
SELECT * FROM Customers
WHERE Country = 'Brazil'
AND City = 'Rio de Janeiro'
AND CustomerID > 50;

## Combinazione di AND e OR
È possibile combinare gli operatori AND e OR. Assicurandoci di usare le parentesi per ottenere il risultato corretto.

Esempio
Seleziona tutti i clienti spagnoli il cui nome inizia con "G" o "R":

SELECT * FROM Customers
WHERE Country = 'Spain' AND (CustomerName LIKE 'G%' OR CustomerName LIKE 'R%');

Senza parentesi, l'istruzione select restituirà tutti i clienti della Spagna il cui nome inizia con la lettera "G", più tutti i clienti il ​​cui nome inizia con la lettera "R", indipendentemente dal valore del paese:

Esempio
Seleziona tutti i clienti che:
provengono dalla Spagna e il cui nome inizia con la lettera "G" oppure
inizia con la lettera "R" (ma senza tenere conto se provengono o meno dalla Spagna):

SELECT * FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%' OR CustomerName LIKE 'R%';