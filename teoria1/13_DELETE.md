## L'istruzione SQL DELETE
L'istruzione DELETE viene utilizzata per eliminare i record esistenti in una tabella.

## Sintassi DELETE
DELETE FROM table_name WHERE condition;

Nota: fate attenzione quando eliminate i record in una tabella! Notate la clausola WHERE nell'istruzione DELETE. La clausola WHERE specifica quali record devono essere eliminati. Se omettete la clausola WHERE, tutti i record nella tabella verranno eliminati!

## Esempio SQL DELETE
La seguente istruzione SQL elimina il cliente "Alfreds Futterkiste" dalla tabella "Clienti":

Esempio
DELETE FROM Customers WHERE CustomerName='Alfreds Futterkiste';

## Elimina tutti i record
È possibile eliminare tutte le righe di una tabella senza eliminare la tabella stessa. Ciò significa che la struttura, gli attributi e gli indici della tabella rimarranno intatti:

DELETE FROM table_name;

La seguente istruzione SQL elimina tutte le righe nella tabella "Clienti", senza eliminare la tabella:

Esempio
DELETE FROM Customers;

## Elimina una tabella
Per eliminare completamente la tabella, utilizzare l'istruzione DROP TABLE:

Esempio
Rimuovere la tabella Clienti:

DROP TABLE Customers;