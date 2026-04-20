# Alias ​​SQL
Gli alias SQL vengono utilizzati per assegnare un nome temporaneo a una tabella o a una colonna di una tabella. Gli alias vengono spesso utilizzati per rendere più leggibili i nomi delle colonne. Un alias esiste solo per la durata della query. Un alias viene creato con la parola chiave AS.

Esempio
SELECT CustomerID AS ID
FROM Customers;

# AS è facoltativo
In realtà, nella maggior parte dei linguaggi di database, è possibile ignorare la parola chiave AS e ottenere lo stesso risultato:

Esempio
SELECT CustomerID ID
FROM Customers;

# Sintassi
Quando l'alias viene utilizzato sulla colonna:

SELECT column_name AS alias_name
FROM table_name;

Quando l'alias viene utilizzato sulla tabella:

SELECT column_name(s)
FROM table_name AS alias_name;

# Alias ​​per Colonne
La seguente istruzione SQL crea due alias, uno per la colonna CustomerID e uno per la colonna CustomerName:

Esempio
SELECT CustomerID AS ID, CustomerName AS Customer
FROM Customers;

# Utilizzo di alias con uno spazio
Se vuoi che il tuo alias contenga uno o più spazi, come " My Great Products", racchiudilo tra parentesi quadre o virgolette doppie.

Esempio
Utilizzo delle [parentesi quadre] per gli alias con spazi:

SELECT ProductName AS [My Great Products]
FROM Products;

Esempio
Utilizzo delle "virgolette doppie" per gli alias con spazi:

SELECT ProductName AS "My Great Products"
FROM Products;

Nota: alcuni sistemi di database consentono sia [] che "", mentre altri ne consentono solo uno.

# Concatenare colonne
La seguente istruzione SQL crea un alias denominato "Indirizzo" che combina quattro colonne (Indirizzo, Codice Postale, Città e Paese):

Esempio
SELECT CustomerName, Address + ', ' + PostalCode + ' ' + City + ', ' + Country AS Address
FROM Customers;

Nota: per far funzionare l'istruzione SQL sopra riportata in Oracle, utilizzare quanto segue:

Esempio di Oracle
SELECT CustomerName, (Address || ', ' || PostalCode || ' ' || City || ', ' || Country) AS Address
FROM Customers;

# Alias ​​per tabelle
Le stesse regole si applicano quando si desidera utilizzare un alias per una tabella.

Esempio
Fare riferimento alla tabella Clienti come Persone:

SELECT * FROM Customers AS Persons;

Potrebbe sembrare inutile utilizzare alias nelle tabelle, ma quando si utilizzano più tabelle nelle query, le istruzioni SQL possono risultare più brevi.

La seguente istruzione SQL seleziona tutti gli ordini del cliente con CustomerID=4 (Around the Horn). Utilizziamo le tabelle "Clienti" e "Ordini" e assegnamo loro rispettivamente gli alias "c" e "o" (qui utilizziamo gli alias per accorciare il codice SQL):

Esempio
SELECT o.OrderID, o.OrderDate, c.CustomerName
FROM Customers AS c, Orders AS o
WHERE c.CustomerName='Around the Horn' AND c.CustomerID=o.CustomerID;

La seguente istruzione SQL è identica alla precedente, ma senza alias:

Esempio
SELECT Orders.OrderID, Orders.OrderDate, Customers.CustomerName
FROM Customers, Orders
WHERE Customers.CustomerName='Around the Horn' AND Customers.CustomerID=Orders.CustomerID;

Gli alias possono essere utili quando:
- Ci sono più tabelle coinvolte in una query
- Le funzioni vengono utilizzate nella query
- I nomi delle colonne sono grandi o poco leggibili
- Due o più colonne sono combinate insieme