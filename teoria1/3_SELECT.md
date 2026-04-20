## L'istruzione SQL SELECT
L'istruzione SELECT viene utilizzata per selezionare dati da un database.

Esempio
Restituisci i dati dalla tabella Clienti:

SELECT CustomerName, City FROM Customers;

## Sintassi
SELECT column1, column2, ...
FROM table_name;

Qui, colonna1, colonna2, ... sono i nomi dei campi della tabella da cui si desidera selezionare i dati.
table_name rappresenta il nome della tabella da cui si desidera selezionare i dati.

## Seleziona TUTTE le colonne
Se si desidera restituire tutte le colonne, senza specificare il nome di ogni colonna, è possibile utilizzare la sintassi SELECT *:

Esempio
Restituisce tutte le colonne della tabella Clienti:

SELECT * FROM Customers;