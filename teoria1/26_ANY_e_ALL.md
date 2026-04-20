# Gli operatori SQL ANY e ALL
Gli operatori ANY e ALL consentono di eseguire un confronto tra un singolo valore di colonna e un intervallo di altri valori.

# L'operatore ANY
L'operatore ANY:
- restituisce un valore booleano come risultato
- restituisce TRUE se QUALSIASI dei valori della sottoquery soddisfa la condizione
- ANY significa che la condizione sarà vera se l'operazione è vera per uno qualsiasi dei valori nell'intervallo.

# ANY sintassi
SELECT column_name(s)
FROM table_name
WHERE column_name operator ANY
  (SELECT column_name
  FROM table_name
  WHERE condition);

Nota: l' operatore deve essere un operatore di confronto standard (=, <>, !=, >, >=, < o <=).

# L'operatore ALL
L'operatore ALL:
- restituisce un valore booleano come risultato
- restituisce TRUE se TUTTI i valori della sottoquery soddisfano la condizione
- viene utilizzato con le istruzioni SELECT, WHERE e HAVING
- ALL significa che la condizione sarà vera solo se l'operazione è vera per tutti i valori nell'intervallo. 

# Sintassi ALL con SELECT
SELECT ALL column_name(s)
FROM table_name
WHERE condition;

# ALL la sintassi con WHERE o HAVING
SELECT column_name(s)
FROM table_name
WHERE column_name operator ALL
  (SELECT column_name
  FROM table_name
  WHERE condition);

Nota: l' operatore deve essere un operatore di confronto standard (=, <>, !=, >, >=, < o <=).

# Esempi ANY
La seguente istruzione SQL elenca ProductName se trova QUALSIASI record nella tabella OrderDetails con Quantità uguale a 10 (ciò restituirà TRUE perché la colonna Quantità ha alcuni valori pari a 10):

Esempio
SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM OrderDetails
  WHERE Quantity = 10);

La seguente istruzione SQL elenca ProductName se trova QUALSIASI record nella tabella OrderDetails con Quantità maggiore di 99 (restituirà TRUE perché la colonna Quantità ha alcuni valori maggiori di 99):

Esempio
SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM OrderDetails
  WHERE Quantity > 99);

La seguente istruzione SQL elenca ProductName se trova QUALSIASI record nella tabella OrderDetails con Quantità maggiore di 1000 (restituirà FALSE perché la colonna Quantità non ha valori maggiori di 1000):

Esempio
SELECT ProductName
FROM Products
WHERE ProductID = ANY
  (SELECT ProductID
  FROM OrderDetails
  WHERE Quantity > 1000);

# Esempi ALL
La seguente istruzione SQL elenca TUTTI i nomi dei prodotti:

Esempio
SELECT ALL ProductName
FROM Products
WHERE TRUE;

La seguente istruzione SQL elenca ProductName se TUTTI i record nella tabella OrderDetails hanno Quantità uguale a 10. Ovviamente restituirà FALSE perché la colonna Quantità ha molti valori diversi (non solo il valore 10):

Esempio
SELECT ProductName
FROM Products
WHERE ProductID = ALL
  (SELECT ProductID
  FROM OrderDetails
  WHERE Quantity = 10);

In sintesi, con ANY la condizione deve essere vera almeno per un valore, con ALL la condizione deve essere vera per forza per tutti i valori.