## L'istruzione SQL INSERT INTO
L'istruzione INSERT INTO viene utilizzata per inserire nuovi record in una tabella.

## INSERT INTO Sintassi
È possibile scrivere l'INSERT INTO in due modi:

1. Specificare sia i nomi delle colonne sia i valori da inserire:

INSERT INTO table_name (column1, column2, column3, ...)
VALUES (value1, value2, value3, ...);

2. Se si aggiungono valori per tutte le colonne della tabella, non è necessario specificare i nomi delle colonne nella query SQL. Tuttavia, assicurarsi che l'ordine dei valori sia lo stesso delle colonne della tabella. In questo caso, la sintassi INSERT INTO sarebbe la seguente:

INSERT INTO table_name
VALUES (value1, value2, value3, ...);

## INSERT INTO Esempio
La seguente istruzione SQL inserisce un nuovo record nella tabella "Clienti":

Esempio
INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Cardinal', 'Tom B. Erichsen', 'Skagen 21', 'Stavanger', '4006', 'Norway');

Hai notato che non abbiamo inserito alcun numero nel campo CustomerID?
La colonna CustomerID è un campo ad incremento automatico e verrà generata automaticamente quando un nuovo record viene inserito nella tabella.

## Inserisci dati solo nelle colonne specificate
È anche possibile inserire dati solo in colonne specifiche.

La seguente istruzione SQL inserirà un nuovo record, ma inserirà i dati solo nelle colonne "CustomerName", "City" e "Country" (CustomerID verrà aggiornato automaticamente), e nelle colonne in cui non inseriamo dei valori verrà inserito in automatico il valore NULL:

Esempio
INSERT INTO Customers (CustomerName, City, Country)
VALUES ('Cardinal', 'Stavanger', 'Norway');

## Inserisci più righe
È anche possibile inserire più righe in un'unica istruzione.

Per inserire più righe di dati, utilizziamo la stessa istruzione INSERT INTO, ma con più valori:

*IMPORTANTE: DA RICORDARE*
*IN ORACLE SE SI AGGIUNGONO VALORI PER TUTTE LE COLONNE DELLA TABELLA, BISOGNA SEMPRE INSERIRE I NOMI DELLE COLONNE, NON SI POSSONO OMETTERE*

Esempio (per Oracle):

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Cardinal', 'Tom B. Erichsen', 'Skagen 21', 'Stavanger', '4006', 'Norway');

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Greasy Burger', 'Per Olsen', 'Gateveien 15', 'Sandnes', '4306', 'Norway');

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country) 
VALUES ('Tasty Tee', 'Finn Egan', 'Streetroad 19B', 'Liverpool', 'L1 0AA', 'UK');

Oppure su Oracle si può anche usare l'istruzione INSERT ALL, in questo modo:

INSERT ALL
    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (997, 'The Golden Goose', 'Hans Müller', 'Hauptstraße 12', 'Berlin', '10115', 'Germany')

    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (998, 'Ocean Breeze', 'Elena Rossi', 'Via Roma 45', 'Napoli', '80121', 'Italy')

    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (999, 'Rustic Roast', 'James Smith', 'High Street 8', 'Manchester', 'M1 4BT', 'UK')
SELECT * FROM dual;


Assicurati di separare ogni insieme di valori con una virgola ,.

## NOTA
In Oracle la INSERT ALL di più VALUES in contemporanea su tabelle con campi in autoincremento può generare conflitti di unicità. Se non si vogliono usare insert singole, la soluzione è forzare l'ID manualmente all'interno della INSERT ALL. E alla fine di ogni INSERT bisogna aggiungere il COMMIT; o le modifiche non verranno salvate realmente.