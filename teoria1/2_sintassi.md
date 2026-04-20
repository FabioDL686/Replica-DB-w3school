## Istruzioni SQL
La maggior parte delle azioni da eseguire su un database vengono eseguite tramite istruzioni SQL.
Le istruzioni SQL sono costituite da parole chiave facili da comprendere.
La seguente istruzione SQL restituisce tutti i record da una tabella denominata "Clienti":

Esempio
Seleziona tutti i record dalla tabella Clienti:

SELECT * FROM Customers;

## Tabelle del database
Un database contiene solitamente una o più tabelle. Ogni tabella è identificata da un nome (ad esempio "Clienti" o "Ordini") e contiene record (righe) con dati.

Di seguito è riportata una selezione dalla tabella Clienti utilizzata negli esempi:

CustomerID	CustomerName	ContactName	    Address	        City	    PostalCode	    Country
1           Alfreds..       Maria..         Obere..         Berlin      12209           Germany
2           Ana ..          Ana..           Avda..          México      05021           Mexico
3           Antonio..       Antonio..       Mataderos..     México      05023           Mexico
...

La tabella soprastante contiene tre record (uno per ogni cliente) e sette colonne (CustomerID, CustomerName, ContactName, Address, City, PostalCode e Country).

## Bisogna tenere presente che:
Le parole chiave SQL NON sono sensibili alle maiuscole e alle minuscole: select è lo stesso di SELECT.

## Punto e virgola dopo le istruzioni SQL?
Alcuni sistemi di database richiedono un punto e virgola alla fine di ogni istruzione SQL.
Il punto e virgola è il metodo standard per separare ogni istruzione SQL nei sistemi di database che consentono l'esecuzione di più istruzioni SQL nella stessa chiamata al server.

## Alcuni dei comandi SQL più importanti
SELECT- estrae dati da un database
UPDATE- aggiorna i dati in un database
DELETE- elimina i dati da un database
INSERT INTO- inserisce nuovi dati in un database
CREATE DATABASE- crea un nuovo database
ALTER DATABASE- modifica un database
CREATE TABLE- crea una nuova tabella
ALTER TABLE- modifica una tabella
DROP TABLE- elimina una tabella
CREATE INDEX- crea un indice (chiave di ricerca)
DROP INDEX- elimina un indice

