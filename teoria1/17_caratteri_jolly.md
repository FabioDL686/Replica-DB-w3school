# Caratteri jolly SQL
Un carattere jolly viene utilizzato per sostituire uno o più caratteri in una stringa.

I caratteri jolly vengono utilizzati con l' operatore LIKE. L' operatore LIKE viene utilizzato in una clausola WHERE per cercare un pattern specificato in una colonna.

Esempio
Restituisce tutti i clienti che iniziano con la lettera 'a':

SELECT * FROM Customers
WHERE CustomerName LIKE 'A%';

Simbolo     Descrizione
%	        Rappresenta zero o più caratteri
_	        Reppresenta un singolo carattere
[]	        Rappresenta qualsiasi singolo carattere all'interno delle parentesi *
^	        Rappresenta qualsiasi carattere non tra parentesi *
-	        Rappresenta qualsiasi singolo carattere all'interno dell'intervallo specificato *
{}	        Rappresenta qualsiasi carattere di escape **

    * Non supportato nei database PostgreSQL e MySQL.
    ** Supportato solo nei database Oracle.

# Utilizzo del carattere jolly %
Il carattere jolly % rappresenta un numero qualsiasi di caratteri, anche zero.

Esempio
Restituisce tutti i clienti che terminano con il modello 'es':

SELECT * FROM Customers
WHERE CustomerName LIKE '%es';

Esempio
Restituisce tutti i clienti che contengono il modello 'mer':

SELECT * FROM Customers
WHERE CustomerName LIKE '%mer%';

# Utilizzo del carattere jolly _
Il carattere jolly _ rappresenta un singolo carattere.

Può essere qualsiasi carattere o numero, ma ogni _ rappresenta un solo carattere.

Esempio
Restituisce tutti i clienti in cui City inizia con un carattere qualsiasi, seguito da "ondon":

SELECT * FROM Customers
WHERE City LIKE '_ondon';

Esempio
Restituisce tutti i clienti in cui City inizia con "L", seguito da 3 caratteri qualsiasi e che termina con "on":

SELECT * FROM Customers
WHERE City LIKE 'L___on';

# Utilizzo del carattere jolly []
Il carattere jolly [] restituisce un risultato se uno qualsiasi dei caratteri al suo interno trova una corrispondenza.

Esempio
Restituisci tutti i clienti che iniziano con "b", "s" o "p":

SELECT * FROM Customers
WHERE CustomerName LIKE '[bsp]%';

# Utilizzo del carattere jolly -
Il carattere jolly - consente di specificare un intervallo di caratteri al suo interno [].

Esempio
Restituisci tutti i clienti che iniziano con "a", "b", "c", "d", "e" o "f":

SELECT * FROM Customers
WHERE CustomerName LIKE '[a-f]%';

# Combina i caratteri jolly
Qualsiasi carattere jolly, come % e _ , può essere utilizzato in combinazione con altri caratteri jolly.

Esempio
Restituisce tutti i clienti che iniziano con "a" e sono lunghi almeno 3 caratteri:

SELECT * FROM Customers
WHERE CustomerName LIKE 'a__%';

Esempio
Restituisce tutti i clienti che hanno "r" nella seconda posizione:

SELECT * FROM Customers
WHERE CustomerName LIKE '_r%';

# Senza carattere jolly
Se non viene specificato alcun carattere jolly, la frase deve avere una corrispondenza esatta per restituire un risultato.

Esempio
Ritorna tutti i clienti dalla Spagna:

SELECT * FROM Customers
WHERE Country LIKE 'Spain';