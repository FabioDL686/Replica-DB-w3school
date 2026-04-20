## La clausola SQL WHERE
La WHEREclausola viene utilizzata per filtrare i record.

Viene utilizzato per estrarre solo i record che soddisfano una condizione specificata.

Esempio
Seleziona tutti i clienti dal Messico:

SELECT * FROM Customers
WHERE Country='Mexico';

## Sintassi
SELECT column1, column2, ...
FROM table_name
WHERE condition;

Nota: la clausola WHERE non è utilizzata solo nelle istruzioni SELECT, ma anche in UPDATE, DELETE, ecc.

## Campi di testo vs. campi numerici
SQL richiede che i valori di testo siano racchiusi tra virgolette singole (la maggior parte dei sistemi di database consente anche le virgolette doppie). Tuttavia, i campi numerici non devono essere racchiusi tra virgolette:

Esempio
SELECT * FROM Customers
WHERE CustomerID=1;

## Operatori nella clausola WHERE
Per filtrare la ricerca è possibile utilizzare operatori diversi dall'operatore =.

Esempio
Seleziona tutti i clienti con un CustomerID maggiore di 80:

SELECT * FROM Customers
WHERE CustomerID > 80;

Nella clausola WHERE possono essere utilizzati i seguenti operatori:

Operator	Description
=	        Uguale	
>	        Maggiore di 	
<	        Minore di	
>=	        Maggiore o uguale di
<=	        Minore o uguale di	
!=	        Diverso	
BETWEEN	    Tra un certo intervallo
LIKE	    Cerca un pattern	
IN	        Per specificare più valori possibili per una colonna