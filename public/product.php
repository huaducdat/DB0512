<?php
require_once '../database/Database.php';
$config = require '../config/db_config.php';
$db = new Database($config);
$pdo = $db->connect();

require_once '../modules/Product.php';
$productModel = new Product($pdo);

$limit = 10;
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
$keyword = isset($_GET['q']) ? trim($_GET['q']) : '';
$offset = ($page - 1) * $limit;
$totalProducts = $productModel->countProducts($keyword);
$totalPages = ceil($totalProducts / $limit);

$products = $productModel->getProducts($keyword, $limit, $offset);
?>


<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UFT-8">
    <title>Product List</title>
    <style>
        body {
            font-family: Arial;
            margin: 40px;
        }

        .product {
            border: 1px solid #ccc;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 8px;
        }

        .pagination a {
            margin: 0 5px;
            padding: 6px 10px;
            border: 1px solid #ddd;
            text-decoration: none;
            border-radius: 4px;
        }

        .pagination a,
        :active {
            background: #007bff;
            color: white;
        }

        form {
            margin-bottom: 20px;
        }
    </style>
</head>

<body>
    <h2>PRODUCT LIST</h2>
    <form action="" method="get">
        <input type="text" name="q" placeholder="Search..." value="<?= htmlspecialchars($keyword) ?>">
        <button type="submit">Search</button>
    </form>
    <?php foreach ($products as $p): ?>
        <div class="product">
            <h3><?= htmlspecialchars($p['title']) ?></h3>
            <img src="image/<?= htmlspecialchars($p['thumbnail']) ?>" alt="" width="120">
            <p><b>Price:</b><?= $p['price'] ?></p>
            <p><?= htmlspecialchars($p['content']) ?></p>
            <small>Created Date: <?= $p['created_at'] ?></small>
        </div>
    <?php endforeach; ?>

    <div class="pagination">
        <?php for ($i = 1; $i <= $totalPages; $i++): ?>
            <a href="?page=<?= $i ?>&q=<?= urlencode($keyword) ?>" class="<?= $i == $page ? 'active' : '' ?>">
                <?= $i ?>
            </a>
        <?php endfor; ?>
    </div>
</body>

</html>