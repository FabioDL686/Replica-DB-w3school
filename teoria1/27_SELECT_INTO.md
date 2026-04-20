# Istruzione SQL SELECT INTO
L'istruzione SELECT INTO copia i dati da una tabella a una nuova tabella.

# Sintassi SELECT INTO
Copia tutte le colonne in una nuova tabella:

SELECT *
INTO newtable [IN externaldb]
FROM oldtable
WHERE condition;

Copia solo alcune colonne in una nuova tabella:

SELECT column1, column2, column3, ...
INTO newtable [IN externaldb]
FROM oldtable
WHERE condition;

La nuova tabella verrà creata con i nomi e i tipi di colonna definiti nella vecchia tabella. È possibile creare nuovi nomi di colonna utilizzando la AS clausola.

# Esempi di SELECT INTO
La seguente istruzione SQL crea una copia di backup di Customers:

SELECT * INTO CustomersBackup2017
FROM Customers;

La seguente istruzione SQL utilizza la clausola IN per copiare la tabella in una nuova tabella in un altro database:

SELECT * INTO CustomersBackup2017 IN 'Backup.mdb'
FROM Customers;

La seguente istruzione SQL copia solo alcune colonne in una nuova tabella:

SELECT CustomerName, ContactName INTO CustomersBackup2017
FROM Customers;

La seguente istruzione SQL copia solo i clienti tedeschi in una nuova tabella:

SELECT * INTO CustomersGermany
FROM Customers
WHERE Country = 'Germany';

La seguente istruzione SQL copia i dati da più tabelle in una nuova tabella:

SELECT Customers.CustomerName, Orders.OrderID
INTO CustomersOrderBackup2017
FROM Customers
LEFT JOIN Orders ON Customers.CustomerID = Orders.CustomerID;

Suggerimento: SELECT INTO può essere utilizzato anche per creare una nuova tabella vuota utilizzando lo schema di un'altra tabella. Basta aggiungere una clausola WHERE che fa sì che la query non restituisca alcun dato:

SELECT * INTO newtable
FROM oldtable
WHERE 1 = 0;