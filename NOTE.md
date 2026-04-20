## INSERT MULTIPLE CON ID AUTO INCREMENTATI
-- Verificare il vincolo:
-- Per capire esattamente quale colonna sta bloccando l'inserimento, si può lanciare questa query 
-- per vedere a quale campo corrisponde quel codice errore (SYS_C008261):
SELECT column_name 
FROM all_cons_columns 
WHERE constraint_name = 'SYS_C008261';

-- NOTA TECNICA: In Oracle, il comando INSERT ALL può causare errori ORA-00001 su tabelle con 
-- colonne IDENTITY/Autoincrementali (es. CustomerID). Questo accade perché la logica di 
-- autoincremento non sempre si allinea correttamente durante un inserimento multiplo massivo.
-- SOLUZIONE: Per usare INSERT ALL senza errori, è necessario forzare manualmente gli ID 
-- oppure utilizzare INSERT INTO singole.

-- WORKAROUND ERRORE ORA-00001: La INSERT ALL fallisce su tabelle autoincrementali poiché
-- il generatore di sequenze (Sequence) non incrementa correttamente il contatore per ogni 
-- riga del blocco VALUES in un'unica transazione. 
-- Per risolvere: Forzare l'inserimento manuale del CustomerID nel blocco INSERT ALL.

## COMMIT / ROLLBACK
Regola in Oracle:
Tutte queste operazioni non sono permanenti finché non fai COMMIT:

INSERT
UPDATE
DELETE
MERGE

Se:
- chiudi la sessione
- perdi la connessione
- chiudi VS Code

Oracle fa ROLLBACK automatico

Quando NON serve il commit?

Solo per:
- SELECT

Le query di lettura non aprono transazioni.


Occhio a questa trappola Oracle:

I comandi DDL fanno COMMIT implicito, prima e dopo:
- CREATE TABLE
- ALTER TABLE
- DROP TABLE
- TRUNCATE

Quindi se fai:

UPDATE Customers SET City = 'Roma';
CREATE TABLE Prova (ID NUMBER);

👉 l’UPDATE viene committato automaticamente, anche senza COMMIT.


Best practice (soprattutto per esercizi)
✔ Quando vuoi salvare
COMMIT;

❌ Quando stai solo testando
ROLLBACK;

Workflow consigliato:
-- fai UPDATE / INSERT / DELETE
-- controlli con SELECT
COMMIT;  -- solo quando sei sicuro

Riassunto 
Operazione	Serve COMMIT?
SELECT	    ❌ No
INSERT	    ✅ Sì
UPDATE	    ✅ Sì
DELETE	    ✅ Sì
DDL	        ⚠️ Commit automatico


## DELETE / TRUNCATE
Caratteristica	        DELETE	                            TRUNCATE
Velocità	            Lento (riga per riga)	            Velocissimo
Rollback	            Sì, possibile	                    No, è definitivo
Trigger	                Attiva i trigger ON DELETE	        Non attiva alcun trigger
Spazio su disco	        Non lo libera subito	            Lo libera immediatamente


## Per tutti i riferimenti di SQL:
[Parole chiave](https://www.w3schools.com/sql/sql_ref_keywords.asp)
[Funzioni](https://www.w3schools.com/sql/sql_ref_mysql.asp)
[Funzioni SQL Server](https://www.w3schools.com/sql/sql_ref_sqlserver.asp)
[Funzioni MS Access](https://www.w3schools.com/sql/sql_ref_msaccess.asp)
[Riferimenti rapidi](https://www.w3schools.com/sql/sql_quickref.asp)