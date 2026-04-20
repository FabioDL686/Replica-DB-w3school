## Clausola SQL TOP, LIMIT, FETCH FIRST o ROWNUM

## La clausola SELECT TOP
La SELECT TOP viene utilizzata per specificare il numero di record da restituire.

La SELECT TOP è utile su tabelle di grandi dimensioni con migliaia di record. Restituire un numero elevato di record può influire sulle prestazioni.

Esempio
Selezionare solo i primi 3 record della tabella Clienti:

SELECT TOP 3 * FROM Customers;

### Nota: 
non tutti i sistemi di database supportano la SELECT TOP. MySQL supporta la clausola LIMIT per selezionare un numero limitato di record, mentre Oracle utilizza FETCH FIRST  e n ROWS ONLY ROWNUM.

- Sintassi Oracle precedente:
SELECT column_name(s)
FROM table_name
WHERE ROWNUM <= number;

- Sintassi Oracle precedente (con ORDER BY):
SELECT *
FROM (SELECT column_name(s) FROM table_name ORDER BY column_name(s))
WHERE ROWNUM <= number;

# Sintassi di Oracle 12:
SELECT column_name(s)
FROM table_name
ORDER BY column_name(s)
FETCH FIRST number ROWS ONLY;

# FETCH FIRST (PRENDI PRIMA)
La seguente istruzione SQL mostra l'esempio equivalente per Oracle:

Esempio
Selezionare i primi 3 record della tabella Clienti:

SELECT * FROM Customers
FETCH FIRST 3 ROWS ONLY;

# FETCH FIRST n PERCENT 
La seguente istruzione SQL seleziona il primo 50% dei record dalla tabella "Clienti" equivalente per Oracle:

Esempio
SELECT * FROM Customers
FETCH FIRST 50 PERCENT ROWS ONLY;

# AGGIUNGI UNA CLAUSOLA WHERE
La seguente istruzione SQL seleziona i primi tre record dalla tabella "Clienti", dove il paese è "Germania" equivalente per Oracle:

Esempio
SELECT * FROM Customers
WHERE Country='Germany'
FETCH FIRST 3 ROWS ONLY;

# AGGIUNGI la parola chiave ORDER BY
Aggiungi la ORDER BY quando vuoi ordinare il risultato e restituisci i primi 3 record del risultato ordinato.

Per SQL Server e MS Access:

Esempio
Ordina il risultato in ordine alfabetico inverso per CustomerName e restituisci i primi 3 record:

SELECT TOP 3 * FROM Customers
ORDER BY CustomerName DESC;
La seguente istruzione SQL mostra l'esempio equivalente per MySQL:

Esempio
SELECT * FROM Customers
ORDER BY CustomerName DESC
LIMIT 3;
La seguente istruzione SQL mostra l'esempio equivalente per Oracle:

Esempio
SELECT * FROM Customers
ORDER BY CustomerName DESC
FETCH FIRST 3 ROWS ONLY;
