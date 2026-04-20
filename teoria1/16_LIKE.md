# L'operatore LIKE
L'operatore LIKE viene utilizzato in una clausola WHERE per cercare uno schema specificato in una colonna.

Ci sono due caratteri jolly spesso utilizzati insieme all'operatore LIKE:
- Il segno di percentuale % rappresenta zero, uno o più caratteri
- Il segno di sottolineatura _ rappresenta un singolo carattere

Esempio
Seleziona tutti i clienti che iniziano con la lettera "a":

SELECT * FROM Customers
WHERE CustomerName LIKE 'A%';

# Sintassi
SELECT column1, column2, ...
FROM table_name
WHERE columnN LIKE pattern;

# Il jolly _
Il carattere jolly _ rappresenta un singolo carattere.

Può essere qualsiasi carattere o numero, ma ogni _ rappresenta un solo carattere.

Esempio
Restituisce tutti i clienti di una città che inizia con 'L' seguita da un carattere jolly, quindi 'nd' e infine due caratteri jolly:

SELECT * FROM Customers
WHERE city LIKE 'L_nd__';

# Il jolly %
Il carattere jolly % rappresenta un numero qualsiasi di caratteri, anche zero.

Esempio
Restituisce tutti i clienti di una città che contiene la lettera 'L':

SELECT * FROM Customers
WHERE city LIKE '%L%';

# Inizia con
Per restituire i record che iniziano con una lettera o una frase specifica, aggiungere % alla fine della lettera o della frase.

Esempio
Restituisce tutti i clienti il ​​cui nome inizia con 'La':

SELECT * FROM Customers
WHERE CustomerName LIKE 'La%';

# Suggerimento: puoi anche combinare un numero qualsiasi di condizioni utilizzando gli operatori AND o OR.

Esempio
Restituisce tutti i clienti che iniziano con 'a' o iniziano con 'b':

SELECT * FROM Customers
WHERE CustomerName LIKE 'A%' OR CustomerName LIKE 'B%';

# Termina con
Per restituire i record che terminano con una lettera o una frase specifica, aggiungere % all'inizio della lettera o della frase.

Esempio
Restituisce tutti i clienti che terminano con 'a':

SELECT * FROM Customers
WHERE CustomerName LIKE '%a';

# Suggerimento: puoi anche combinare "inizia con" e "termina con":

Esempio
Restituisce tutti i clienti che iniziano con "b" e finiscono con "s":

SELECT * FROM Customers
WHERE CustomerName LIKE 'B%s';

# Contiene
Per restituire i record che contengono una lettera o una frase specifica, aggiungere il % a entrambi prima e dopo la lettera o la frase.

Esempio
Restituisce tutti i clienti che contengono la frase 'or'

SELECT * FROM Customers
WHERE CustomerName LIKE '%or%';

# Combina i caratteri jolly
Qualsiasi carattere jolly, come % e _, può essere utilizzato in combinazione con altri caratteri jolly.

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
Ritornano tutti i clienti dalla Spagna:

SELECT * FROM Customers
WHERE Country LIKE 'Spain';