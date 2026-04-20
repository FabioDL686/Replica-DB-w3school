-- query relative a 1_introduzione
SELECT * FROM Categories;

SELECT * FROM Customers;

SELECT * FROM Employees;

SELECT * FROM Order_Details;

SELECT * FROM Orders;

SELECT * FROM Products;

SELECT * FROM Shippers;

SELECT * FROM Suppliers;


-- ===========================
-- query relative a 2_sintassi

-- Quale istruzione SQL viene utilizzata per selezionare tutti i record da una tabella denominata "Clienti"?
SELECT * FROM Customers;

-- Cos'è una tabella in un database?
-- Un insieme strutturato di dati organizzati in righe e colonne

-- Le parole chiave SQL sono sensibili alle maiuscole/minuscole?
-- No, non fanno distinzione tra maiuscole e minuscole.

-- Perché si usa il punto e virgola alla fine delle istruzioni SQL?
-- Per separare più istruzioni SQL


-- =========================
-- query relative a 3_SELECT
SELECT CustomerName, City FROM Customers;

SELECT * FROM Customers;

-- Qual è lo scopo dell'istruzione SQL SELECT?
-- Per selezionare i dati da un database

-- Scrivi un'istruzione che selezioni la colonna City dalla tabella Customers.
SELECT City FROM Customers;

-- Come selezioneresti le colonne "CustomerName" e "City" da una tabella denominata "Clienti"?
SELECT CustomerName, City FROM Customers;

-- Scrivi la sintassi corretta per selezionare tutte le colonne da una tabella denominata "Clienti"
SELECT * FROM Customers;


-- ==================================
-- query relative a 4_SELECT_DISTINCT
SELECT DISTINCT Country FROM Customers;

SELECT Country FROM Customers;

SELECT COUNT(DISTINCT Country) FROM Customers;

-- Quale delle seguenti istruzioni SQL restituirebbe un elenco di tutti i paesi univoci da una tabella denominata "Clienti"?
SELECT DISTINCT Country FROM Customers;

-- Seleziona tutti i valori diversi dalla colonna Country nella tabella Customers.
SELECT DISTINCT Country FROM Customers;

-- Quale sarebbe il risultato dell'omissione della parola chiave DISTINCT in un'istruzione come SELECT DISTINCT Country FROM Customers;?
-- Restituirebbe tutti i valori nella colonna Paese, compresi i valori duplicati.

-- Cosa fa la seguente istruzione SQL?
SELECT COUNT(DISTINCT Country) FROM Customers;
-- Restituisce il numero di paesi diversi nella tabella Clienti

-- In quale scenario useresti più probabilmente la parola chiave DISTINCT?
-- Per restituire valori univoci da una colonna che contiene duplicati


-- ========================
-- query relative a 5_WHERE
SELECT * FROM Customers
WHERE Country='Mexico';

SELECT * FROM Customers
WHERE CustomerID = 1;

SELECT * FROM Customers
WHERE CustomerID > 80;

-- Qual è lo scopo della clausola WHERE?
-- Per filtrare i record che soddisfano una condizione specificata

-- Quale delle seguenti istruzioni SQL restituirebbe tutti i clienti provenienti dal "Messico"?
SELECT * FROM Customers 
WHERE Country='Mexico';

-- Seleziona tutti i record in cui la colonna City ha il valore "Berlino".
SELECT * FROM Customers
WHERE City = 'Berlin';

-- Seleziona tutti i record in cui la colonna CustomerID ha il valore 32.
SELECT * FROM Customers
WHERE CustomerID = 32;

-- Come devono essere racchiusi i valori di testo nella clausola WHERE?
-- Con virgolette singole

-- Seleziona tutti i clienti con un CustomerID maggiore di 50.
SELECT * FROM Customers
WHERE CustomerID > 50;


-- ===========================
-- query relative a 6_ORDER_BY
SELECT * FROM Products
ORDER BY Price;

SELECT * FROM Products
ORDER BY Price DESC;

SELECT * FROM Products
ORDER BY ProductName;

SELECT * FROM Products
ORDER BY ProductName DESC;

SELECT * FROM Customers
ORDER BY Country, CustomerName;

SELECT * FROM Customers
ORDER BY Country ASC, CustomerName DESC;

-- Qual è lo scopo della parola chiave ORDER BY?
-- Per ordinare i record in ordine crescente o decrescente

-- Quale istruzione SQL ordina i prodotti dal prezzo più alto a quello più basso?
SELECT * FROM Products 
ORDER BY Price DESC;

-- Seleziona tutti i record dalla tabella Customers, ordina il risultato in ordine alfabetico per colonna City.
SELECT * FROM Customers
ORDER BY City;

-- Seleziona tutti i record dalla tabella Customers, ordina il risultato in ordine alfabetico inverso per colonna City.
SELECT * FROM Customers
ORDER BY City DESC;

-- Seleziona tutti i record dalla tabella Customers, ordina il risultato in ordine alfabetico, prima per colonna Country, poi per colonna City.
SELECT * FROM Customers
ORDER BY Country, City;

-- Nella clausola ORDER BY, qual è l'ordine di ordinamento predefinito se ASC o DESC non è specificato?
-- Ascendente


-- ======================
-- query relative a 7_AND
SELECT *
FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%';

SELECT * FROM Customers
WHERE Country = 'Brazil'
AND City = 'Rio de Janeiro'
AND CustomerID > 50;

SELECT * FROM Customers
WHERE Country = 'Spain' AND (CustomerName LIKE 'G%' OR CustomerName LIKE 'R%');

SELECT * FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%' OR CustomerName LIKE 'R%';

-- Vero o falso: l'operatore AND viene utilizzato per filtrare i record in base a più di una condizione.
-- Vero

-- Cosa restituirà questa query SQL?
SELECT * FROM Customers
WHERE Country = 'Spain'
AND CustomerName LIKE 'G%';
-- Tutti i clienti dalla Spagna i cui nomi iniziano con 'G'

-- Quale risultato restituirà questa query?
SELECT * FROM Customers
WHERE Country = 'Germany'
AND City = 'Berlin' AND PostalCode > 12000;
-- Clienti dalla Germania a Berlino con un codice postale superiore a 12000

-- Seleziona tutti i record in cui la colonna City ha il valore 'Berlino' e la colonna PostalCode ha il valore 12209.
SELECT * FROM Customers
WHERE City = 'Berlin'AND PostalCode = 12209;

-- Vero o falso: non è possibile combinare gli operatori AND e OR.
-- Falso


-- =====================
-- query relative a 8_OR
SELECT *
FROM Customers
WHERE Country = 'Germany' OR Country = 'Spain';

SELECT * FROM Customers
WHERE City = 'Berlin' OR CustomerName LIKE 'G%' OR Country = 'Norway';

SELECT * FROM Customers
WHERE Country = 'Spain' AND (CustomerName LIKE 'G%' OR CustomerName LIKE 'R%');

SELECT * FROM Customers
WHERE Country = 'Spain' AND CustomerName LIKE 'G%' OR CustomerName LIKE 'R%';

-- Qual è lo scopo principale dell'operatore OR?
-- Per filtrare i record in base a più condizioni in cui almeno una condizione è vera

-- Seleziona tutti i record in cui la colonna City ha il valore 'Berlino' OPPURE 'Londra'.
SELECT * FROM Customers
WHERE City = 'Berlin' OR City = 'London';

-- Quale query SQL selezionerebbe tutti i clienti dalla Germania o dalla Spagna?
SELECT * FROM Customers
WHERE Country = 'Germany' OR Country = 'Spain';

-- Cosa restituirà la seguente query SQL?
SELECT * FROM Customers
WHERE City = 'Berlin' OR Country = 'Norway';
-- Tutti i clienti provenienti da Berlino o dalla Norvegia

-- Quale query SQL selezionerebbe tutti i clienti spagnoli i cui nomi iniziano con 'G' o 'R'?
SELECT * FROM Customers
WHERE Country = 'Spain' AND (CustomerName LIKE 'G%' OR CustomerName LIKE 'R%');


-- ======================
-- query relative a 9_NOT
SELECT * FROM Customers
WHERE NOT Country = 'Spain';

SELECT * FROM Customers
WHERE CustomerName NOT LIKE 'A%';

SELECT * FROM Customers
WHERE CustomerID NOT BETWEEN 10 AND 60;

SELECT * FROM Customers
WHERE City NOT IN ('Paris', 'London');

SELECT * FROM Customers
WHERE NOT CustomerID > 50;

SELECT * FROM Customers
WHERE NOT CustomerId < 50;

-- Qual è lo scopo principale dell'operatore NOT?
-- Per filtrare i record che non corrispondono a una condizione specificata

-- Utilizzare la parola chiave NOT per selezionare tutti i record in cui City NON è "Berlino".
SELECT * FROM Customers
WHERE NOT City = 'Berlin';

-- Quale query SQL selezionerebbe tutti i clienti che NON provengono dalla "Spagna"?
SELECT * FROM Customers 
WHERE NOT Country = 'Spain';

-- Seleziona le affermazioni corrette per restituire tutti i clienti i cui nomi NON iniziano con la lettera "A":
SELECT * FROM Customers
WHERE CustomerName NOT LIKE 'A%';

-- Quale istruzione SQL selezionerebbe tutti i clienti il ​​cui CustomerID NON è compreso tra 10 e 50?
SELECT * FROM Customers
WHERE CustomerID NOT BETWEEN 10 AND 50;

-- Quale query selezionerà i clienti che NON si trovano a "Parigi" o "Londra"?
SELECT * FROM Customers 
WHERE City NOT IN ('Paris', 'London');


-- ===============================
-- query relative a 10_INSERT_INTO
-- invece di COMMIT si può usare ROLLBACK se non si vogliono rendere le modifiche permanenti
INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Cardinal', 'Tom B. Erichsen', 'Skagen 21', 'Stavanger', '4006', 'Norway');
COMMIT;

INSERT INTO Customers (CustomerName, City, Country)
VALUES ('Cardinal', 'Stavanger', 'Norway');
COMMIT;

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Cardinal', 'Tom B. Erichsen', 'Skagen 21', 'Stavanger', '4006', 'Norway');
COMMIT;
INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
VALUES ('Greasy Burger', 'Per Olsen', 'Gateveien 15', 'Sandnes', '4306', 'Norway');
COMMIT;
INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country) 
VALUES ('Tasty Tee', 'Finn Egan', 'Streetroad 19B', 'Liverpool', 'L1 0AA', 'UK');
COMMIT;

INSERT ALL
    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (997, 'The Golden Goose', 'Hans Müller', 'Hauptstraße 12', 'Berlin', '10115', 'Germany')
    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (998, 'Ocean Breeze', 'Elena Rossi', 'Via Roma 45', 'Napoli', '80121', 'Italy')
    INTO Customers (CustomerID, CustomerName, ContactName, Address, City, PostalCode, Country)
    VALUES (999, 'Rustic Roast', 'James Smith', 'High Street 8', 'Manchester', 'M1 4BT', 'UK')
SELECT * FROM dual;
COMMIT;

-- Verificare il vincolo:
-- Per capire esattamente quale colonna sta bloccando l'inserimento, si può lanciare questa query 
-- per vedere a quale campo corrisponde quel codice errore (SYS_C008261):
SELECT column_name 
FROM all_cons_columns 
WHERE constraint_name = 'SYS_C008261';

-- Qual è lo scopo dell'istruzione INSERT INTO?
-- Per aggiungere nuovi record a una tabella

-- Quale è la sintassi corretta per inserire i dati nella tabella Clienti per le colonne specificate:
INSERT INTO Customers (CustomerName, City, Country)
VALUES ('Cardinal', 'Stavanger', 'Norway');
COMMIT;

-- Inserire un nuovo record nella tabella Customers.
INSERT INTO Customers (CustomerName, Address, City, PostalCode, Country)
VALUES ('Hekkan Burger', 'Gateveien 15', 'Sandnes', '4306', 'Norway');
COMMIT;

-- Come è possibile inserire più righe con una singola istruzione INSERT INTO in SQL?
-- INSERT INTO table_name VALUES (value1), (value2), (value3);


-- ========================
-- query relative a 11_NULL
SELECT CustomerName, ContactName, Address
FROM Customers
WHERE Address IS NULL;

SELECT CustomerName, ContactName, Address
FROM Customers
WHERE Address IS NOT NULL;

-- Che cosa è un valore NULL in SQL?
-- Un campo senza valore

-- Come si possono testare i valori NULL in SQL?
-- Utilizzo dell'operatore IS NULL

-- Quale delle seguenti query SQL recupererebbe i clienti senza fornire alcun indirizzo?
SELECT * FROM Customers 
WHERE Address IS NULL;

-- Seleziona tutti i record di Customers in cui la colonna PostalCode è vuota.
SELECT * FROM Customers
WHERE PostalCode IS NULL;

-- Seleziona tutti i record di Customers in cui la colonna PostalCode NON è vuota.
SELECT * FROM Customers
WHERE PostalCode IS NOT NULL;

-- Qual è la sintassi SQL corretta per verificare se un campo è NOT NULL?
-- SELECT column_name FROM table 
-- WHERE column_name IS NOT NULL;

-- Selezionare la sintassi corretta per verificare la presenza di valori vuoti in un campo "Indirizzo":
SELECT * FROM Customers 
WHERE Address IS NULL;


-- ==========================
-- query relative a 12_UPDATE
UPDATE Customers
SET ContactName = 'Alfred Schmidt', City= 'Frankfurt'
WHERE CustomerID = 1;
ROLLBACK;
-- uso ROLLBACK perchè sto testando e non voglio modificare realmente il DB

-- controllo così:
SELECT * FROM Customers 
WHERE CustomerID = 1;

UPDATE Customers
SET ContactName='Juan'
WHERE Country='Mexico';
ROLLBACK;

UPDATE Customers
SET ContactName='Juan';
ROLLBACK;

-- Qual è lo scopo dell'istruzione SQL UPDATE?
-- Per modificare i record esistenti in una tabella

-- Aggiorna la colonna City di tutti i record nella tabella Customers.
UPDATE Customers
SET City = 'Oslo';

-- Imposta il valore delle colonne City su "Oslo", ma solo quelle in cui la colonna Country ha il valore "Norvegia".
UPDATE Customers
SET City = 'Oslo'
WHERE Country = 'Norway';

-- Aggiorna il valore City e il valore Country.
UPDATE Customers
SET City = 'Oslo', Country = 'Norway'
WHERE CustomerID = 32;

-- Cosa succede se si omette la clausola WHERE in una dichiarazione UPDATE?
-- Tutti i record saranno aggiornati

-- Selezionare la sintassi corretta per aggiornare la colonna Città di tutti i record nella tabella Clienti.
UPDATE Customers 
SET City = 'New York';


-- ==========================
-- query relative a 13_DELETE
DELETE FROM Customers 
WHERE CustomerName='Alfreds Futterkiste';
ROLLBACK;

DELETE FROM Customers;
ROLLBACK;

DROP TABLE Customers;
-- non si può fare il rollback dopo un drop table ma su oracle si può usare:
FLASHBACK TABLE nome_tabella TO BEFORE DROP;
-- Per vedere se la tabella è ancora nel cestino, eseguire:
SELECT * FROM USER_RECYCLEBIN;

-- Qual è lo scopo dell'istruzione DELETE?
-- Per eliminare i record esistenti da una tabella

-- Elimina tutti i record dalla tabella Customers in cui il Countryvalore è 'Norvegia'.
DELETE FROM Customers
WHERE Country = 'Norway';

-- Elimina tutti i record dalla tabella Customers.
DELETE FROM Customers;

-- Cosa succede se si omette la clausola WHERE in una DELETE?
-- Tutti i record nella tabella verranno eliminati

-- Come si possono eliminare tutti i record da una tabella denominata "Clienti" senza eliminare la tabella stessa?
DELETE FROM Customers;

-- Scrivi la sintassi corretta per eliminare un record in cui 'CustomerName' è 'Alfreds Futterkiste'.
DELETE FROM Customers 
WHERE CustomerName = 'Alfreds Futterkiste';


-- ===============================
-- query relative a 14_FETCH_FIRST
SELECT * FROM Customers
FETCH FIRST 3 ROWS ONLY;

SELECT * FROM Customers
FETCH FIRST 50 PERCENT ROWS ONLY;

SELECT * FROM Customers
WHERE Country='Germany'
FETCH FIRST 3 ROWS ONLY;

-- Cosa farebbe la seguente query in SQL Server?
-- SELECT TOP 5 * FROM Customers;
-- Seleziona i primi 5 record dalla tabella Clienti

-- Quale clausola SQL viene utilizzata per limitare il numero di record restituiti in MySQL?
-- LIMIT

-- Come selezionare i primi 3 record in MySQL, ordinati in base a CustomerName in ordine decrescente.
-- SELECT * FROM Customers 
-- ORDER BY CustomerName DESC LIMIT 3;


-- ============================================
-- query relative a 15_FUNZIONI_DI_AGGREGAZIONE
SELECT MIN(Price)
FROM Products;

SELECT MAX(Price)
FROM Products;

SELECT MIN(Price) AS SmallestPrice
FROM Products;

SELECT MIN(Price) AS SmallestPrice, CategoryID
FROM Products
GROUP BY CategoryID;

SELECT MAX(Price) AS BiggestPrice, CategoryID
FROM Products
GROUP BY CategoryID;

-- A cosa serve la funzione MIN()?
-- Restituisce il valore più piccolo della colonna selezionata

-- Utilizzare la funzione MIN per selezionare il record con il valore più piccolo della colonna Price.
SELECT MIN(Price)
FROM Products;

-- Utilizzare una funzione SQL per selezionare il record con il valore più alto della colonna Price.
SELECT MAX(Price)
FROM Products;

-- Quale parola chiave può essere utilizzata per dare un nome descrittivo a una colonna?
-- AS

-- Quale è la sintassi corretta per selezionare il prezzo più alto nella colonna "Prezzo".
SELECT MAX(Price) 
FROM Products;

-- ============================================================================================

SELECT COUNT(*)
FROM Products;

SELECT COUNT(ProductName)
FROM Products;

SELECT COUNT(ProductID)
FROM Products
WHERE Price > 20;

SELECT COUNT(DISTINCT Price)
FROM Products;

SELECT COUNT(*) AS "Number of records"
FROM Products;

SELECT COUNT(*) AS "Number of records", CategoryID
FROM Products
GROUP BY CategoryID;

-- A cosa serve la funzione COUNT()?
-- Restituisce il numero di righe che corrispondono a un criterio specificato

-- Utilizzare la funzione corretta per restituire il numero di record che hanno il valore Price impostato su 18.
SELECT COUNT(*)
FROM Products
WHERE Price = 18;

-- Quale parola chiave può essere utilizzata per ignorare i duplicati?
-- DISTINCT

-- Quale parola chiave può essere utilizzata per dare un nome a una colonna?
-- AS

-- ============================================================================================

SELECT SUM(Quantity)
FROM Order_Details;

SELECT SUM(Quantity)
FROM Order_Details
WHERE ProductId = 11;

SELECT SUM(Quantity) AS total
FROM Order_Details;

SELECT OrderID, SUM(Quantity) AS "Total Quantity"
FROM Order_Details
GROUP BY OrderID;

SELECT SUM(Quantity * 10)
FROM Order_Details;

SELECT SUM(Price * Quantity)
FROM Order_Details
LEFT JOIN Products ON Order_Details.ProductID = Products.ProductID;

-- A cosa serve la funzione SUM()?
-- Restituisce la somma totale di una colonna numerica

-- Utilizzare una funzione SQL per calcolare la somma di tutti i valori Price delle colonne nella tabella Products.
SELECT SUM(Price)
FROM Products;

-- Quale delle seguenti query restituirebbe la somma di tutti i valori Quantity nella tabella 'Order_Details'?
SELECT SUM(Quantity) 
FROM Order_Details;

-- Cosa restituirà la seguente query?
SELECT SUM(Quantity)
FROM Order_Details
WHERE ProductID = 11;
-- La somma totale dei valori Quantiy in cui ProductID è 11

-- Scrivi la funzione corretta per calcolare la quantità totale dalla tabella Order_Details.
SELECT SUM(Quantity) 
FROM Order_Details;

-- ============================================================================================

SELECT AVG(Price)
FROM Products;

SELECT AVG(Price)
FROM Products
WHERE CategoryID = 1;

SELECT AVG(Price) AS "average price"
FROM Products;

SELECT * FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

SELECT AVG(Price) AS AveragePrice, CategoryID
FROM Products
GROUP BY CategoryID;

-- A cosa serve la funzione AVG()?
-- Restituisce il valore medio di una colonna numerica

-- Quale delle seguenti query restituirà il prezzo medio dei prodotti?
SELECT AVG(Price) 
FROM Products;

-- Utilizzare una funzione SQL per calcolare il Price medio di tutti i prodotti.
SELECT AVG(Price)
FROM Products;

-- Cosa ignora la funzione AVG() durante il calcolo della media?
-- Valori NULL

-- Scrivi la funzione corretta per calcolare il prezzo medio dei prodotti.
SELECT AVG(Price) 
FROM Products;


-- ========================
-- query relative a 16_LIKE
SELECT * FROM Customers
WHERE CustomerName LIKE 'A%';

SELECT * FROM Customers
WHERE city LIKE 'L_nd__';

SELECT * FROM Customers
WHERE city LIKE '%l%';

SELECT * FROM Customers
WHERE CustomerName LIKE 'La%';

SELECT * FROM Customers
WHERE CustomerName LIKE 'A%' OR CustomerName LIKE 'B%';

SELECT * FROM Customers
WHERE CustomerName LIKE '%a';

SELECT * FROM Customers
WHERE CustomerName LIKE 'B%s';

SELECT * FROM Customers
WHERE CustomerName LIKE '%or%';

SELECT * FROM Customers
WHERE CustomerName LIKE 'A__%';

SELECT * FROM Customers
WHERE CustomerName LIKE '_r%';

SELECT * FROM Customers
WHERE Country LIKE 'Spain';

-- A cosa serve l'operatore LIKE?
-- Cerca un modello (pattern) specificato in una colonna

-- Quale istruzione SQL restituirà tutti i clienti i cui nomi iniziano con 'H'?
SELECT * FROM Customers 
WHERE CustomerName LIKE 'H%';

-- Quale carattere jolly nell'operatore LIKE rappresenta un singolo carattere?
-- Il segno di sottolineatura (_)

-- Seleziona tutti i record in cui il valore della colonna City inizia con la lettera "a".
SELECT * FROM Customers
WHERE City LIKE 'A%';

-- Seleziona tutti i record in cui il valore della colonna City termina con la lettera "a".
SELECT * FROM Customers
WHERE City LIKE '%a';

-- Seleziona tutti i record in cui il valore della colonna City contiene la lettera "a".
SELECT * FROM Customers
WHERE City LIKE '%a%';

-- Seleziona tutti i record in cui il valore della colonna City inizia con la lettera "a" e termina con la lettera "b".
SELECT * FROM Customers
WHERE City LIKE 'A%b';

-- Seleziona tutti i record in cui il valore della colonna City NON inizia con la lettera "a".
SELECT * FROM Customers
WHERE City NOT LIKE 'A%';

-- Scrivi le parole chiave SQL corrette per selezionare i clienti i cui nomi iniziano con 'A'.
SELECT * FROM Customers 
WHERE CustomerName LIKE 'A%';


-- ===================================
-- query relative a 17_caratteri_jolly
SELECT * FROM Customers
WHERE CustomerName LIKE 'A%';

SELECT * FROM Customers
WHERE CustomerName LIKE '%es';

SELECT * FROM Customers
WHERE CustomerName LIKE '%mer%';

SELECT * FROM Customers
WHERE City LIKE '_ondon';

SELECT * FROM Customers
WHERE City LIKE 'L___on';

-- questa sintassi non è supportata da oracle
-- SELECT * FROM Customers
-- WHERE CustomerName LIKE '[BSP]%';

-- si può scrivere in questi due modi:
SELECT * FROM Customers
WHERE REGEXP_LIKE(CustomerName, '^[BSP]');

SELECT * FROM Customers
WHERE CustomerName LIKE 'B%'
   OR CustomerName LIKE 'S%'
   OR CustomerName LIKE 'P%';

-- questa sintassi non è supportata da oracle
-- SELECT * FROM Customers
-- WHERE CustomerName LIKE '[a-f]%';

-- si può scrivere in questi due modi:
SELECT * FROM Customers
WHERE REGEXP_LIKE(CustomerName, '^[a-f]', 'i');

SELECT * FROM Customers
WHERE UPPER(SUBSTR(CustomerName, 1, 1)) BETWEEN 'A' AND 'F';

-- 
SELECT * FROM Customers
WHERE CustomerName LIKE 'A__%';

SELECT * FROM Customers
WHERE CustomerName LIKE '_r%';

SELECT * FROM Customers
WHERE Country LIKE 'Spain';

-- Cosa rappresenta il carattere jolly % in SQL?
-- Zero o più caratteri

-- Quale carattere jolly dovrebbe essere utilizzato per rappresentare un singolo carattere in SQL?
-- _

-- Seleziona tutti i record in cui la seconda lettera diCity è una "a".
SELECT * FROM Customers
WHERE City LIKE '_a%';

-- Come si specifica un intervallo di caratteri in SQL utilizzando i caratteri jolly?
-- Utilizzo di '[]' con l'intervallo e un '-' tra i caratteri

-- Seleziona tutti i record in cui la prima lettera di City è una "a", una "c" o una "s".
SELECT * FROM Customers
WHERE City LIKE '[acs]%';

-- Seleziona tutti i record in cui la prima lettera di City inizia con una lettera compresa tra "a" e "f".
SELECT * FROM Customers
WHERE City LIKE '[a-f]%';

-- Seleziona tutti i record in cui la prima lettera di City NON è una "a", una "c" o una "f".
SELECT * FROM Customers
WHERE City LIKE '[!acf]%';

-- questo in oracle si può scrivere in questi due modi:
SELECT * FROM Customers
WHERE REGEXP_LIKE(City, '^[^ACF]', 'i');

SELECT * FROM Customers
WHERE LOWER(City) NOT LIKE 'A%'
  AND LOWER(City) NOT LIKE 'C%'
  AND LOWER(City) NOT LIKE 'F%';

-- Scrivi il carattere jolly corretto per selezionare le città che iniziano con 'L' e finiscono con 'n'.
SELECT * FROM Customers 
WHERE City LIKE 'L%n';


-- ======================
-- query relative a 18_IN
SELECT * FROM Customers
WHERE Country IN ('Germany', 'France', 'UK');

SELECT * FROM Customers
WHERE Country NOT IN ('Germany', 'France', 'UK');

SELECT * FROM Customers
WHERE CustomerID IN (SELECT CustomerID FROM Orders);

SELECT * FROM Customers
WHERE CustomerID NOT IN (SELECT CustomerID FROM Orders);

-- Qual è lo scopo principale dell'operatore IN?
-- Per specificare un intervallo di valori in una clausola WHERE

-- Quale query restituisce tutti i clienti provenienti da "Germania", "Francia" o "Regno Unito"?
SELECT * FROM Customers
WHERE Country IN ('Germany', 'France', 'UK');

-- Cosa restituirà la seguente query?
SELECT * FROM Customers
WHERE Country NOT IN ('Mexico', 'Sweden');
-- Tutti i clienti tranne quelli provenienti da Messico e Svezia

-- Utilizzare l'operatore IN per selezionare tutti i record in cui Country è presente "Norvegia" o "Francia".
SELECT * FROM Customers
WHERE Country IN ('Norway', 'France');

-- Utilizzare l'operatore IN per selezionare tutti i record in cui Country NON è "Norvegia" e NON è "Francia".
SELECT * FROM Customers
WHERE Country NOT IN ('Norway', 'France');

-- Trascina e rilascia le parole chiave  corrette per ottenere i clienti dei paesi "Norvegia", "Francia" o "USA".
SELECT * FROM Customers 
WHERE Country IN ('Norway', 'France', 'USA');


-- ===========================
-- query relative a 19_BETWEEN
SELECT * FROM Products
WHERE Price BETWEEN 10 AND 20;

SELECT * FROM Products
WHERE Price NOT BETWEEN 10 AND 20;

SELECT * FROM Products
WHERE Price BETWEEN 10 AND 20
AND CategoryID IN (1,2,3);

SELECT * FROM Products
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;

-- raddoppiare l'apostro perchè la query altrimenti va in errore
SELECT * FROM Products
WHERE ProductName BETWEEN 'Carnarvon Tigers' AND 'Chef Anton''s Cajun Seasoning'
ORDER BY ProductName;

SELECT * FROM Products
WHERE ProductName NOT BETWEEN 'Carnarvon Tigers' AND 'Mozzarella di Giovanni'
ORDER BY ProductName;

--------------------
-- questi sono tre modi diversi in oracle per fare la stessa query
SELECT * FROM Orders
WHERE OrderDate BETWEEN DATE '1996-07-01' AND DATE '1996-07-31';

SELECT * FROM Orders
WHERE OrderDate BETWEEN TO_DATE('01/07/1996', 'DD/MM/YYYY') 
                    AND TO_DATE('31/07/1996', 'DD/MM/YYYY');

SELECT * FROM Orders
WHERE OrderDate >= DATE '1996-07-01' 
  AND OrderDate <  DATE '1996-08-01';

-- Quale istruzione SQL seleziona tutti i prodotti con un prezzo compreso tra 10 e 20?
SELECT * FROM Products WHERE Price BETWEEN 10 AND 20;

-- Qual è lo scopo principale dell'operatore BETWEEN?
-- Per selezionare valori all'interno di un intervallo specificato

-- A cosa serve l'operatore NOT BETWEEN?
-- Seleziona i valori che non rientrano in un intervallo specificato

-- Utilizzare l'operatore BETWEEN per selezionare tutti i record in cui il valore della colonna Price è compreso tra 10 e 20.
SELECT * FROM Products
WHERE Price BETWEEN 10 AND 20;

-- Utilizzare l'operatore BETWEEN per selezionare tutti i record in cui il valore della colonna Price NON è compreso tra 10 e 20.
SELECT * FROM Products
WHERE Price NOT BETWEEN 10 AND 20;

-- Utilizzare l'operatore BETWEEN per selezionare tutti i record in cui il valore della colonna ProductName è compreso in ordine alfabetico tra 'Geitost' e 'Pavlova'.
SELECT * FROM Products
WHERE ProductName BETWEEN 'Geitost' AND 'Pavlova';

-- Quale query utilizza BETWEEN con valori di testo?
SELECT * FROM Products
WHERE ProductName BETWEEN 'Apple' AND 'Orange';

-- Scrivi la sintassi corretta per completare la query SQL che seleziona i prodotti con prezzi compresi tra 50 e 70.
SELECT * FROM Products
WHERE Price BETWEEN 50 AND 70;


-- =========================
-- query relative a 20_alias
SELECT CustomerID AS ID
FROM Customers;

SELECT CustomerID ID
FROM Customers;

SELECT CustomerID
FROM Customers Consumer;

SELECT CustomerID AS ID, CustomerName AS Customer
FROM Customers;

-- non consentito da Oracle
-- SELECT ProductName AS [My Great Products]
-- FROM Products;

SELECT ProductName AS "My Great Products"
FROM Products;

SELECT CustomerName, (Address || ', ' || PostalCode || ' ' || City || ', ' || Country) AS Address
FROM Customers;

SELECT o.OrderID, o.OrderDate, c.CustomerName
FROM Customers c, Orders o
WHERE c.CustomerName='Around the Horn' AND c.CustomerID=o.CustomerID;

SELECT Orders.OrderID, Orders.OrderDate, Customers.CustomerName
FROM Customers, Orders
WHERE Customers.CustomerName='Around the Horn' AND Customers.CustomerID=Orders.CustomerID;

-- Quale istruzione SQL crea un alias per la colonna CustomerID come 'ID'?
SELECT CustomerID AS ID FROM Customers;

-- Qual è lo scopo principale degli alias SQL?
-- Per creare nomi temporanei per colonne o tabelle 

-- Quando si visualizza la tabella Customers, creare un ALIAS della colonna PostalCode; al suo posto si dovrebbe chiamare la colonna Pno.
SELECT CustomerName, Address, PostalCode AS Pno
FROM Customers;

-- Quando si visualizza la tabella Customers, fare riferimento alla tabella come Consumers invece di Customers.
-- SELECT *
-- FROM Customers AS Consumers;

-- Scrivi la sintassi corretta per creare un alias per ProductName come 'Great Products'.
-- SELECT ProductName AS [Great Products]


-- ========================
-- query relative a 21_JOIN
SELECT Orders.OrderID, Customers.CustomerName, Orders.OrderDate
FROM Orders
INNER JOIN Customers ON Orders.CustomerID=Customers.CustomerID;

-- Qual è lo scopo principale di un SQL JOIN?
-- Per combinare righe di due o più tabelle in base a una colonna correlata

-- Inserire le parti mancanti nella clausola JOIN per unire le due tabelle Orders e Customers, utilizzando il campo CustomerID in entrambe le tabelle come relazione tra le due tabelle.
SELECT *
FROM Orders
LEFT JOIN Customers ON Orders.CustomerID = Customers.CustomerID;

-- Quale tipo di JOIN restituisce solo i record che hanno valori corrispondenti in entrambe le tabelle?
-- INNER JOIN

-- Cosa torna una LEFT JOIN?
-- Tutti i record della tabella di sinistra e i record corrispondenti della tabella di destra

-- Quale istruzione SQL è corretta per unire le tabelle 'Ordini' e 'Clienti' su 'CustomerID'?
SELECT * FROM Orders
INNER JOIN Customers ON Orders.CustomerID=Customers.CustomerID;

-- Quale SQL JOIN restituisce tutti i record quando c'è una corrispondenza nella tabella di sinistra o di destra?
-- FULL OUTER JOIN

------------------------------------------------------------------------------

SELECT ProductID, ProductName, CategoryName
FROM Products
INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID;

SELECT Products.ProductID, Products.ProductName, Categories.CategoryName
FROM Products
INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID;

SELECT Products.ProductID, Products.ProductName, Categories.CategoryName
FROM Products
JOIN Categories ON Products.CategoryID = Categories.CategoryID;

SELECT Orders.OrderID, Customers.CustomerName, Shippers.ShipperName
FROM ((Orders
INNER JOIN Customers ON Orders.CustomerID = Customers.CustomerID)
INNER JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID);

-- Qual è lo scopo della INNER JOIN?
-- Per selezionare solo i record che hanno valori corrispondenti in entrambe le tabelle

-- Quale istruzione SQL è corretta per unire le tabelle Products e Categories su CategoryID?
SELECT * FROM Products
INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID;

-- Cosa succede quando non c'è corrispondenza tra le tabelle in un INNER JOIN?
-- Nessuna riga viene restituita per le voci non corrispondenti

-- Selezionare la JOIN corretta per selezionare tutti i record dalle due tabelle in cui esiste una corrispondenza in entrambe le tabelle.
SELECT *
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID=Customers.CustomerID;

-- Scrivi la sintassi corretta per creare un INNER JOIN tra Prodotti e Categorie.
SELECT Products.ProductID, Products.ProductName, Categories.CategoryName
FROM Products
INNER JOIN Categories ON Products.CategoryID = Categories.CategoryID;

------------------------------------------------------------------------------

SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID
ORDER BY Customers.CustomerName;

-- A cosa serve la parola chiave LEFT JOIN?
-- Restituisce tutti i record dalla tabella di sinistra e i record corrispondenti dalla tabella di destra

-- In alcuni database LEFT JOIN è chiamato LEFT OUTER JOIN
-- Vero

-- Scrivi la sintassi corretta per eseguire un LEFT JOIN tra Clienti e Ordini.
SELECT *
FROM Orders
LEFT JOIN Customers
ON Orders.CustomerID=Customers.CustomerID;

------------------------------------------------------------------------------

SELECT Orders.OrderID, Employees.LastName, Employees.FirstName
FROM Orders
RIGHT JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID
ORDER BY Orders.OrderID;

-- A cosa serve la parola chiave SQL RIGHT JOIN?
-- Restituisce tutti i record dalla tabella di destra e i record corrispondenti dalla tabella di sinistra

-- In alcuni database RIGHT JOIN è chiamato RIGHT OUTER JOIN
-- Vero

-- Selezionare la clausola JOIN corretta per selezionare tutti i record dalle due tabelle in cui esiste una corrispondenza in entrambe le tabelle.
SELECT *
FROM Orders
INNER JOIN Customers
ON Orders.CustomerID=Customers.CustomerID;

------------------------------------------------------------------------------

SELECT Customers.CustomerName, Orders.OrderID
FROM Customers
FULL OUTER JOIN Orders ON Customers.CustomerID=Orders.CustomerID
ORDER BY Customers.CustomerName;

-- A cosa serve la parola chiave SQL FULL OUTER JOIN?
-- Restituisce tutti i record quando c'è una corrispondenza nella tabella di sinistra o di destra

-- FULL OUTER JOINe FULL JOINsono la stessa cosa.
-- Vero

-- FULL OUTER JOIN può potenzialmente restituire set di risultati molto ampi.
-- Vero

------------------------------------------------------------------------------

SELECT A.CustomerName AS CustomerName1, B.CustomerName AS CustomerName2, A.City
FROM Customers A, Customers B
WHERE A.CustomerID <> B.CustomerID
AND A.City = B.City
ORDER BY A.City;

-- Qual è lo scopo di un self join in SQL?
-- Unire una tabella a se stessa

-- Quale delle seguenti istruzioni SQL implementa correttamente un self join?
SELECT A.CustomerName, B.CustomerName
FROM Customers A, Customers B
WHERE A.City = B.City;

-- In un self join, qual è lo scopo di utilizzare alias di tabella come A e B?
-- Per fare riferimento alla stessa tabella con ruoli diversi


-- =========================
-- query relative a 22_UNION
SELECT City FROM Customers
UNION
SELECT City FROM Suppliers
ORDER BY City;

SELECT City FROM Customers
UNION ALL
SELECT City FROM Suppliers
ORDER BY City;

SELECT City, Country FROM Customers
WHERE Country='Germany'
UNION
SELECT City, Country FROM Suppliers
WHERE Country='Germany'
ORDER BY City;

SELECT 'Customer' AS Type, ContactName, City, Country
FROM Customers
UNION
SELECT 'Supplier', ContactName, City, Country
FROM Suppliers;

------------------------------------------------------------------------------

SELECT City FROM Customers
UNION ALL
SELECT City FROM Suppliers
ORDER BY City;

SELECT City, Country FROM Customers
WHERE Country='Germany'
UNION ALL
SELECT City, Country FROM Suppliers
WHERE Country='Germany'
ORDER BY City;

-- Qual è lo scopo principale dell'operatore SQL UNION?
-- Per combinare i set di risultati di due o più istruzioni SELECT

-- Qual è la differenza fondamentale tra UNIONe UNION ALL?
-- UNION rimuove i duplicati per impostazione predefinita, mentre UNION ALL include tutte le righe

-- Quale condizione deve essere soddisfatta quando si utilizza l'operatore UNION?
-- Le istruzioni SELECT devono avere lo stesso numero di colonne con tipi di dati simili

-- Scrivi la sintassi corretta per combinare le città di Clienti e Fornitori con valori duplicati.
SELECT City FROM Customers
UNION ALL
SELECT City FROM Suppliers
ORDER BY City;


-- ============================
-- query relative a 23_GROUP_BY

SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country;

SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
ORDER BY COUNT(CustomerID) DESC;

SELECT Shippers.ShipperName, COUNT(Orders.OrderID) AS NumberOfOrders FROM Orders
LEFT JOIN Shippers ON Orders.ShipperID = Shippers.ShipperID
GROUP BY ShipperName;

-- Quali funzioni aggregate vengono comunemente utilizzate con l'istruzione GROUP BY?
-- COUNT(), MAX(), MIN(), SUM(), AVG()

-- Elenca il numero di clienti in ciascun Paese.
SELECT COUNT(CustomerID),Country
FROM Customers
GROUP BY Country;

-- Elenca il numero di clienti in ciascun Paese, ordinati partendo dal Paese con il maggior numero di clienti.
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
ORDER BY COUNT(CustomerID) DESC;

-- Qual è lo scopo principale dell'istruzione SQL GROUP BY?
-- Per raggruppare le righe con gli stessi valori in righe di riepilogo

-- Come si possono ordinare i risultati di un'istruzione GROUP BY?
-- Utilizzare la clausola ORDER BY dopo la clausola GROUP BY


-- ==========================
-- query relative a 23_HAVING
SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
HAVING COUNT(CustomerID) > 5;

SELECT COUNT(CustomerID), Country
FROM Customers
GROUP BY Country
HAVING COUNT(CustomerID) > 5
ORDER BY COUNT(CustomerID) DESC;

SELECT Employees.LastName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM (Orders
INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID)
GROUP BY LastName
HAVING COUNT(Orders.OrderID) > 10;

SELECT Employees.LastName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM Orders
INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID
WHERE LastName = 'Davolio' OR LastName = 'Fuller'
GROUP BY LastName
HAVING COUNT(Orders.OrderID) > 25;

-- Qual è lo scopo principale della clausola HAVING?
-- Per filtrare i gruppi in base a una condizione di aggregazione dopo il raggruppamento

-- Perché la clausola WHERE non può essere utilizzata con le funzioni aggregate?
-- Le funzioni aggregate vengono valutate dopo la clausola WHERE

-- Quale query SQL filtra correttamente i gruppi in cui il numero totale di ordini è maggiore di 100?
SELECT CustomerID, COUNT(OrderID)
FROM Orders
GROUP BY CustomerID
HAVING COUNT(OrderID) > 100;

-- Qual è la differenza tra le clausole WHERE e HAVING?
-- La clausola WHERE filtra le righe, la clausola HAVING filtra i gruppi

-- Scrivi la sintassi corretta per elencare i dipendenti che hanno registrato più di 10 ordini.
SELECT Employees.LastName, COUNT(Orders.OrderID) AS NumberOfOrders
FROM (Orders INNER JOIN Employees ON Orders.EmployeeID = Employees.EmployeeID)
GROUP BY LastName
HAVING COUNT(Orders.OrderID) > 10;


-- ==========================
-- query relative a 25_EXISTS
SELECT SupplierName
FROM Suppliers
WHERE EXISTS (SELECT ProductName 
              FROM Products 
              WHERE Products.SupplierID = Suppliers.SupplierID AND Price < 20);

SELECT SupplierName
FROM Suppliers
WHERE EXISTS (SELECT ProductName 
              FROM Products 
              WHERE Products.SupplierID = Suppliers.SupplierID AND Price = 22);

-- A cosa serve l'operatore EXISTS?
-- Controlla se una sottoquery restituisce uno o più record

-- L'operatore EXISTS restituisce ___ quando la sottoquery produce uno o più record.
-- TRUE

-- Scrivi  la sintassi corretta per creare una query che elenca i fornitori con prodotti con un prezzo inferiore a 20.
SELECT SupplierName
FROM Suppliers
WHERE EXISTS (SELECT ProductName FROM Products WHERE Products.SupplierID = Suppliers.supplierID AND Price < 20);


-- =============================
-- query relative a 26_ANY_e_ALL
SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity = 10);

SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity > 99);

SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity > 1000);

SELECT ALL ProductName
FROM Products TRUE;

SELECT ProductName
FROM Products
WHERE ProductID = ALL
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity = 10);

-- Quale istruzione SQL utilizza correttamente l'operatore ANY?
SELECT *
FROM Products
WHERE ProductID = ANY
(SELECT ProductID FROM Order_Details);

-- A cosa serve l'operatore ALL?
-- Restituisce TRUE se tutti i valori della sottoquery soddisfano la condizione

-- Quale istruzione SQL utilizza correttamente l'operatore ALL?
SELECT ProductName
FROM Products
WHERE ProductID = ALL
(SELECT ProductID FROM Order_Details);

-- Scrivi le parole chiave SQL corrette per completare la query utilizzando l'operatore ANY.
SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity > 10);

-- Scrivi le parole chiave SQL corrette per completare la query utilizzando l'operatore ALL.
SELECT ProductName
FROM Products
WHERE ProductID = ALL
  (SELECT ProductID
  FROM Order_Details
  WHERE Quantity = 10);


-- ===============================
-- query relative a 27_SELECT_INTO
SELECT * INTO CustomersBackup2017
FROM Customers;

-- SELECT * INTO CustomersBackup2017 IN 'Backup.mdb'
-- FROM Customers;

SELECT CustomerName, ContactName INTO CustomersBackup2017
FROM Customers;

SELECT * INTO CustomersGermany
FROM Customers
WHERE Country = 'Germany';

SELECT Customers.CustomerName, Orders.OrderID
INTO CustomersOrderBackup2017
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

SELECT * INTO newtable
FROM oldtable
WHERE 1 = 0;

-- Qual è lo scopo principale dell'istruzione SQL SELECT INTO?
-- Per copiare i dati da una tabella a una nuova tabella

-- Quale delle seguenti istruzioni SQL crea una copia di backup della tabella "Clienti"?
SELECT * INTO CustomersBackup FROM Customers;

-- Come è possibile copiare solo colonne specifiche in una nuova tabella utilizzando SELECT INTO?
-- SELECT column1, column2 INTO newtable FROM oldtable;

-- Scrivi le parole chiave SQL corrette per creare una nuova tabella con solo clienti tedeschi.
SELECT * INTO CustomersGermany
FROM Customers
WHERE Country = 'Germany';

-- Scrivi le parole chiave SQL corrette per copiare i dati da più tabelle in una nuova tabella.
SELECT Customers.CustomerName, Orders.OrderID
INTO CustomersOrderBackup
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;


-- ======================================
-- query relative a 28_INSERT_INTO_SELECT
INSERT INTO Customers (CustomerName, City, Country)
SELECT SupplierName, City, Country FROM Suppliers;

INSERT INTO Customers (CustomerName, ContactName, Address, City, PostalCode, Country)
SELECT SupplierName, ContactName, Address, City, PostalCode, Country FROM Suppliers;

INSERT INTO Customers (CustomerName, City, Country)
SELECT SupplierName, City, Country FROM Suppliers
WHERE Country='Germany';

-- Qual è lo scopo principale dell'istruzione SQL INSERT INTO SELECT?
-- Per copiare i dati da una tabella e inserirli in un'altra tabella

-- L'istruzione INSERT INTO SELECT richiede che i tipi di dati nelle tabelle di origine e di destinazione corrispondano.
-- Vero

-- Come si copiano colonne specifiche da "Fornitori" a "Clienti"?
INSERT INTO Customers (CustomerName, City)
SELECT SupplierName, City
FROM Suppliers;

-- Trascina e rilascia le parole chiave SQL corrette per completare la query.
INSERT INTO Customers
(CustomerName, City, Country)
SELECT SupplierName, City, Country
FROM Suppliers;


-- ========================
-- query relative a 29_CASE
SELECT OrderID, Quantity,
CASE
    WHEN Quantity > 30 THEN 'The quantity is greater than 30'
    WHEN Quantity = 30 THEN 'The quantity is 30'
    ELSE 'The quantity is under 30'
END AS QuantityText
FROM Order_Details;

SELECT CustomerName, City, Country
FROM Customers
ORDER BY
(CASE
    WHEN City IS NULL THEN Country
    ELSE City
END);

-- A cosa serve l'espressione CASE?
-- Valuta le condizioni e restituisce un valore in base alla prima condizione vera.

-- Cosa succede se in un'espressione CASE non è vera nessuna condizione e non c'è alcuna clausola ELSE?
-- Restituisce NULL.

-- Scrivi le parole chiave corrette per completare l'espressione CASE.
CASE
  WHEN Quantity > 50 THEN 'High'
  WHEN Quantity <= 50 THEN 'Low'
  ELSE 'Unknown'
END AS QuantityCategory


-- =================================
-- query relative a 30_Funzioni_NULL
ALTER TABLE Products ADD (
    UnitsInStock NUMBER,
    UnitsOnOrder NUMBER
);

SELECT ProductName, Price * (UnitsInStock + UnitsOnOrder)
FROM Products;

SELECT ProductName, Price * (UnitsInStock + NVL(UnitsOnOrder, 0))
FROM Products;

SELECT ProductName, Price * (UnitsInStock + COALESCE(UnitsOnOrder, 0))
FROM Products;

-- Cosa succede se non si gestiscono i valori NULL in un'espressione come UnitPrice * (UnitsInStock + UnitsOnOrder)?
-- Il risultato sarà NULL se uno qualsiasi dei valori nell'espressione è NULL.

-- Quale funzione è supportata sia da Oracle che da SQL Server per gestire i valori NULL?
-- COALESCE()

-- Quale funzione è specifica di Oracle per la sostituzione dei valori NULL?
-- NVL()


-- =====================================
-- query relative a 31_Stored_Procedures

-- CREATE PROCEDURE SelectAllCustomers
-- AS
-- SELECT * FROM Customers
-- GO;

-- EXEC SelectAllCustomers;

-- In Oracle:
CREATE OR REPLACE PROCEDURE SelectAllCustomers (
    p_cursor OUT SYS_REFCURSOR
)
AS
BEGIN
  OPEN p_cursor FOR
    SELECT * FROM Customers;
END;
/


-- 1. Dichiari una variabile per contenere il risultato
VARIABLE mio_cursore REFCURSOR;
-- 2. Esegui la procedura passando la variabile
EXEC SelectAllCustomers(:mio_cursore);
-- 3. Visualizzi il contenuto del cursore
PRINT mio_cursore;


DECLARE
  v_cursor SYS_REFCURSOR;
  v_rec Customers%ROWTYPE; -- Variabile per contenere una riga alla volta
BEGIN
  SelectAllCustomers(v_cursor);
  
  -- Esempio: ciclo per leggere i primi risultati (opzionale)
  LOOP
    FETCH v_cursor INTO v_rec;
    EXIT WHEN v_cursor%NOTFOUND;
    DBMS_OUTPUT.PUT_LINE('Cliente: ' || v_rec.CustomerName);
  END LOOP;
  
  CLOSE v_cursor;
END;
/

-----------------------------------------------------------------

-- CREATE PROCEDURE SelectAllCustomers @City nvarchar(30)
-- AS
-- SELECT * FROM Customers WHERE City = @City
-- GO;

-- EXEC SelectAllCustomers @City = 'London';


-- In Oracle:
CREATE OR REPLACE PROCEDURE SelectAllCustomers (
    p_City IN VARCHAR2,          -- Parametro di input (senza @)
    p_ResultSet OUT SYS_REFCURSOR -- Parametro di output per i dati
)
AS
BEGIN
    OPEN p_ResultSet FOR
        SELECT * FROM Customers 
        WHERE City = p_City;
END;
/


-- 1. Definisci una variabile per il cursore nel terminale
VARIABLE rc REFCURSOR;
-- 2. Esegui la procedura passando il valore e la variabile
EXEC SelectAllCustomers('London', :rc);
-- 3. Stampa i risultati contenuti nella variabile
PRINT rc;


SET SERVEROUTPUT ON; -- Indispensabile per vedere l'output di DBMS_OUTPUT

DECLARE
  v_cursor SYS_REFCURSOR;
  v_rec    Customers%ROWTYPE;
  v_city   VARCHAR2(30) := 'London'; -- Definiamo la città qui
BEGIN
  -- Chiamiamo la procedura passando sia l'input che la variabile di output
  SelectAllCustomers(p_City => v_city, p_ResultSet => v_cursor);
  
  DBMS_OUTPUT.PUT_LINE('Risultati per la città: ' || v_city);
  DBMS_OUTPUT.PUT_LINE('-----------------------------------');

  LOOP
    -- Estraiamo una riga dal cursore e la mettiamo nel record v_rec
    FETCH v_cursor INTO v_rec;
    
    -- Se non ci sono più righe, usciamo dal ciclo
    EXIT WHEN v_cursor%NOTFOUND;
    
    -- Stampiamo i dati desiderati
    DBMS_OUTPUT.PUT_LINE('ID: ' || v_rec.CustomerID || ' - Nome: ' || v_rec.CustomerName);
  END LOOP;

  -- Chiudiamo sempre il cursore per liberare memoria
  CLOSE v_cursor;
  
EXCEPTION
  WHEN OTHERS THEN
    -- Gestione base degli errori (es: se la tabella è vuota o il cursore fallisce)
    IF v_cursor%ISOPEN THEN
      CLOSE v_cursor;
    END IF;
    DBMS_OUTPUT.PUT_LINE('Errore: ' || SQLERRM);
END;
/


-----------------------------------------------------------------------------------

-- CREATE PROCEDURE SelectAllCustomers @City nvarchar(30), @PostalCode nvarchar(10)
-- AS
-- SELECT * FROM Customers WHERE City = @City AND PostalCode = @PostalCode
-- GO;

-- EXEC SelectAllCustomers @City = 'London', @PostalCode = 'WA1 1DP';


-- In Oracle:
CREATE OR REPLACE PROCEDURE SelectAllCustomers (
    p_City       IN VARCHAR2,
    p_PostalCode IN VARCHAR2,
    p_ResultSet  OUT SYS_REFCURSOR
)
AS
BEGIN
    OPEN p_ResultSet FOR
        SELECT * FROM Customers 
        WHERE City = p_City 
          AND PostalCode = p_PostalCode;
END;
/


SET SERVEROUTPUT ON;

DECLARE
  v_cursor SYS_REFCURSOR;
  v_rec    Customers%ROWTYPE;
  -- Definiamo i valori di ricerca
  v_city_filter   VARCHAR2(30) := 'London';
  v_postal_filter VARCHAR2(10) := 'WA1 1DP';
BEGIN
  -- Chiamata alla procedura passando i due parametri di input e quello di output
  SelectAllCustomers(
    p_City       => v_city_filter, 
    p_PostalCode => v_postal_filter, 
    p_ResultSet  => v_cursor
  );
  
  DBMS_OUTPUT.PUT_LINE('Ricerca per: ' || v_city_filter || ' (' || v_postal_filter || ')');
  DBMS_OUTPUT.PUT_LINE('----------------------------------------------------');

  LOOP
    FETCH v_cursor INTO v_rec;
    EXIT WHEN v_cursor%NOTFOUND;
    
    -- Stampiamo i risultati (ad esempio Nome e Indirizzo)
    DBMS_OUTPUT.PUT_LINE('Cliente: ' || v_rec.CustomerName || ' - Indirizzo: ' || v_rec.Address);
  END LOOP;

  CLOSE v_cursor;
  
EXCEPTION
  WHEN OTHERS THEN
    IF v_cursor%ISOPEN THEN CLOSE v_cursor; END IF;
    DBMS_OUTPUT.PUT_LINE('Errore nel blocco: ' || SQLERRM);
END;
/


-- 1. Definisci la variabile per il cursore (basta una, conterrà l'intero set di risultati)
VARIABLE rc REFCURSOR;
-- 2. Esegui la procedura passando i due valori di input e la variabile del cursore
-- Oracle assegna i valori nell'ordine in cui sono definiti nella procedura
EXEC SelectAllCustomers('London', 'WA1 1DP', :rc);
-- 3. Stampa i risultati
PRINT rc;

-- EXEC SelectAllCustomers(p_City => 'London', p_PostalCode => 'WA1 1DP', p_ResultSet => :rc);


-- Qual è lo scopo principale di una stored procedure in SQL Server?
-- Per salvare il codice SQL riutilizzabile per un uso ripetuto

-- Quale delle seguenti è la sintassi corretta per creare una stored procedure?
-- CREATE PROCEDURE procedure_name AS sql_statement GO;

-- Come si esegue una stored procedure denominata GetCustomers?
-- EXEC GetCustomers;

-- Qual è lo scopo del @Cityparametro nella seguente stored procedure? 
-- CREATE PROCEDURE SelectCustomers @City nvarchar(30)
-- AS
-- SELECT * FROM Customers WHERE City = @City
-- GO;
-- Per specificare una variabile per il filtro Città nella query

-- Scrivi la sintassi corretta per creare una stored procedure con più parametri.
-- CREATE PROCEDURE SelectAllCustomers @City nvarchar(30), @PostalCode nvarchar(10)
-- AS
-- SELECT * FROM Customers WHERE City = @City AND PostalCode = @PostalCode
-- GO;

-- Quale dei seguenti è un modo valido per eseguire una stored procedure con due parametri?
-- EXEC GetCustomerDetails @City = 'London', @PostalCode = 'WA1 1DP';


-- ============================
-- query relative a 32_commenti

-- Qual è lo scopo principale dei commenti in SQL?
-- Per spiegare sezioni di codice SQL o impedirne l'esecuzione

-- Quale simbolo viene utilizzato per iniziare un commento su una sola riga in SQL?
-- --

-- Cosa succede al testo all'interno di un commento su più righe?
-- Viene ignorato dal motore SQL

-- Quale delle seguenti affermazioni contiene un commento valido su più righe?
-- /* SELECT * FROM Customers */

-- Come commenteresti la clausola WHERE nel seguente codice SQL?
SELECT * FROM Customers
WHERE City='Berlin';

SELECT * FROM Customers
-- WHERE City='Berlin';

SELECT * FROM Customers
/* WHERE City='Berlin'; */

-- Trasforma la clausola WHERE in un commento su una sola riga.
SELECT * FROM Customers
-- WHERE City='Berlin';

-- Cosa farà il seguente SQL?
SELECT * FROM Customers
WHERE (CustomerName LIKE 'A%' /* OR CustomerName LIKE 'B%' */);

-- Restituisci tutti i clienti i cui nomi iniziano con 'A'