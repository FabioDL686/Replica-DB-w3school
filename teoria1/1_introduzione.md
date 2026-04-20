SQL è un linguaggio standard per l'accesso e la manipolazione dei database.

## Che cos'è SQL?
- SQL sta per Structured Query Language
- SQL consente di accedere e manipolare i database
- SQL è diventato uno standard dell'American National Standards Institute (ANSI) nel 1986 e dell'International Organization for Standardization (ISO) nel 1987

## Cosa può fare SQL?
- SQL può eseguire query su un database
- SQL può recuperare dati da un database
- SQL può inserire record in un database
- SQL può aggiornare i record in un database
- SQL può eliminare i record da un database
- SQL può creare nuovi database
- SQL può creare nuove tabelle in un database
- SQL può creare procedure memorizzate in un database
- SQL può creare viste in un database
- SQL può impostare autorizzazioni su tabelle, procedure e viste

## SQL è uno standard, MA...
Sebbene SQL sia uno standard ANSI/ISO, esistono diverse versioni del linguaggio SQL.
Tuttavia, per essere conformi allo standard ANSI, tutti supportano almeno i comandi principali (come SELECT, UPDATE, DELETE, INSERT, WHERE) in modo simile.

Nota: la maggior parte dei programmi di database SQL dispone anche di estensioni proprietarie, oltre allo standard SQL!

## Utilizzo di SQL nel tuo sito web
Per creare un sito web che mostri i dati di un database, avrai bisogno di:
- Un programma di database RDBMS (ad esempio MS Access, SQL Server, MySQL)
- Per utilizzare un linguaggio di scripting lato server, come PHP o ASP
- Per utilizzare SQL per ottenere i dati desiderati
- Per utilizzare HTML/CSS per definire lo stile della pagina

## RDBMS
RDBMS è l'acronimo di Relational Database Management System.
RDBMS è la base di SQL e di tutti i moderni sistemi di database quali MS SQL Server, IBM DB2, Oracle, MySQL e Microsoft Access.
I dati in un RDBMS sono memorizzati in oggetti di database chiamati tabelle. Una tabella è una raccolta di voci di dati correlate ed è composta da colonne e righe.

Guarda la tabella "Clienti":
Esempio
SELECT * FROM Customers;

Ogni tabella è suddivisa in entità più piccole chiamate campi. I campi nella tabella Clienti sono costituiti da ID Cliente, Nome Cliente, Nome Contatto, Indirizzo, Città, Codice Postale e Paese. Un campo è una colonna di una tabella progettata per contenere informazioni specifiche su ogni record della tabella.
Un record, chiamato anche riga, è ogni singola voce presente in una tabella. Ad esempio, la tabella Clienti di cui sopra contiene 91 record. Un record è un'entità orizzontale in una tabella.
Una colonna è un'entità verticale in una tabella che contiene tutte le informazioni associate a un campo specifico in una tabella.