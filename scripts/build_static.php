<?php
/**
 * scripts/build_static.php — Membuat versi statis siap deploy (Netlify / GitHub Pages) di folder dist/.
 *
 * Menjalankan: php scripts/build_static.php
 * Mengambil seluruh 15 tabel dari MariaDB secara read-only dan menghasilkan:
 *   - dist/index.html
 *   - dist/data/agregat_snapshot.json
 *   - dist/css/style.css
 *   - dist/js/main.js
 */

if (PHP_SAPI !== 'cli') {
    exit('Script ini hanya dijalankan melalui PHP CLI.');
}

$rootDir = dirname(__DIR__);
$distDir = $rootDir . DIRECTORY_SEPARATOR . 'dist';

require_once $rootDir . '/includes/functions.php';
require_once $rootDir . '/includes/config.php';
require_once $rootDir . '/includes/data_repository.php';

$categories = agregat_categories();
$snapshot = [
    'generated_at' => date('c'),
    'years'        => AGGREGATE_YEARS,
    'kota_kode'    => KOTA_KODE,
    'categories'   => $categories,
    'wilayah_list' => fetch_wilayah_list(),
    'tables'       => [],
];

foreach (array_keys($categories) as $cat) {
    $snapshot['tables'][$cat] = fetch_category_all_years($cat);
}

// Render HTML dari index.php secara langsung agar tampilan identik dengan versi PHP
ob_start();
require $rootDir . '/index.php';
$html = (string) ob_get_clean();

// Tandai body agar js/main.js memakai mode statis (snapshot JSON) saat di-host tanpa PHP
$html = str_replace('<body>', '<body data-static="1">', $html);

// Sesuaikan catatan form kontak pada build statis agar pengguna tidak mengira endpoint PHP aktif
$html = str_replace(
    '<button type="submit" class="btn btn-primary" id="contact-submit">Kirim Pesan</button>',
    '<button type="submit" class="btn btn-primary" id="contact-submit" disabled title="Form catatan hanya aktif pada server PHP lokal">Mode Statis (Read-Only)</button>',
    $html
);

foreach ([$distDir, $distDir . '/css', $distDir . '/js', $distDir . '/data'] as $dir) {
    if (!is_dir($dir) && !mkdir($dir, 0775, true) && !is_dir($dir)) {
        throw new RuntimeException('Gagal membuat direktori: ' . $dir);
    }
}

file_put_contents($distDir . '/index.html', $html);
file_put_contents(
    $distDir . '/data/agregat_snapshot.json',
    json_encode($snapshot, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES)
);
copy($rootDir . '/css/style.css', $distDir . '/css/style.css');
copy($rootDir . '/js/main.js', $distDir . '/js/main.js');

echo "Static build selesai di: {$distDir}\n";
echo "Ukuran snapshot JSON: " . filesize($distDir . '/data/agregat_snapshot.json') . " bytes\n";
