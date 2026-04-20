# L'istruzione SQL CREATE DATABASE
L'istruzione CREATE DATABASE viene utilizzata per creare un nuovo database SQL.

# Sintassi
CREATE DATABASE databasename;

# Esempio di CREATE DATABASE
La seguente istruzione SQL crea un database denominato "testDB":

CREATE DATABASE testDB;

Suggerimento: assicurati di avere i privilegi di amministratore prima di creare un database. Una volta creato un database, puoi verificarlo nell'elenco dei database con il seguente comando SQL: 
- SHOW DATABASES;


# L'istruzione SQL DROP DATABASE
L'istruzione DROP DATABASE viene utilizzata per eliminare un database SQL esistente.

# Sintassi
DROP DATABASE databasename;

Nota: fare attenzione prima di eliminare un database. L'eliminazione di un database comporterà la perdita di tutte le informazioni in esso memorizzate!

# Esempio di DROP DATABASE
La seguente istruzione SQL elimina il database esistente "testDB":

DROP DATABASE testDB;

Suggerimento: assicurati di avere i privilegi di amministratore prima di eliminare un database. Una volta eliminato un database, puoi controllarlo nell'elenco dei database con il seguente comando SQL: 
- SHOW DATABASES;


# L'istruzione SQL BACKUP DATABASE (NON ESISTE IN ORACLE)
L'istruzione BACKUP DATABASE viene utilizzata in SQL Server per creare un backup completo di un database SQL esistente.

# Sintassi
BACKUP DATABASE databasename
TO DISK = 'filepath';

# L'istruzione SQL BACKUP WITH DIFFERENTIAL
Un backup differenziale esegue il backup solo delle parti del database che sono state modificate dall'ultimo backup completo del database.

# Sintassi
BACKUP DATABASE databasename
TO DISK = 'filepath'
WITH DIFFERENTIAL;

# Esempio di BACKUP DEL DATABASE
La seguente istruzione SQL crea un backup completo del database esistente "testDB" sul disco D:

BACKUP DATABASE testDB
TO DISK = 'D:\backups\testDB.bak';

Suggerimento: esegui sempre il backup del database su un'unità diversa da quella in cui si trova il database stesso. In questo modo, in caso di crash del disco, non perderai il file di backup insieme al database.

# BACKUP CON DIFFERENZIALE Esempio
La seguente istruzione SQL crea un backup differenziale del database "testDB":

BACKUP DATABASE testDB
TO DISK = 'D:\backups\testDB.bak'
WITH DIFFERENTIAL;

Suggerimento: un backup differenziale riduce i tempi di backup (poiché viene eseguito il backup solo delle modifiche).