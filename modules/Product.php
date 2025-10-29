<?php
class Product
{
    private $pdo;

    public function __construct($pdo)
    {
        $this->pdo = $pdo;
    }
    public function getProducts($keyword = '', $limit = 10, $offset = 0)
    {
        $sql = "SELECT * FROM product WHERE 1";
        if (!empty($keyword)) {
            $sql .= " AND (title LIKE :kw OR content LIKE :kw)";
        }
        $sql .= " ORDER BY id DESC LIMIT :offset, :limit";
        $stmt = $this->pdo->prepare($sql);
        if (!empty($keyword)) {
            $stmt->bindValue(':kw', "%$keyword%", PDO::PARAM_STR);
        }
        $stmt->bindValue(':offset', (int)$offset, PDO::PARAM_INT);
        $stmt->bindValue(':limit', (int)$limit, PDO::PARAM_INT);
        $stmt->execute();
        return $stmt->fetchAll(PDO::FETCH_ASSOC);
    }
    public function countProducts($keyword = '')
    {
        $sql = "SELECT COUNT(*) FROM product WHERE 1";
        if (!empty($keyword)) {
            $sql .= " AND (title LIKE :kw OR content LIKE :kw)";
        }
        $stmt = $this->pdo->prepare($sql);
        if (!empty($keyword)) {
            $stmt->bindValue(':kw', "%$keyword%", PDO::PARAM_STR);
        }
        $stmt->execute();
        return $stmt->fetchColumn();
    }
}
