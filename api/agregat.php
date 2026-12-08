<?php
/**
 * api/agregat.php — Endpoint read-only perbandingan data agregat (2023–2025).
 *
 * Parameter GET:
 *   category : jenis_kelamin | agama | pendidikan | usia | pekerjaan
 *   wilayah  : kode wilayah utama (default: 1571 = KOTA JAMBI)
 *   compare  : kode wilayah pembanding opsional
 *   year     : 2023 | 2024 | 2025 (default: 2025)
 */

header('Content-Type: application/json; charset=utf-8');

if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'GET') {
    http_response_code(405);
    echo json_encode([
        'success' => false,
        'message' => 'Method tidak diizinkan. Data bersifat mutlak (read-only), gunakan GET.',
    ]);
    exit;
}

require_once __DIR__ . '/../includes/data_repository.php';

$category = isset($_GET['category']) ? trim((string) $_GET['category']) : 'jenis_kelamin';
$wilayah  = isset($_GET['wilayah']) ? trim((string) $_GET['wilayah']) : KOTA_KODE;
$compare  = isset($_GET['compare']) ? trim((string) $_GET['compare']) : '';
$year     = isset($_GET['year']) ? (int) $_GET['year'] : 2025;

try {
    $payload = get_category_comparison($category, $wilayah, $compare, $year);
    echo json_encode([
        'success' => true,
        'data'    => $payload,
    ], JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Gagal memuat data agregat dari database.',
    ]);
}
