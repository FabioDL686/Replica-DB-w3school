Questo progetto nasce con l’obiettivo di ricreare il database utilizzato nel tutorial SQL del sito ufficiale di W3Schools, così da poter studiare ed eseguire localmente le query di esempio presenti nelle varie lezioni.

Poiché W3Schools non fornisce uno script SQL ufficiale per la creazione delle tabelle e dei dati utilizzati nel tutorial, il database è stato ricostruito partendo da un repository GitHub di un utente che ha riprodotto manualmente la struttura delle tabelle e i relativi dati di esempio.

Il codice SQL presente in questo progetto ha finalità esclusivamente didattiche.
Il database non è pensato per simulare un ambiente di produzione reale, ma per facilitare l’apprendimento e la sperimentazione delle principali query SQL. Per questo motivo, alcune best practice tipiche della progettazione di database reali sono state volutamente semplificate o omesse. Ad esempio, campi che in un contesto reale dovrebbero essere obbligatori (come il nome di un cliente) non sono definiti come NOT NULL.

- Tecnologie utilizzate:
1) Oracle Database XE
Database relazionale utilizzato per ospitare lo schema e i dati di esempio.
2) SQL (Oracle SQL)
Linguaggio utilizzato per la creazione delle tabelle, l’inserimento dei dati e l’esecuzione delle query.
3) Visual Studio Code
Editor di codice utilizzato per scrivere ed eseguire gli script SQL.
4) Oracle Developer Tools for VS Code
Estensione per la connessione e l’esecuzione di query su Oracle Database.

- Struttura del progetto
w3schooldb/
│
├── db/
│   ├── CREAZIONE_TABELLE.sql     # Creazione delle tabelle
│   └── INSERT_DATI.sql       # Inserimento dei dati di esempio
│
├── queries/
│   ├── QUERY.sql            # Query di esempio ed esercizi presenti sul sito ufficiale
|
├── teoria/
│   ├── files.md           # file markdown in cui viene spiegata la teoria di SQL
│
└── README.md                 # Documentazione del progetto
│
└── creazionedb.sql                 # per la creazione dello schema logico

- Come eseguire il progetto

Oracle Database XE installato e in esecuzione
Visual Studio Code
Estensione Oracle Developer Tools for VS Code

- Creazione dello schema (database logico)

Collegarsi a Oracle come utente amministratore (SYSTEM o SYS) ed eseguire:

- Connessione allo schema
Creare una nuova connessione in VS Code con i seguenti parametri:

Username: w3schooldb

Password: w3schooldb

Hostname: localhost

Port: 1521

Service Name: XEPDB1

- Creazione delle tabelle e inserimento dei dati
Una volta connessi come w3schooldb:

Eseguire lo script CREAZIONE_TABELLE.sql

Eseguire lo script INSERT_DATI.sql

Al termine, il database sarà pronto per l’esecuzione delle query di esempio, da fare nello script QUERY.sql.

- Note finali

Il database è stato adattato per Oracle SQL, quindi alcune differenze rispetto agli esempi originali, pensati per MySQL, sono state gestite. Il progetto è pensato per studio personale e sperimentazione, non per uso in produzione.