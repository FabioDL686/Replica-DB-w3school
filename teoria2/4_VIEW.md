# Istruzione CREATE VIEW
In SQL, una vista è una tabella virtuale basata sul set di risultati di un'istruzione SQL.
Una vista contiene righe e colonne, proprio come una tabella reale. I campi in una vista provengono da una o più tabelle reali nel database.
È possibile aggiungere istruzioni e funzioni SQL a una vista e presentare i dati come se provenissero da un'unica tabella.
Con l'istruzione CREATE VIEW viene creata una vista. 

# Sintassi CREATE VIEW
CREATE VIEW view_name AS
SELECT column1, column2, ...
FROM table_name
WHERE condition;

Nota: una vista mostra sempre dati aggiornati! Il motore del database ricrea la vista ogni volta che un utente la interroga.

# Esempi di SQL CREATE VIEW
Il seguente codice SQL crea una vista che mostra tutti i clienti del Brasile:

CREATE VIEW [Brazil Customers] AS
SELECT CustomerName, ContactName
FROM Customers
WHERE Country = 'Brazil';

Possiamo interrogare la vista sopra come segue:

SELECT * FROM [Brazil Customers];

Il seguente codice SQL crea una vista che seleziona tutti i prodotti nella tabella "Prodotti" con un prezzo superiore al prezzo medio:

CREATE VIEW [Products Above Average Price] AS
SELECT ProductName, Price
FROM Products
WHERE Price > (SELECT AVG(Price) FROM Products);

Possiamo interrogare la vista sopra come segue:

SELECT * FROM [Products Above Average Price];

# Aggiornamento di una vista
È possibile aggiornare una vista con l'istruzione CREATE OR REPLACE VIEW.

# Sintassi SQL CREATE OR REPLACE VIEW

CREATE OR REPLACE VIEW view_name AS
SELECT column1, column2, ...
FROM table_name
WHERE condition;

Il seguente codice SQL aggiunge la colonna "Città" alla vista "Clienti brasiliani":

CREATE OR REPLACE VIEW [Brazil Customers] AS
SELECT CustomerName, ContactName, City
FROM Customers
WHERE Country = 'Brazil';

# Eliminazione di una vista
Con l'istruzione DROP VIEW viene eliminata una vista.

# Sintassi SQL DROP VIEW

DROP VIEW view_name;

Il seguente codice SQL elimina la vista "Clienti brasiliani":

DROP VIEW [Brazil Customers];