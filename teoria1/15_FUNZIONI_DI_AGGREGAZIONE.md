# Funzioni di aggregazione SQL
Una funzione di aggregazione è una funzione che esegue un calcolo su un insieme di valori e restituisce un singolo valore.

Le funzioni di aggregazione vengono spesso utilizzate con la clausola GROUP BY dell'istruzione SELECT. La clausola GROUP BY suddivide il set di risultati in gruppi di valori e la funzione di aggregazione può essere utilizzata per restituire un singolo valore per ciascun gruppo.

Le funzioni di aggregazione SQL più comunemente utilizzate sono:
- MIN()- restituisce il valore più piccolo all'interno della colonna selezionata
- MAX()- restituisce il valore più grande all'interno della colonna selezionata
- COUNT()- restituisce il numero di righe in un set
- SUM()- restituisce la somma totale di una colonna numerica
- AVG()- restituisce il valore medio di una colonna numerica
Le funzioni aggregate ignorano i valori nulli (tranne COUNT(*)).

----------------------------------------------------------------------------

# Le funzioni SQL MIN() e MAX()
La funzione MIN() restituisce il valore più piccolo della colonna selezionata.
La funzione MAX() restituisce il valore più grande della colonna selezionata.

# Esempio MIN
Trova il prezzo più basso nella colonna Prezzo:

SELECT MIN(Price)
FROM Products;

# Esempio MAX
Trova il prezzo più alto nella colonna Prezzo:

SELECT MAX(Price)
FROM Products;

# Sintassi
SELECT MIN(column_name)
FROM table_name
WHERE condition;

SELECT MAX(column_name)
FROM table_name
WHERE condition;

# Imposta nome colonna (alias)
Quando si utilizza MIN()o MAX(), la colonna restituita non avrà un nome descrittivo. Per assegnare un nome descrittivo alla colonna, utilizzare la parola chiave AS:

Esempio
SELECT MIN(Price) AS SmallestPrice
FROM Products;

# Utilizzare MIN() con GROUP BY
Qui utilizziamo la funzione MIN() e la clausola GROUP BY per restituire il prezzo più basso per ogni categoria nella tabella Prodotti:

Esempio
SELECT MIN(Price) AS SmallestPrice, CategoryID
FROM Products
GROUP BY CategoryID;

----------------------------------------------------------------------------

# La funzione COUNT()
La funzione COUNT() restituisce il numero di righe che corrispondono a un criterio specificato.

Esempio
Trova il numero totale di righe nella tabella Products:

SELECT COUNT(*)
FROM Products;

# Sintassi
SELECT COUNT(column_name)
FROM table_name
WHERE condition;

# Specifica colonna
È possibile specificare un nome di colonna al posto del simbolo asterisco (*).

Se si specifica un nome di colonna anziché (*), i valori NULL non verranno conteggiati.

Esempio
Trova il numero di prodotti in cui ProductName non è nullo:

SELECT COUNT(ProductName)
FROM Products;

# Aggiungi una clausola WHERE
È possibile aggiungere una clausola WHERE per specificare le condizioni:

Esempio
Trova il numero di prodotti in cui Price è maggiore di 20:

SELECT COUNT(ProductID)
FROM Products
WHERE Price > 20;

# Ignora i duplicati
È possibile ignorare i duplicati utilizzando la parola chiave DISTINCT nella funzione COUNT().

Se specificato DISTINCT, le righe con lo stesso valore per la colonna specificata verranno conteggiate come una.

Esempio
Quanti prezzi diversi ci sono nella tabella Products:

SELECT COUNT(DISTINCT Price)
FROM Products;

# Usa un alias
Assegnare un nome alla colonna conteggiata utilizzando la parola chiave AS.

Esempio
Assegna alla colonna il nome "Numero di record":

SELECT COUNT(*) AS "Number of records"
FROM Products;

# Utilizzare COUNT() con GROUP BY
Qui utilizziamo la funzione COUNT() e la clausola GROUP BY per restituire il numero di record per ciascuna categoria nella tabella Prodotti:

Esempio
SELECT COUNT(*) AS [Number of records], CategoryID
FROM Products
GROUP BY CategoryID;

----------------------------------------------------------------------------

# La funzione SUM()
La funzione SUM() restituisce la somma totale di una colonna numerica.

Esempio
Restituisce la somma di tutti i campi Quantity nella tabella OrderDetails:

SELECT SUM(Quantity)
FROM Order_Details;

# Sintassi
SELECT SUM(column_name)
FROM table_name
WHERE condition;

# Aggiungi una clausola WHERE
È possibile aggiungere una clausola WHERE per specificare le condizioni:

Esempio
Restituisce la somma del campo Quantity per il prodotto con ProductID 11:

SELECT SUM(Quantity)
FROM Order_Details
WHERE ProductId = 11;

# Usa un alias
Assegnare un nome alla colonna riepilogativa utilizzando la parola chiave AS.

Esempio
Assegna alla colonna il nome "totale":

SELECT SUM(Quantity) AS total
FROM Order_Details;

# Utilizzare SUM() con GROUP BY
Qui utilizziamo la funzione SUM() e la clausola GROUP BY per restituire la quantità per ogni OrderID nella tabella OrderDetails:

Esempio
SELECT OrderID, SUM(Quantity) AS "Total Quantity"
FROM Order_Details
GROUP BY OrderID;

# SUM() con un'espressione
Il parametro all'interno della funzione SUM() può anche essere un'espressione.

Se ipotizziamo che ogni prodotto nella colonna OrderDetails costi 10 dollari, possiamo trovare i guadagni totali in dollari moltiplicando ogni quantità per 10:

Esempio
Utilizzare un'espressione all'interno della SUM()funzione:

SELECT SUM(Quantity * 10)
FROM OrderDetails;

Possiamo anche unire la tabella OrderDetails alla tabella Products per trovare l'importo effettivo, invece di supporre che sia 10 dollari:

Esempio
Unisci OrderDetails con Products e usa SUM() per trovare l'importo totale:

SELECT SUM(Price * Quantity)
FROM OrderDetails
LEFT JOIN Products ON OrderDetails.ProductID = Products.ProductID;

----------------------------------------------------------------------------

# La funzione AVG()
La funzione AVG() restituisce il valore medio di una colonna numerica.

Esempio
Trova il prezzo medio di tutti i prodotti:

SELECT AVG(Price)
FROM Products;

# Nota: i valori NULL vengono ignorati.

# Sintassi
SELECT AVG(column_name)
FROM table_name
WHERE condition;

# Aggiungi una clausola WHERE
È possibile aggiungere una clausola WHERE per specificare le condizioni:

Esempio
Restituisci il prezzo medio dei prodotti nella categoria 1:

SELECT AVG(Price)
FROM Products
WHERE CategoryID = 1;

# Usa un alias
Assegnare un nome alla colonna AVG utilizzando la parola chiave AS.

Esempio
Assegna alla colonna il nome "prezzo medio":

SELECT AVG(Price) AS "average price"
FROM Products;

# Superiore alla media
Per elencare tutti i record con un prezzo superiore alla media, possiamo utilizzare la funzione AVG() in una sottoquery:

Esempio
Restituisci tutti i prodotti con un prezzo superiore al prezzo medio:

SELECT * FROM Products
WHERE price > (SELECT AVG(price) FROM Products);

# Utilizzare AVG() con GROUP BY
Qui utilizziamo la funzione AVG() e la clausola GROUP BY per restituire il prezzo medio per ogni categoria nella tabella Prodotti:

Esempio
SELECT AVG(Price) AS AveragePrice, CategoryID
FROM Products
GROUP BY CategoryID;