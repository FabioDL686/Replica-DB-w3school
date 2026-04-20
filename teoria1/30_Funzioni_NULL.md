# Funzioni SQL NULL
# IFNULL(), ISNULL(), COALESCE(), and NVL()
Osserva la seguente tabella "Prodotti":

P_Id	ProductName	    UnitPrice	UnitsInStock	UnitsOnOrder
1	    Jarlsberg	    10.45	    16	            15
2	    Mascarpone	    32.56	    23	 
3	    Gorgonzola	    15.67	    9	            20

Supponiamo che la colonna "UnitsOnOrder" sia facoltativa e possa contenere valori NULL.

Osserva la seguente istruzione SELECT:
SELECT ProductName, UnitPrice * (UnitsInStock + UnitsOnOrder)
FROM Products;

Nell'esempio precedente, se uno qualsiasi dei valori "UnitsOnOrder" è NULL, il risultato sarà NULL.

# Soluzione per Oracle
La funzione NVL() ottiene lo stesso risultato:

SELECT ProductName, UnitPrice * (UnitsInStock + NVL(UnitsOnOrder, 0))
FROM Products;

oppure possiamo usare la funzione COALESCE() in questo modo:

SELECT ProductName, UnitPrice * (UnitsInStock + COALESCE(UnitsOnOrder, 0))
FROM Products;