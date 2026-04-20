## L'operatore SQL OR
La clausola WHERE può contenere uno o più operatori OR.

L' operatore OR viene utilizzato per filtrare i record in base a più di una condizione, ad esempio se si desidera restituire tutti i clienti dalla Germania ma anche quelli dalla Spagna:

Esempio
Seleziona tutti i clienti provenienti da Germania o Spagna:

SELECT *
FROM Customers
WHERE Country = 'Germany' OR Country = 'Spain';

## Sintassi
SELECT column1, column2, ...
FROM table_name
WHERE condition1 OR condition2 OR condition3 ...;

## OR contro AND
L'operatore OR visualizza un record se una qualsiasi delle condizioni è VERA.

L'operatore AND visualizza un record se tutte le condizioni sono VERE.

## Almeno una condizione deve essere vera
La seguente istruzione SQL seleziona tutti i campi da Clienti in cui City è "Berlino", CustomerName inizia con la lettera "G" o Country è "Norvegia":

Esempio
SELECT * FROM Customers
WHERE City = 'Berlin' OR CustomerName LIKE 'G%' OR Country = 'Norway';

## Combinazione di AND e OR
È possibile combinare gli operatori AND e OR. Assicurandosi di usare le parentesi per ottenere il risultato corretto.

Esempio
Seleziona tutti i clienti spagnoli il cui nome inizia con "G" o "R":

SELECT * FROM Customers
WHERE Country = 'Spain' AND (CustomerName LIKE 'G%' OR CustomerName LIKE 'R%');

Senza parentesi, l'istruzione select restituirà tutti i clienti della Spagna il cui nome inizia con la lettera "G", più tutti i clienti il ​​cui nome inizia con la lettera "R", indipendentemente dal valore del paese:

Esempio
Seleziona tutti i clienti che:
provengono dalla Spagna e il cui nome inizia con la lettera "G" oppure
inizia con la lettera "R":

SELECT * FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%' OR CustomerName LIKE 'R%';