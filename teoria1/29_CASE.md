# L'espressione SQL CASE
L'espressione CASE passa attraverso le condizioni e restituisce un valore quando la prima condizione è soddisfatta (come un'istruzione if-then-else). Quindi, quando una condizione è vera, interrompe la lettura e restituisce il risultato. Se nessuna condizione è vera, restituisce il valore nella clausola ELSE.

Se non c'è alcuna parte ELSE e nessuna condizione è vera, restituisce NULL.

# Sintassi CASE
CASE
    WHEN condition1 THEN result1
    WHEN condition2 THEN result2
    WHEN conditionN THEN resultN
    ELSE result
END;

# Esempi di CASE
Il seguente codice SQL esamina le condizioni e restituisce un valore quando viene soddisfatta la prima condizione:

Esempio
SELECT OrderID, Quantity,
CASE
    WHEN Quantity > 30 THEN 'The quantity is greater than 30'
    WHEN Quantity = 30 THEN 'The quantity is 30'
    ELSE 'The quantity is under 30'
END AS QuantityText
FROM OrderDetails;

Il seguente codice SQL ordina i clienti per città. Tuttavia, se Città è NULL, ordina per Paese:

Esempio
SELECT CustomerName, City, Country
FROM Customers
ORDER BY
(CASE
    WHEN City IS NULL THEN Country
    ELSE City
END);