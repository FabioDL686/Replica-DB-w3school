# L'operatore SQL UNION
L'operatore UNION viene utilizzato per combinare il set di risultati di due o più istruzioni SELECT.
L'operatore UNION rimuove automaticamente le righe duplicate dal set di risultati.

Requisiti per UNION:
- Ogni istruzione SELECT all'interno di UNION deve avere lo stesso numero di colonne
- Le colonne devono anche avere tipi di dati simili
- Anche le colonne in ogni istruzione SELECT devono essere nello stesso ordine

# Sintassi UNION
SELECT column_name(s) FROM table1
UNION
SELECT column_name(s) FROM table2;

Nota: i nomi delle colonne nel set di risultati sono solitamente uguali ai nomi delle colonne nella prima istruzione SELECT.

# Esempio di SQL UNION
La seguente istruzione SQL restituisce le città (solo valori distinti) sia dalla tabella "Clienti" che da quella "Fornitori":

Esempio
SELECT City FROM Customers
UNION
SELECT City FROM Suppliers
ORDER BY City;

Nota: se alcuni clienti o fornitori hanno la stessa città, ogni città verrà elencata una sola volta, perché con UNION vengono selezionati solo valori distinti. Utilizzalo UNION ALL anche per selezionare valori duplicati!

# SQL UNION con WHERE
La seguente istruzione SQL restituisce le città tedesche (solo valori distinti) sia dalla tabella "Clienti" che da quella "Fornitori":

Esempio
SELECT City, Country FROM Customers
WHERE Country='Germany'
UNION
SELECT City, Country FROM Suppliers
WHERE Country='Germany'
ORDER BY City;

# Un altro esempio di UNION
La seguente istruzione SQL elenca tutti i clienti e i fornitori:

Esempio
SELECT 'Customer' AS Type, ContactName, City, Country
FROM Customers
UNION
SELECT 'Supplier', ContactName, City, Country
FROM Suppliers;

Si noti il ​​"Tipo AS" qui sopra: è un alias. Gli alias SQL vengono utilizzati per assegnare un nome temporaneo a una tabella o a una colonna. Un alias esiste solo per la durata della query. Quindi, qui abbiamo creato una colonna temporanea denominata "Tipo", che indica se il contatto è un "Cliente" o un "Fornitore".

----------------------------------------------------------------------------

# UNION ALL
L'operatore UNION ALL viene utilizzato per combinare il set di risultati di due o più istruzioni SELECT.
L'operatore UNION ALL include tutte le righe di ogni istruzione, compresi eventuali duplicati.

Requisiti per UNION ALL: 
- Ogni istruzione SELECT all'interno di UNION ALL deve avere lo stesso numero di colonne
- Le colonne devono anche avere tipi di dati simili
- Anche le colonne in ogni istruzione SELECT devono essere nello stesso ordine

# Sintassi UNION ALL
Mentre l'operatore UNION rimuove i valori duplicati per impostazione predefinita, UNION ALL include valori duplicati:

SELECT column_name(s) FROM table1
UNION ALL
SELECT column_name(s) FROM table2;

Nota: i nomi delle colonne nel set di risultati sono solitamente uguali ai nomi delle colonne nella prima istruzione SELECT.

# Esempio SQL UNION ALL
La seguente istruzione SQL restituisce le città (anche i valori duplicati) sia dalla tabella "Clienti" che da quella "Fornitori":

Esempio
SELECT City FROM Customers
UNION ALL
SELECT City FROM Suppliers
ORDER BY City;

# SQL UNION ALL con WHERE
La seguente istruzione SQL restituisce le città tedesche (anche valori duplicati) sia dalla tabella "Clienti" che da quella "Fornitori":

Esempio
SELECT City, Country FROM Customers
WHERE Country='Germany'
UNION ALL
SELECT City, Country FROM Suppliers
WHERE Country='Germany'
ORDER BY City;