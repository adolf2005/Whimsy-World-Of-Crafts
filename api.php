<?php
// api.php — simple REST endpoint for saving WhatsApp orders
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

$host = 'localhost'; $db = 'whimsy_world';
$user = 'root';       $pass = '';

try {
  $pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8mb4",
                 $user, $pass,
                 [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
} catch (Exception $e) {
  http_response_code(500);
  echo json_encode(['error' => 'DB connection failed']);
  exit;
}

$action = $_GET['action'] ?? '';

// GET /api.php?action=products
if ($action === 'products') {
  $rows = $pdo->query("SELECT * FROM products ORDER BY category, name")->fetchAll(PDO::FETCH_ASSOC);
  echo json_encode($rows);
  exit;
}

// POST /api.php?action=order
if ($action === 'order' && $_SERVER['REQUEST_METHOD'] === 'POST') {
  $data = json_decode(file_get_contents('php://input'), true);
  if (!$data || empty($data['items'])) {
    http_response_code(400);
    echo json_encode(['error' => 'No items']);
    exit;
  }
  try {
    $pdo->beginTransaction();

    $ref = 'WWC-' . date('Ymd-His') . '-' . rand(100,999);
    $stmt = $pdo->prepare(
      "INSERT INTO orders (order_ref, customer_name, customer_phone,
                           customer_email, total_amount, channel, notes)
       VALUES (?,?,?,?,?, 'whatsapp', ?)"
    );
    $stmt->execute([
      $ref,
      $data['customer']['name']    ?? 'WhatsApp customer',
      $data['customer']['phone']   ?? '',
      $data['customer']['email']   ?? '',
      $data['total']               ?? 0,
      $data['notes']               ?? null
    ]);
    $orderId = $pdo->lastInsertId();

    $itemStmt = $pdo->prepare(
      "INSERT INTO order_items (order_id, product_id, quantity, unit_price,
                                size_chosen, custom_name)
       VALUES (?,?,?,?,?,?)"
    );
    foreach ($data['items'] as $it) {
      $itemStmt->execute([
        $orderId, $it['id'], $it['qty'], $it['price'],
        $it['size'] ?? null, $it['custom'] ?? null
      ]);
    }
    $pdo->commit();
    echo json_encode(['ok' => true, 'order_ref' => $ref]);
  } catch (Exception $e) {
    $pdo->rollBack();
    http_response_code(500);
    echo json_encode(['error' => $e->getMessage()]);
  }
  exit;
}

http_response_code(404);
echo json_encode(['error' => 'Unknown action']);
