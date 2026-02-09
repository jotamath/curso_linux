<?php
// Usando variáveis de ambiente (Best Practice)
$servername = getenv('DB_HOST') ?: "database";
$username   = getenv('DB_USER') ?: "root";
$password   = getenv('DB_PASS') ?: "Senha123";
$database   = getenv('DB_NAME') ?: "meubanco";

$link = new mysqli($servername, $username, $password, $database);

if (mysqli_connect_errno()) {
    die("Falha na conexão: " . mysqli_connect_error());
}

$valor_rand1 = rand(1, 999);
$valor_rand2 = bin2hex(random_bytes(4));
$host_name = gethostname();

$query = "INSERT INTO dados (AlunoID, Nome, Sobrenome, Endereco, Cidade, Host) 
          VALUES ('$valor_rand1', '$valor_rand2', '$valor_rand2', '$valor_rand2', '$valor_rand2', '$host_name')";

if ($link->query($query) === TRUE) {
    echo "<h1>Sucesso!</h1>";
    echo "Host que processou: " . $host_name;
} else {
    echo "Erro: " . $link->error;
}
?>