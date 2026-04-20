## Che cos'è un valore NULL?
Un campo con un valore NULL è un campo senza valore.

Se un campo in una tabella è facoltativo, è possibile inserire un nuovo record o aggiornare un record senza aggiungere un valore a questo campo. In tal caso, il campo verrà salvato con un valore NULL.

Nota: un valore NULL è diverso da un valore zero o da un campo che contiene spazi. Un campo con un valore NULL è un campo lasciato vuoto durante la creazione del record!

## Come testare i valori NULL?
Non è possibile verificare i valori NULL con operatori di confronto quali =, < o <>.

Dovremo invece usare gli operatori IS NULL e IS NOT NULL.

## Sintassi IS NULL
SELECT column_names
FROM table_name
WHERE column_name IS NULL;

## Sintassi IS NOT NULL
SELECT column_names
FROM table_name
WHERE column_name IS NOT NULL;

## L'operatore IS NULL
L' operatore IS NULL viene utilizzato per verificare la presenza di valori vuoti (valori NULL).

Il seguente codice SQL elenca tutti i clienti con un valore NULL nel campo "Indirizzo":

Esempio
SELECT CustomerName, ContactName, Address
FROM Customers
WHERE Address IS NULL;

Suggerimento: utilizzare sempre IS NULL per cercare valori NULL.

## L'operatore IS NOT NULL
L'operatore IS NOT NULL viene utilizzato per verificare la presenza di valori non vuoti (valori NOT NULL).

Il seguente codice SQL elenca tutti i clienti con un valore nel campo "Indirizzo":

Esempio
SELECT CustomerName, ContactName, Address
FROM Customers
WHERE Address IS NOT NULL;

