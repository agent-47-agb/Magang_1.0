<?php
/**
 * includes/database.php — Koneksi read-only ke MariaDB.
 *
 * Database 'data_agregat_2023-2025' bersifat mutlak (read-only).
 * Mendukung PDO MySQL (jika driver pdo_mysql aktif) dan otomatis
 * fallback ke MySQLi agar tetap berjalan di konfigurasi PHP lokal.
 */

define('DB_HOST', 'localhost');
define('DB_USER', 'root');
define('DB_PASS', '1234al');
define('DB_NAME', 'data_agregat_2023-2025');

/**
 * Mengembalikan koneksi database aktif (PDO atau mysqli).
 *
 * @return PDO|mysqli
 * @throws RuntimeException
 */
function db_connection()
{
    static $conn = null;
    if ($conn !== null) {
        return $conn;
    }

    if (class_exists('PDO') && in_array('mysql', PDO::getAvailableDrivers(), true)) {
        try {
            $conn = new PDO(
                'mysql:host=' . DB_HOST . ';dbname=' . DB_NAME . ';charset=utf8mb4',
                DB_USER,
                DB_PASS,
                [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                ]
            );
            return $conn;
        } catch (PDOException $e) {
            throw new RuntimeException('Koneksi PDO database gagal: ' . $e->getMessage(), 0, $e);
        }
    }

    if (class_exists('mysqli')) {
        mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
        try {
            $mysqli = new mysqli(DB_HOST, DB_USER, DB_PASS, DB_NAME);
            $mysqli->set_charset('utf8mb4');
            return $conn = $mysqli;
        } catch (mysqli_sql_exception $e) {
            throw new RuntimeException('Koneksi MySQLi database gagal: ' . $e->getMessage(), 0, $e);
        }
    }

    throw new RuntimeException('Driver database MySQL (PDO/MySQLi) tidak tersedia di PHP.');
}

/**
 * Menjalankan query SELECT dan mengembalikan seluruh baris sebagai array asosiatif.
 *
 * @param string $sql
 * @return array<int, array<string, mixed>>
 */
function db_fetch_all(string $sql): array
{
    $conn = db_connection();

    if ($conn instanceof PDO) {
        return $conn->query($sql)->fetchAll();
    }

    $result = $conn->query($sql);
    $rows = $result->fetch_all(MYSQLI_ASSOC);
    $result->free();

    return $rows;
}