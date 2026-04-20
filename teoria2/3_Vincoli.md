# Vincoli SQL
I vincoli SQL vengono utilizzati per specificare le regole per i dati in una tabella.

# Vincoli di creazione SQL
I vincoli possono essere specificati quando la tabella viene creata con l'istruzione CREATE TABLE oppure dopo che la tabella viene creata con l'istruzione ALTER TABLE.

# Sintassi
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint,
    column3 datatype constraint,
    ....
);

# Vincoli SQL
I vincoli SQL vengono utilizzati per specificare le regole per i dati in una tabella.
I vincoli vengono utilizzati per limitare il tipo di dati che possono essere inseriti in una tabella. Ciò garantisce l'accuratezza e l'affidabilità dei dati nella tabella. In caso di violazione tra il vincolo e l'azione sui dati, l'azione viene interrotta.
I vincoli possono essere a livello di colonna o di tabella. I vincoli a livello di colonna si applicano a una colonna, mentre i vincoli a livello di tabella si applicano all'intera tabella.
In SQL vengono comunemente utilizzati i seguenti vincoli:

- NOT NULL- Assicura che una colonna non possa avere un valore NULL
- UNIQUE- Assicura che tutti i valori in una colonna siano diversi
- PRIMARY KEY- Una combinazione di a NOT NULL e UNIQUE. Identifica in modo univoco ogni riga in una tabella
- FOREIGN KEY - Impedisce azioni che potrebbero distruggere i collegamenti tra le tabelle
- CHECK- Assicura che i valori in una colonna soddisfino una condizione specifica
- DEFAULT- Imposta un valore predefinito per una colonna se non viene specificato alcun valore
- CREATE INDEX- Utilizzato per creare e recuperare dati dal database molto rapidamente


# NOT NULL Constraint
Per impostazione predefinita, una colonna può contenere valori NULL.
Il vincolo NOT NULL impone a una colonna di NON accettare valori NULL.
Ciò impone a un campo di contenere sempre un valore, il che significa che non è possibile inserire un nuovo record o aggiornare un record senza aggiungere un valore a questo campo.

# SQL NOT NULL su CREATE TABLE
Il seguente codice SQL garantisce che le colonne "ID", "Cognome" e "Nome" NON accetteranno valori NULL quando viene creata la tabella "Persone":

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255) NOT NULL,
    Age int
);

# SQL NOT NULL su ALTER TABLE
Per creare un vincolo NOT NULL sulla colonna "Età" quando la tabella "Persone" è già stata creata, utilizzare il seguente codice SQL:

ALTER TABLE Persons
MODIFY Age int NOT NULL;


# UNIQUE Constraint
Il vincolo UNIQUE garantisce che tutti i valori in una colonna siano diversi.
Entrambi i vincoli UNIQUE e PRIMARY KEY forniscono una garanzia di unicità per una colonna o un insieme di colonne.
Un vincolo PRIMARY KEY ha automaticamente un vincolo UNIQUE.
Tuttavia, è possibile avere molti vincoli UNIQUE per tabella, ma solo un vincolo PRIMARY KEY per tabella.

# Vincolo SQL UNIQUE su CREATE TABLE
Il seguente codice SQL crea un vincolo UNIQUE sulla colonna "ID" quando viene creata la tabella "Persone":
SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL UNIQUE,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int
);

Per nominare un vincolo UNIQUE e definirlo UNIQUE su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    CONSTRAINT UC_Person UNIQUE (ID,LastName)
);

# Vincolo SQL UNIQUE su ALTER TABLE
Per creare un vincolo UNIQUE sulla colonna "ID" quando la tabella è già stata creata, utilizzare il seguente codice SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD UNIQUE (ID);

Per nominare un vincolo UNIQUE e definirlo UNIQUE su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD CONSTRAINT UC_Person UNIQUE (ID,LastName);

# ELIMINARE un vincolo UNICO
Per eliminare un vincolo UNIQUE, utilizzare il seguente codice SQL:
SQL Server / Oracle / MS Access:

ALTER TABLE Persons
DROP CONSTRAINT UC_Person;


# PRIMARY KEY Constraint
Il vincolo PRIMARY KEY viene utilizzato per identificare in modo univoco ogni record in una tabella.
Le chiavi primarie devono contenere valori univoci e non possono contenere valori NULL.
Ogni tabella può avere una sola chiave primaria. La chiave primaria può essere una singola colonna o una combinazione di colonne.

# SQL PRIMARY KEY su CREATE TABLE
Il seguente codice SQL crea una riga PRIMARY KEY nella colonna "ID" quando viene creata la tabella "Persone":
SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL PRIMARY KEY,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int
);

Per definire un vincolo PRIMARY KEY su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    CONSTRAINT PK_Person PRIMARY KEY (ID,LastName)
);

Nota: nell'esempio precedente ce n'è una PRIMARY KEY(PK_Person). Tuttavia, il valore della chiave primaria è composto da due colonne (ID + Cognome).

# SQL PRIMARY KEY su ALTER TABLE
Per creare un vincolo PRIMARY KEY sulla colonna "ID" quando la tabella è già stata creata, utilizzare il seguente codice SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD PRIMARY KEY (ID);

Per definire un vincolo PRIMARY KEY su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD CONSTRAINT PK_Person PRIMARY KEY (ID,LastName);

Nota: se si desidera con ALTER TABLE aggiungere una chiave primaria, le colonne della chiave primaria devono essere state dichiarate con NOT NULL quando la tabella è stata creata per la prima volta.

# ELIMINARE un vincolo di CHIAVE PRIMARIA
Per eliminare un vincolo PRIMARY KEY, utilizzare il seguente codice SQL:
SQL Server / Oracle / MS Access:

ALTER TABLE Persons
DROP CONSTRAINT PK_Person;


# FOREIGN KEY Constraint
Il vincolo FOREIGN KEY viene utilizzato per impedire azioni che potrebbero distruggere i collegamenti tra le tabelle.
FOREIGN KEY è un campo (o una raccolta di campi) in una tabella che fa riferimento a un campo PRIMARY KEY in un'altra tabella.
La tabella con la chiave esterna è chiamata tabella figlia, mentre la tabella con la chiave primaria è chiamata tabella di riferimento o tabella padre.
Osservate le due tabelle seguenti:

Tabella delle persone:
PersonID	LastName	FirstName	Age
1	        Hansen	    Ola	        30
2	        Svendson	Tove	    23
3	        Pettersen	Kari	    20

Tabella degli ordini:
OrderID	    OrderNumber	    PersonID
1	        77895	        3
2	        44678	        3
3	        22456	        2
4	        24562	        1

Si noti che la colonna "PersonID" nella tabella "Ordini" punta alla colonna "PersonID" nella tabella "Persone".

La colonna "PersonID" nella tabella "Persone" è la PRIMARY KEY nella tabella "Persone".

La colonna "PersonID" nella tabella "Ordini" è una colonna FOREIGN KEY nella tabella "Ordini".

Il vincolo FOREIGN KEY impedisce l'inserimento di dati non validi nella colonna della chiave esterna, poiché devono essere uno dei valori contenuti nella tabella padre.

# SQL FOREIGN KEY su CREATE TABLE
Il seguente codice SQL crea una colonna FOREIGN KEY "PersonID" quando viene creata la tabella "Ordini":
SQL Server / Oracle / MS Access:

CREATE TABLE Orders (
    OrderID int NOT NULL PRIMARY KEY,
    OrderNumber int NOT NULL,
    PersonID int FOREIGN KEY REFERENCES Persons(PersonID)
);

Per consentire la denominazione di un vincolo FOREIGN KEY e per definire un vincolo FOREIGN KEY su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

CREATE TABLE Orders (
    OrderID int NOT NULL,
    OrderNumber int NOT NULL,
    PersonID int,
    PRIMARY KEY (OrderID),
    CONSTRAINT FK_PersonOrder FOREIGN KEY (PersonID)
    REFERENCES Persons(PersonID)
);

# SQL FOREIGN KEY su ALTER TABLE
Per creare un vincolo FOREIGN KEY sulla colonna "PersonID" quando la tabella "Ordini" è già stata creata, utilizzare il seguente codice SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Orders
ADD FOREIGN KEY (PersonID) REFERENCES Persons(PersonID);

Per consentire la denominazione di un vincolo FOREIGN KEY e per definire un vincolo FOREIGN KEY su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Orders
ADD CONSTRAINT FK_PersonOrder
FOREIGN KEY (PersonID) REFERENCES Persons(PersonID);

# ELIMINARE un vincolo di CHIAVE ESTERNA
Per eliminare un vincolo FOREIGN KEY, utilizzare il seguente codice SQL:
SQL Server / Oracle / MS Access:

ALTER TABLE Orders
DROP CONSTRAINT FK_PersonOrder;


# CHECK Constraint
Il vincolo CHECK viene utilizzato per limitare l'intervallo di valori che può essere inserito in una colonna.
Se si definisce un vincolo CHECK su una colonna, saranno consentiti solo determinati valori per tale colonna.
Se si definisce un vincolo CHECK su una tabella, è possibile limitare i valori in determinate colonne in base ai valori presenti in altre colonne della riga.

# SQL CHECK su CREATE TABLE
Il seguente codice SQL crea un vincolo CHECK sulla colonna "Età" quando viene creata la tabella "Persone". Il vincolo CHECK garantisce che l'età di una persona debba essere di 18 anni o più:
SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int CHECK (Age>=18)
);

Per consentire la denominazione di un vincolo CHECK e per definire un vincolo CHECK su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    City varchar(255),
    CONSTRAINT CHK_Person CHECK (Age>=18 AND City='Sandnes')
);

# SQL CHECK su ALTER TABLE
Per creare un vincolo CHECK sulla colonna "Età" quando la tabella è già stata creata, utilizzare il seguente codice SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD CHECK (Age>=18);

Per consentire la denominazione di un vincolo CHECK e per definire un vincolo CHECK su più colonne, utilizzare la seguente sintassi SQL:
MySQL / SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ADD CONSTRAINT CHK_PersonAge CHECK (Age>=18 AND City='Sandnes');

# DROP un vincolo CHECK
Per eliminare un vincolo CHECK, utilizzare il seguente codice SQL:
SQL Server / Oracle / MS Access:

ALTER TABLE Persons
DROP CONSTRAINT CHK_PersonAge;


# DEFAULT Constraint
Il vincolo DEFAULT viene utilizzato per impostare un valore predefinito per una colonna.
Se non viene specificato alcun altro valore, il valore predefinito verrà aggiunto a tutti i nuovi record.

# SQL DEFAULT su CREATE TABLE
Il seguente codice SQL imposta un vincolo DEFAULT per la colonna "Città" quando viene creata la tabella "Persone":
Il mio SQL / SQL Server / Oracle / MS Access:

CREATE TABLE Persons (
    ID int NOT NULL,
    LastName varchar(255) NOT NULL,
    FirstName varchar(255),
    Age int,
    City varchar(255) DEFAULT 'Sandnes'
);

Il vincolo DEFAULT può essere utilizzato anche per inserire valori di sistema, utilizzando funzioni come : GETDATE()

CREATE TABLE Orders (
    ID int NOT NULL,
    OrderNumber int NOT NULL,
    OrderDate date DEFAULT GETDATE()
);

# SQL DEFAULT su ALTER TABLE
Per creare un vincolo DEFAULT sulla colonna "Città" quando la tabella è già stata creata, utilizzare il seguente codice SQL:
Oracle:

ALTER TABLE Persons
MODIFY City DEFAULT 'Sandnes';

# ELIMINARE un vincolo DEFAULT
Per eliminare un vincolo DEFAULT, utilizzare il seguente codice SQL:
SQL Server / Oracle / MS Access:

ALTER TABLE Persons
ALTER COLUMN City DROP DEFAULT;


# Istruzione SQL CREATE INDEX
L'istruzione CREATE INDEX viene utilizzata per creare indici nelle tabelle.
Gli indici vengono utilizzati per recuperare i dati dal database più rapidamente rispetto ad altri metodi. Gli utenti non possono visualizzare gli indici, ma servono solo per velocizzare ricerche e query.

Nota: aggiornare una tabella con indici richiede più tempo rispetto a una tabella senza (perché anche gli indici necessitano di un aggiornamento). Pertanto, create indici solo sulle colonne che verranno cercate frequentemente.

# Sintassi CREATE INDEX
Crea un indice su una tabella. Sono consentiti valori duplicati:

CREATE INDEX index_name
ON table_name (column1, column2, ...);

# Sintassi CREATE UNIQUE INDEX
Crea un indice univoco su una tabella. Non sono ammessi valori duplicati:

CREATE UNIQUE INDEX index_name
ON table_name (column1, column2, ...);

Nota: la sintassi per la creazione degli indici varia a seconda del database. Pertanto: verifica la sintassi per la creazione degli indici nel tuo database.

# Esempio di CREATE INDEX
L'istruzione SQL seguente crea un indice denominato "idx_lastname" nella colonna "LastName" nella tabella "Persone":

CREATE INDEX idx_lastname
ON Persons (LastName);

Se si desidera creare un indice su una combinazione di colonne, è possibile elencare i nomi delle colonne tra parentesi, separati da virgole:

CREATE INDEX idx_pname
ON Persons (LastName, FirstName);

# Istruzione DROP INDEX
L'istruzione DROP INDEX viene utilizzata per eliminare un indice in una tabella.
DB2/Oracle:

DROP INDEX index_name;


# Campi AUTO INCREMENT
L'incremento automatico consente di generare automaticamente un numero univoco quando un nuovo record viene inserito in una tabella.
Spesso questo è il campo chiave primaria che vorremmo venisse creato automaticamente ogni volta che viene inserito un nuovo record.

# Sintassi per Oracle
Sarà necessario creare un campo di incremento automatico con l'oggetto sequenza (questo oggetto genera una sequenza numerica).
Utilizzare la seguente sintassi CREATE SEQUENCE:

CREATE SEQUENCE seq_person
MINVALUE 1
START WITH 1
INCREMENT BY 1
CACHE 10;

Il codice sopra crea un oggetto sequenza chiamato seq_person, che inizia con 1 e incrementa di 1. Memorizzerà inoltre nella cache fino a 10 valori per migliorare le prestazioni. L'opzione cache specifica quanti valori sequenza verranno memorizzati in memoria per un accesso più rapido.

Per inserire un nuovo record nella tabella "Persone", dovremo utilizzare la funzione nextval (questa funzione recupera il valore successivo dalla sequenza seq_person):

INSERT INTO Persons (Personid,FirstName,LastName)
VALUES (seq_person.nextval,'Lars','Monsen');

L'istruzione SQL precedente inserirà un nuovo record nella tabella "Persone". Alla colonna "Personid" verrà assegnato il numero successivo della sequenza seq_person. La colonna "Nome" verrà impostata su "Lars" e la colonna "Cognome" su "Monsen".


# Date SQL
La parte più difficile quando si lavora con le date è assicurarsi che il formato della data che si sta tentando di inserire corrisponda al formato della colonna della data nel database.

Finché i dati contengono solo la parte relativa alla data, le query funzioneranno come previsto. Tuttavia, se è coinvolta anche la parte relativa all'ora, la situazione diventa più complicata.

# Tipi di dati di data SQL
MySQL è dotato dei seguenti tipi di dati per memorizzare una data o un valore data/ora nel database:

- DATE- formato AAAA-MM-GG
- DATETIME- formato: AAAA-MM-GG HH:MI:SS
- TIMESTAMP- formato: AAAA-MM-GG HH:MI:SS
- YEAR- formato AAAA o AA

SQL Server è dotato dei seguenti tipi di dati per archiviare una data o un valore data/ora nel database:

- DATE- formato AAAA-MM-GG
- DATETIME- formato: AAAA-MM-GG HH:MI:SS
- SMALLDATETIME- formato: AAAA-MM-GG HH:MI:SS
- TIMESTAMP- formato: un numero univoco

Nota: i tipi di data vengono scelti per una colonna quando si crea una nuova tabella nel database!

# Lavorare con le date
Osserva la seguente tabella:

Tabella degli ordini:

OrderId	    ProductName	                OrderDate
1	        Geitost	                    2008-11-11
2	        Camembert Pierrot	        2008-11-09
3	        Mozzarella di Giovanni	    2008-11-11
4	        Mascarpone Fabioli	        2008-10-29

Ora vogliamo selezionare i record con OrderDate "2008-11-11" dalla tabella sopra.
Utilizziamo la seguente affermazione SELECT:

SELECT * FROM Orders WHERE OrderDate='2008-11-11'

Il set di risultati sarà simile al seguente:

OrderId	    ProductName	                OrderDate
1	        Geitost	                    2008-11-11
3	        Mozzarella di Giovanni	    2008-11-11

Nota: due date possono essere facilmente confrontate se non è coinvolta alcuna componente temporale!

Ora, supponiamo che la tabella "Ordini" abbia questo aspetto (notare la componente temporale aggiunta nella colonna "DataOrdine"):

OrderId	    ProductName	                OrderDate
1	        Geitost	                    2008-11-11 13:23:44
2	        Camembert Pierrot	        2008-11-09 15:45:21
3	        Mozzarella di Giovanni	    2008-11-11 11:12:01
4	        Mascarpone Fabioli	        2008-10-29 14:56:59

Se utilizziamo la stessa affermazione SELECT di cui sopra:

SELECT * FROM Orders WHERE OrderDate='2008-11-11'

Non otterremo alcun risultato! Questo perché la query cerca solo date senza parte temporale.

Suggerimento: per mantenere le tue query semplici e facili da gestire, non utilizzare componenti temporali nelle date, a meno che non sia strettamente necessario!
