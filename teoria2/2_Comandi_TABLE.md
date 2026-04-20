# L'istruzione SQL CREATE TABLE
L'istruzione CREATE TABLE viene utilizzata per creare una nuova tabella in un database.

# Sintassi
CREATE TABLE table_name (
    column1 datatype,
    column2 datatype,
    column3 datatype,
   ....
);

I parametri di colonna specificano i nomi delle colonne della tabella.

Il parametro datatype specifica il tipo di dati che la colonna può contenere (ad esempio varchar, integer, date, ecc.).

Suggerimento: per una panoramica dei tipi di dati disponibili, consulta la nostra guida completa ai tipi di dati: [text](https://www.w3schools.com/sql/sql_datatypes.asp).

# Esempio di SQL CREATE TABLE
L'esempio seguente crea una tabella denominata "Persone" che contiene cinque colonne: PersonID, LastName, FirstName, Address e City:

CREATE TABLE Persons (
    PersonID int,
    LastName varchar(255),
    FirstName varchar(255),
    Address varchar(255),
    City varchar(255)
);

La colonna PersonID è di tipo int e conterrà un numero intero.
Le colonne LastName, FirstName, Address e City sono di tipo varchar e possono contenere caratteri; la lunghezza massima per questi campi è di 255 caratteri.

La tabella "Persone" vuota apparirà ora così:

PersonID	LastName	FirstName	Address	City

Suggerimento: la tabella "Persone" vuota può ora essere riempita con dati tramite l'istruzione SQL INSERT INTO.

# Crea una tabella utilizzando un'altra tabella
È anche possibile creare una copia di una tabella esistente utilizzando CREATE TABLE.
La nuova tabella ottiene le stesse definizioni di colonna. È possibile selezionare tutte le colonne o solo colonne specifiche.

Se si crea una nuova tabella utilizzando una tabella esistente, la nuova tabella verrà riempita con i valori esistenti nella vecchia tabella.

# Sintassi
CREATE TABLE new_table_name AS
    SELECT column1, column2,...
    FROM existing_table_name
    WHERE ....;

Il seguente codice SQL crea una nuova tabella denominata "TestTable" (che è una copia della tabella "Clienti"): 

CREATE TABLE TestTable AS
SELECT customername, contactname
FROM customers;


# L'istruzione SQL DROP TABLE
L'istruzione DROP TABLE viene utilizzata per eliminare una tabella esistente in un database.

# Sintassi
DROP TABLE table_name;

Nota : fare attenzione prima di eliminare una tabella. L'eliminazione di una tabella comporterà la perdita di tutte le informazioni in essa memorizzate!

# Esempio di SQL DROP TABLE
La seguente istruzione SQL elimina la tabella esistente "Shippers":

DROP TABLE Shippers;

# SQL TRUNCATE TABLE
L'istruzione TRUNCATE TABLE viene utilizzata per eliminare i dati all'interno di una tabella, ma non la tabella stessa.

# Sintassi
TRUNCATE TABLE table_name;


# Istruzione SQL ALTER TABLE
L'istruzione ALTER TABLE viene utilizzata per aggiungere, eliminare o modificare colonne in una tabella esistente.
L'istruzione ALTER TABLE viene utilizzata anche per aggiungere ed eliminare vari vincoli su una tabella esistente.

# ALTER TABLE - ADD Column
Per aggiungere una colonna in una tabella, utilizzare la seguente sintassi:

ALTER TABLE table_name
ADD column_name datatype;

Il seguente codice SQL aggiunge una colonna "Email" alla tabella "Clienti":

ALTER TABLE Customers
ADD Email varchar(255);

# ALTER TABLE - DROP COLUMN
Per eliminare una colonna in una tabella, utilizzare la seguente sintassi (notare che alcuni sistemi di database non consentono l'eliminazione di una colonna):

ALTER TABLE table_name
DROP COLUMN column_name;

Il seguente codice SQL elimina la colonna "Email" dalla tabella "Clienti":

ALTER TABLE Customers
DROP COLUMN Email;

# ALTER TABLE - RENAME COLUMN
Per rinominare una colonna in una tabella, utilizzare la seguente sintassi:

ALTER TABLE table_name
RENAME COLUMN old_name to new_name;

# ALTER TABLE - ALTER/MODIFICA TIPO DI DATI
Per modificare il tipo di dati di una colonna in una tabella, utilizzare la seguente sintassi:

ALTER TABLE table_name
MODIFY column_name datatype;

# Esempio di SQL ALTER TABLE
Guarda la tabella "Persone":

ID	LastName	FirstName	Address	        City
1	Hansen	    Ola	        Timoteivn 10	Sandnes
2	Svendson	Tove	    Borgvn 23	    Sandnes
3	Pettersen	Kari	    Storgt 20	    Stavanger

Ora vogliamo aggiungere una colonna denominata "Data di nascita" nella tabella "Persone".

Utilizziamo la seguente istruzione SQL:

ALTER TABLE Persons
ADD DateOfBirth date;

Si noti che la nuova colonna, "DateOfBirth", è di tipo data e conterrà una data. Il tipo di dati specifica il tipo di dati che la colonna può contenere. Per un riferimento completo a tutti i tipi di dati disponibili in MS Access, MySQL e SQL Server, consultare la nostra guida completa ai tipi di dati [text](https://www.w3schools.com/sql/sql_datatypes.asp).

La tabella "Persone" apparirà ora così:

ID	LastName	FirstName	Address	        City	    DateOfBirth
1	Hansen	    Ola	        Timoteivn 10	Sandnes	 
2	Svendson	Tove	    Borgvn 23	    Sandnes	 
3	Pettersen	Kari	    Storgt 20	    Stavanger

# Esempio di modifica del tipo di dati
Ora vogliamo modificare il tipo di dati della colonna denominata "DateOfBirth" nella tabella "Persone".
Utilizziamo la seguente istruzione SQL:

ALTER TABLE Persons
ALTER COLUMN DateOfBirth year;

Si noti che la colonna "Data di nascita" è ora di tipo anno e conterrà l'anno in un formato a due o quattro cifre.

# Esempio di DROP COLUMN
Successivamente, vogliamo eliminare la colonna denominata "DateOfBirth" nella tabella "Persone".
Utilizziamo la seguente istruzione SQL:

ALTER TABLE Persons
DROP COLUMN DateOfBirth;

La tabella "Persone" apparirà ora così:

ID	LastName	FirstName	Address	        City
1	Hansen	    Ola	        Timoteivn 10	Sandnes
2	Svendson	Tove	    Borgvn 23	    Sandnes
3	Pettersen	Kari	    Storgt 20	    Stavanger