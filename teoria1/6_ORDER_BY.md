## L'ordine SQL ORDER BY
La parola chiave ORDER BY viene utilizzata per ordinare il set di risultati in ordine crescente o decrescente.

Esempio
Ordina i prodotti per prezzo:

SELECT * FROM Products
ORDER BY Price;

## Sintassi
SELECT column1, column2, ...
FROM table_name
ORDER BY column1, column2, ... ASC|DESC;

## DESC
Per impostazione predefinita, la parola chiave ORDER BY ordina i record in ordine crescente. Per ordinarli in ordine decrescente, utilizzare la parola chiave DESC.

Esempio
Ordina i prodotti dal prezzo più alto a quello più basso:

SELECT * FROM Products
ORDER BY Price DESC;

## Ordina alfabeticamente
Per i valori stringa la parola chiave ORDER BY verrà ordinata alfabeticamente:

Esempio
Ordina i prodotti in ordine alfabetico per ProductName:

SELECT * FROM Products
ORDER BY ProductName;

## In ordine alfabetico DESC
Per ordinare la tabella in ordine alfabetico inverso, utilizzare la parola chiave DESC:

Esempio
Ordina i prodotti in base al ProductName in ordine inverso:

SELECT * FROM Products
ORDER BY ProductName DESC;

## ORDINA PER Più colonne
La seguente istruzione SQL seleziona tutti i clienti dalla tabella "Clienti", ordinandoli in base alla colonna "Paese" e alla colonna "NomeCliente". Ciò significa che ordina per Paese, ma se alcune righe hanno lo stesso Paese, le ordina per NomeCliente:

Esempio
SELECT * FROM Customers
ORDER BY Country, CustomerName;

## Utilizzo di ASC e DESC
La seguente istruzione SQL seleziona tutti i clienti dalla tabella "Clienti", ordinati in ordine crescente in base al "Paese" e in ordine decrescente in base alla colonna "NomeCliente":

Esempio
SELECT * FROM Customers
ORDER BY Country ASC, CustomerName DESC;