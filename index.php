<?php
/**
 * Magang 1.0 — Portal Analisis Data Agregat Kota Jambi (2023–2025).
 */

require_once __DIR__ . '/includes/functions.php';
require_once __DIR__ . '/includes/config.php';
require_once __DIR__ . '/includes/data_repository.php';

$site = site_content();

$dbError = null;
$overview = null;
$wilayahList = [];
$categories = agregat_categories();
$initialData = null;

try {
    $overview = get_overview_summary();
    $wilayahList = fetch_wilayah_list();
    $initialData = get_category_comparison('jenis_kelamin', KOTA_KODE, '', 2025);
} catch (Throwable $e) {
    $dbError = $e->getMessage();
}

require __DIR__ . '/includes/header.php';

if ($dbError !== null) {
    echo '<section class="section"><div class="container"><div class="alert-error">'
        . '<h2>Koneksi Database Bermasalah</h2>'
        . '<p>' . e($dbError) . '</p>'
        . '</div></div></section>';
} else {
    foreach (SITE_SECTIONS as $section) {
        $template = __DIR__ . '/includes/sections/' . $section . '.php';
        if (is_file($template)) {
            require $template;
        }
    }
}

require __DIR__ . '/includes/footer.php';
