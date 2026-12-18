<?php

$host = "127.0.0.1";
$port = "3307";
$dbname = "delivery_service";
$charset = "utf8mb4";

$user = "dev";
$pass ="dev_secret_123";

try {
    $pdo = new PDO ("mysql:host=$host;port=$port;dbname=$dbname;charset=$charset", $user, $pass);

    $sql = "SELECT * FROM deliveries where id = ?";

    $stmt = $pdo->prepare($sql);

    $stmt->execute(["4"]);

    echo "connexion reusse <br>";

    $result = $stmt->fetch(PDO::FETCH_ASSOC);

    print_r ($result);

} catch (PDOException $error) {
    echo "Error: ". $error->getMessage();
}