# SQL Injection
L'iniezione SQL è una tecnica di iniezione di codice che potrebbe distruggere il tuo database.
L'iniezione SQL è una delle tecniche di hacking web più diffuse.
L'iniezione SQL è l'inserimento di codice dannoso nelle istruzioni SQL, tramite l'input di una pagina web.

# SQL nelle pagine Web
L'iniezione SQL si verifica solitamente quando si chiede a un utente un input, come il suo nome utente/ID utente, e invece di un nome/ID, l'utente fornisce un'istruzione SQL che verrà eseguita inconsapevolmente sul database.

Diamo un'occhiata al seguente esempio, che crea un'istruzione SELECT aggiungendo una variabile (txtUserId) a una stringa di selezione. La variabile viene recuperata dall'input dell'utente (getRequestString):

txtUserId = getRequestString("UserId");
txtSQL = "SELECT * FROM Users WHERE UserId = " + txtUserId;

Il resto di questo capitolo descrive i potenziali pericoli derivanti dall'utilizzo dell'input dell'utente nelle istruzioni SQL.

# L'iniezione SQL basata su 1=1 è sempre vera
Diamo un'altra occhiata all'esempio precedente. Lo scopo originale del codice era creare un'istruzione SQL per selezionare un utente con un ID utente specificato.

Se non c'è nulla che impedisca a un utente di immettere un input "sbagliato", l'utente può immettere un input "intelligente" come questo:

ID utente: 105 OR 1=1

Quindi, l'istruzione SQL apparirà così:

SELECT * FROM Users WHERE UserId = 105 OR 1=1;

Il codice SQL sopra riportato è valido e restituirà TUTTE le righe della tabella "Utenti", poiché OR 1=1 è sempre VERO.
L'esempio sopra sembra pericoloso? Cosa succede se la tabella "Utenti" contiene nomi e password?
L'istruzione SQL sopra è molto simile a questa:

SELECT UserId, Name, Password FROM Users WHERE UserId = 105 or 1=1;

Un hacker potrebbe ottenere l'accesso a tutti i nomi utente e password presenti in un database semplicemente inserendo 105 OR 1=1 nel campo di input.

# L'iniezione SQL basata su ""="" è sempre vera
Ecco un esempio di accesso utente a un sito web:

Nome utente:
John Doe

Password:
myPass

Esempio
uName = getRequestString("username");
uPass = getRequestString("userpassword");

sql = 'SELECT * FROM Users WHERE Name ="' + uName + '" AND Pass ="' + uPass + '"'

Risultato
SELECT * FROM Users WHERE Name ="John Doe" AND Pass ="myPass"

Un hacker potrebbe ottenere l'accesso ai nomi utente e alle password in un database semplicemente inserendo " OR ""=" nella casella di testo del nome utente o della password:

Nome utente:
" or ""="

Password:
" or ""="

Il codice sul server creerà un'istruzione SQL valida come questa:

Risultato
SELECT * FROM Users WHERE Name ="" or ""="" AND Pass ="" or ""=""

Il codice SQL sopra riportato è valido e restituirà tutte le righe della tabella "Utenti", poiché OR ""="" è sempre TRUE.

# Iniezione SQL basata su istruzioni SQL in batch 
La maggior parte dei database supporta istruzioni SQL in batch.
Un batch di istruzioni SQL è un gruppo di due o più istruzioni SQL, separate da punto e virgola.
L'istruzione SQL seguente restituirà tutte le righe della tabella "Utenti", quindi eliminerà la tabella "Fornitori".

Esempio
SELECT * FROM Users; DROP TABLE Suppliers

Osservate il seguente esempio:

Esempio
txtUserId = getRequestString("UserId");
txtSQL = "SELECT * FROM Users WHERE UserId = " + txtUserId;

E il seguente input:

ID utente: 105; DROP TABLE Suppliers

L'istruzione SQL valida sarebbe simile a questa:

Risultato
SELECT * FROM Users WHERE UserId = 105; DROP TABLE Suppliers;

# Utilizzare i parametri SQL per la protezione
Per proteggere un sito web dall'iniezione SQL, è possibile utilizzare i parametri SQL.
I parametri SQL sono valori che vengono aggiunti a una query SQL in fase di esecuzione, in modo controllato.

Esempio ASP.NET Razor

txtUserId = getRequestString("UserId");
txtSQL = "SELECT * FROM Users WHERE UserId = @0";
db.Execute(txtSQL,txtUserId);

Si noti che i parametri sono rappresentati nell'istruzione SQL da un marcatore @.
Il motore SQL controlla ogni parametro per assicurarsi che sia corretto per la sua colonna e che venga trattato letteralmente e non come parte del codice SQL da eseguire.

Un altro esempio

txtNam = getRequestString("CustomerName");
txtAdd = getRequestString("Address");
txtCit = getRequestString("City");
txtSQL = "INSERT INTO Customers (CustomerName,Address,City) Values(@0,@1,@2)";
db.Execute(txtSQL,txtNam,txtAdd,txtCit);

# Esempi
Gli esempi seguenti mostrano come creare query parametriche in alcuni linguaggi web comuni.

# SELECT STATEMENT IN ASP.NET:

txtUserId = getRequestString("UserId");
sql = "SELECT * FROM Customers WHERE CustomerId = @0";
command = new SqlCommand(sql);
command.Parameters.AddWithValue("@0",txtUserId);
command.ExecuteReader();

# INSERT INTO STATEMENT IN ASP.NET:

txtNam = getRequestString("CustomerName");
txtAdd = getRequestString("Address");
txtCit = getRequestString("City");
txtSQL = "INSERT INTO Customers (CustomerName,Address,City) Values(@0,@1,@2)";
command = new SqlCommand(txtSQL);
command.Parameters.AddWithValue("@0",txtNam);
command.Parameters.AddWithValue("@1",txtAdd);
command.Parameters.AddWithValue("@2",txtCit);
command.ExecuteNonQuery();

# INSERT INTO STATEMENT IN PHP:

$stmt = $dbh->prepare("INSERT INTO Customers (CustomerName,Address,City)
VALUES (:nam, :add, :cit)");
$stmt->bindParam(':nam', $txtNam);
$stmt->bindParam(':add', $txtAdd);
$stmt->bindParam(':cit', $txtCit);
$stmt->execute();