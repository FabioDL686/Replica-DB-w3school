## L'istruzione SQL UPDATE
L'istruzione UPDATE viene utilizzata per modificare i record esistenti in una tabella.

## Sintassi UPDATE
UPDATE table_name
SET column1 = value1, column2 = value2, ...
WHERE condition;

Nota: fate attenzione quando aggiornate i record in una tabella! Notate la clausola WHERE nell'istruzione UPDATE. La clausola WHERE specifica quali record devono essere aggiornati. Se omettete la clausola WHERE, tutti i record nella tabella verranno aggiornati!

## UPDATE Table
La seguente istruzione SQL aggiorna il primo cliente (CustomerID = 1) con una nuova persona di contatto e una nuova città.

Esempio
UPDATE Customers
SET ContactName = 'Alfred Schmidt', City= 'Frankfurt'
WHERE CustomerID = 1;

## UPDATE record multipli
È la clausola WHERE che determina quanti record verranno aggiornati.

La seguente istruzione SQL aggiornerà ContactName in "Juan" per tutti i record in cui il paese è "Messico":

Esempio
UPDATE Customers
SET ContactName='Juan'
WHERE Country='Mexico';

## Attenzione agli aggiornamenti!
Fate attenzione quando aggiornate i record. Se omettete la clausola WHERE, TUTTI i record verranno aggiornati!

Esempio
UPDATE Customers
SET ContactName='Juan';

La selezione dalla tabella "Clienti" apparirà ora così:

CustomerID	CustomerName	            ContactName
1           Alfreds Futterkiste	        Juan
2	        Ana Trujillo Emparedados	Juan
3           Antonio Moreno              Juan
4           Around the Horn             Juan
5           Berglunds snabbköp          Juan
...