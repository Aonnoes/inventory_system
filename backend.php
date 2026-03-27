<?php
$conn = new mysqli("localhost", "root", "", "inventory_db");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$action = $_GET['action'] ?? '';

/* FETCH */
if ($action == "fetch") {
    $res = $conn->query("
        SELECT p.*, c.name as category, s.name as supplier
        FROM products p
        JOIN categories c ON p.category_id = c.id
        JOIN suppliers s ON p.supplier_id = s.id
    ");

    $data = [];
    while ($row = $res->fetch_assoc()) $data[] = $row;

    echo json_encode($data);
    exit;
}

/* ADD */
if ($action == "add") {
    $d = json_decode(file_get_contents("php://input"), true);

    $name = $conn->real_escape_string($d['name']);
    $qty = (int)$d['qty'];
    $price = (float)$d['price'];
    $spoil = (float)$d['spoil'];
    $category = (int)$d['category'];
    $supplier = (int)$d['supplier'];

    $sql = "INSERT INTO products
    (name, category_id, supplier_id, quantity, price, spoilage_rate)
    VALUES ('$name', $category, $supplier, $qty, $price, $spoil)";
    echo $conn->query($sql) ? "Added" : "Error";
    exit;
}

/* EDIT */
if ($action == "edit") {
    $d = json_decode(file_get_contents("php://input"), true);

    $id = (int)$d['id'];
    $name = $conn->real_escape_string($d['name']);
    $qty = (int)$d['qty'];
    $price = (float)$d['price'];

    $sql = "UPDATE products SET
        name='$name',
        quantity=$qty,
        price=$price
        WHERE id=$id";

    echo $conn->query($sql) ? "Updated" : "Error";
    exit;
}

/* DELETE */
if ($action == "delete") {
    $d = json_decode(file_get_contents("php://input"), true);
    $id = (int)$d['id'];

    echo $conn->query("DELETE FROM products WHERE id=$id") ? "Deleted" : "Error";
    exit;
}

/* COMPUTE PROLOG */
if ($action == "compute") {
    $res = $conn->query("SELECT name, quantity, spoilage_rate FROM products");
    $facts = "";
    while ($r = $res->fetch_assoc()) {
        $facts .= "item(" .
            strtolower($r['name']) . "," .
            $r['quantity'] . "," .
            $r['spoilage_rate'] . ").\n";
    }

    file_put_contents("temp.pl", $facts);

    $cmd = "\"C:\\Program Files\\swipl\\bin\\swipl.exe\" -s inventory.pl -g main -t halt.";
    $output = shell_exec($cmd);

    unlink("temp.pl");

    echo "<pre>$output</pre>";
    exit;
}

echo "Invalid Action";
?>