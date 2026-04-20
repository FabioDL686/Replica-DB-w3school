## L'istruzione SQL SELECT DISTINCT
L' istruzione SELECT DISTINCT viene utilizzata per restituire solo valori distinti (diversi).

Esempio
Seleziona tutti i diversi paesi dalla tabella "Clienti":

SELECT DISTINCT Country FROM Customers;

All'interno di una tabella, una colonna contiene spesso molti valori duplicati; a volte si desidera elencare solo i valori diversi (distinti).

## Sintassi
SELECT DISTINCT column1, column2, ...
FROM table_name;

## Esempio SELECT senza DISTINCT
Se si omette la parola chiave DISTINCT, l'istruzione SQL restituisce il valore "Paese" da tutti i record della tabella "Clienti":

Esempio
SELECT Country FROM Customers;

## Conteggio distinto
Utilizzando la parola chiave DISTINCT in una funzione chiamata COUNT, possiamo restituire il numero di paesi diversi.

Esempio
SELECT COUNT(DISTINCT Country) FROM Customers;