<?php
/**
 * includes/data_repository.php — Layer akses & analisis data agregat (2023–2025).
 *
 * Semua data diambil langsung dari MariaDB secara read-only.
 * Baris dengan kode '1571' merupakan agregat total KOTA JAMBI, sedangkan
 * '157101' s.d. '157111' merupakan 11 kecamatan pembentuknya.
 */

require_once __DIR__ . '/database.php';

const AGGREGATE_YEARS = [2023, 2024, 2025];
const KOTA_KODE = '1571';

/**
 * Metadata kategori tabel yang tersedia di database.
 *
 * @return array<string, array<string, mixed>>
 */
function agregat_categories(): array
{
    return [
        'jenis_kelamin' => [
            'id'          => 'jenis_kelamin',
            'label'       => 'Jenis Kelamin',
            'description' => 'Komposisi penduduk laki-laki dan perempuan serta rasio jenis kelamin.',
            'has_total_col' => 'jumlah',
            'labels'      => [
                'laki_laki' => 'Laki-laki',
                'perempuan' => 'Perempuan',
            ],
        ],
        'agama' => [
            'id'          => 'agama',
            'label'       => 'Agama',
            'description' => 'Sebaran penduduk menurut agama dan kepercayaan yang dianut.',
            'has_total_col' => null,
            'labels'      => [
                'islam'       => 'Islam',
                'kristen'     => 'Kristen',
                'katolik'     => 'Katolik',
                'hindu'       => 'Hindu',
                'budha'       => 'Budha',
                'konghuchu'   => 'Konghucu',
                'kepercayaan' => 'Kepercayaan',
            ],
        ],
        'pendidikan' => [
            'id'          => 'pendidikan',
            'label'       => 'Pendidikan',
            'description' => 'Tingkat pendidikan terakhir penduduk dari belum sekolah hingga S3.',
            'has_total_col' => null,
            'labels'      => [
                'tidak/belum_bekerja'      => 'Tidak/Belum Sekolah',
                'belum_tamat'              => 'Belum Tamat SD',
                'tamat_SD/sederajat'       => 'Tamat SD / Sederajat',
                'SLTP/sederajat'           => 'SLTP / Sederajat',
                'SLTA/sederajat'           => 'SLTA / Sederajat',
                'diploma1/2'               => 'Diploma I / II',
                'akademi/diploma3/S_Muda'  => 'Akademi / D3 / S.Muda',
                'diploma4/strata1'         => 'Diploma IV / Strata 1',
                'strata2'                  => 'Strata 2 (S2)',
                'strata3'                  => 'Strata 3 (S3)',
            ],
        ],
        'usia' => [
            'id'          => 'usia',
            'label'       => 'Kelompok Usia',
            'description' => 'Distribusi penduduk menurut rentang umur (0–10 hingga 90+ tahun).',
            'has_total_col' => null,
            'labels'      => [
                '0-10'  => '0–10 Tahun',
                '11-20' => '11–20 Tahun',
                '21-30' => '21–30 Tahun',
                '31-40' => '31–40 Tahun',
                '41-50' => '41–50 Tahun',
                '51-60' => '51–60 Tahun',
                '61-70' => '61–70 Tahun',
                '71-80' => '71–80 Tahun',
                '81-90' => '81–90 Tahun',
                '90+'   => '90+ Tahun',
            ],
        ],
        'pekerjaan' => [
            'id'          => 'pekerjaan',
            'label'       => 'Pekerjaan',
            'description' => '94 kategori jenis pekerjaan penduduk (dengan fokus top kategori & pencarian lengkap).',
            'has_total_col' => null,
            'labels'      => [],
        ],
    ];
}

/**
 * Mengubah nama kolom teknis menjadi label yang mudah dibaca.
 */
function format_metric_label(string $category, string $col): string
{
    $categories = agregat_categories();
    if (isset($categories[$category]['labels'][$col])) {
        return $categories[$category]['labels'][$col];
    }

    $label = str_replace('_', ' ', $col);
    $label = preg_replace('/\s*\/\s*/', ' / ', $label);
    return trim((string) $label);
}

/**
 * Normalisasi satu baris tabel sehingga 'kode', 'no', 'wilayah', dan 'metrics' seragam.
 *
 * @param array<string, mixed> $row
 * @param string|null $totalCol
 * @return array<string, mixed>
 */
function normalize_table_row(array $row, ?string $totalCol = null): array
{
    $kode = (string) ($row['kode'] ?? '');
    $no = (int) ($row['no'] ?? $row['No'] ?? 0);
    $wilayah = (string) ($row['wilayah'] ?? $row['Wilayah'] ?? '');

    $metrics = [];
    $sum = 0;

    foreach ($row as $col => $val) {
        $lower = strtolower($col);
        if (in_array($lower, ['kode', 'no', 'wilayah'], true)) {
            continue;
        }
        if ($totalCol !== null && $lower === strtolower($totalCol)) {
            continue;
        }
        $intVal = (int) $val;
        $metrics[$col] = $intVal;
        $sum += $intVal;
    }

    $total = ($totalCol !== null && isset($row[$totalCol])) ? (int) $row[$totalCol] : $sum;

    return [
        'kode'    => $kode,
        'no'      => $no,
        'wilayah' => $wilayah,
        'is_kota' => ($kode === KOTA_KODE),
        'total'   => $total,
        'metrics' => $metrics,
    ];
}

/**
 * Mengambil seluruh data untuk satu kategori pada 3 tahun (2023, 2024, 2025) dengan cache per request.
 *
 * @return array<int, array<string, array<string, mixed>>>
 */
function fetch_category_all_years(string $category): array
{
    static $cache = [];
    if (isset($cache[$category])) {
        return $cache[$category];
    }

    $categories = agregat_categories();
    if (!isset($categories[$category])) {
        throw new InvalidArgumentException('Kategori data tidak valid: ' . $category);
    }

    $totalCol = $categories[$category]['has_total_col'];
    $byYear = [];

    foreach (AGGREGATE_YEARS as $year) {
        $table = $category . '_' . $year; // aman karena $category sudah di-whitelist
        $rows = db_fetch_all("SELECT * FROM `{$table}`");
        $indexed = [];
        foreach ($rows as $row) {
            $norm = normalize_table_row($row, $totalCol);
            $indexed[$norm['kode']] = $norm;
        }
        uasort($indexed, static fn($a, $b) => $a['no'] <=> $b['no']);
        $byYear[$year] = $indexed;
    }

    return $cache[$category] = $byYear;
}

/**
 * Mengembalikan daftar seluruh wilayah (KOTA JAMBI + 11 kecamatan).
 *
 * @return array<int, array{kode: string, no: int, wilayah: string, is_kota: bool}>
 */
function fetch_wilayah_list(): array
{
    $jk = fetch_category_all_years('jenis_kelamin');
    $list = [];
    foreach ($jk[2025] as $kode => $row) {
        $list[] = [
            'kode'    => (string) $kode,
            'no'      => $row['no'],
            'wilayah' => $row['wilayah'],
            'is_kota' => $row['is_kota'],
        ];
    }
    // Letakkan KOTA JAMBI di urutan paling awal agar mudah dipilih sebagai default agregat.
    usort($list, static function ($a, $b) {
        if ($a['is_kota'] !== $b['is_kota']) {
            return $a['is_kota'] ? -1 : 1;
        }
        return $a['no'] <=> $b['no'];
    });
    return $list;
}

/**
 * Hitung persentase aman (menghindari pembagian nol).
 */
function safe_pct(float $part, float $whole, int $decimals = 2): float
{
    if ($whole == 0.0) {
        return 0.0;
    }
    return round(($part / $whole) * 100, $decimals);
}

/**
 * Ringkasan utama untuk Hero KPI & overview lintas kategori Kota Jambi.
 *
 * @return array<string, mixed>
 */
function get_overview_summary(): array
{
    $jk = fetch_category_all_years('jenis_kelamin');

    $totals = [];
    $gender = [];
    foreach (AGGREGATE_YEARS as $y) {
        $kota = $jk[$y][KOTA_KODE];
        $totals[$y] = $kota['total'];
        $gender[$y] = [
            'laki_laki'     => $kota['metrics']['laki_laki'] ?? 0,
            'perempuan'     => $kota['metrics']['perempuan'] ?? 0,
            'laki_pct'      => safe_pct($kota['metrics']['laki_laki'] ?? 0, $kota['total']),
            'perempuan_pct' => safe_pct($kota['metrics']['perempuan'] ?? 0, $kota['total']),
        ];
    }

    $growth23_24 = safe_pct($totals[2024] - $totals[2023], $totals[2023]);
    $growth24_25 = safe_pct($totals[2025] - $totals[2024], $totals[2024]);
    $growth23_25 = safe_pct($totals[2025] - $totals[2023], $totals[2023]);

    // Kecamatan terbesar & pertumbuhan tertinggi (2023 -> 2025)
    $districts = [];
    foreach ($jk[2025] as $kode => $row25) {
        if ($row25['is_kota']) {
            continue;
        }
        $kodeKey = (string) $kode;
        $v23 = $jk[2023][$kodeKey]['total'] ?? 0;
        $v24 = $jk[2024][$kodeKey]['total'] ?? 0;
        $v25 = $row25['total'];
        $districts[] = [
            'kode'          => $kodeKey,
            'no'            => $row25['no'],
            'wilayah'       => $row25['wilayah'],
            'v2023'         => $v23,
            'v2024'         => $v24,
            'v2025'         => $v25,
            'share_2025'    => safe_pct($v25, $totals[2025]),
            'diff_23_25'    => $v25 - $v23,
            'growth_23_25'  => safe_pct($v25 - $v23, $v23),
        ];
    }

    $largest = $districts;
    usort($largest, static fn($a, $b) => $b['v2025'] <=> $a['v2025']);
    $fastest = $districts;
    usort($fastest, static fn($a, $b) => $b['growth_23_25'] <=> $a['growth_23_25']);

    return [
        'totals'         => $totals,
        'gender'         => $gender,
        'growth_23_24'   => $growth23_24,
        'growth_24_25'   => $growth24_25,
        'growth_23_25'   => $growth23_25,
        'diff_23_25'     => $totals[2025] - $totals[2023],
        'district_count' => count($districts),
        'category_count' => count(agregat_categories()),
        'table_count'    => count(agregat_categories()) * count(AGGREGATE_YEARS),
        'top_district'   => $largest[0] ?? null,
        'fastest_district' => $fastest[0] ?? null,
    ];
}

/**
 * Membangun analisa teks sederhana yang kontekstual untuk kategori & wilayah terpilih.
 *
 * @param array<int, array<string, mixed>> $items
 * @param array<int, int> $totals
 * @return array<int, array{title: string, badge: string, text: string, tone: string}>
 */
function generate_simple_analysis(
    string $category,
    string $wilayahName,
    array $items,
    array $totals,
    int $activeYear,
    ?array $compareRegion = null
): array {
    $insights = [];
    $totalDiff = $totals[2025] - $totals[2023];
    $totalGrowth = safe_pct($totalDiff, $totals[2023]);
    $g23_24 = safe_pct($totals[2024] - $totals[2023], $totals[2023]);
    $g24_25 = safe_pct($totals[2025] - $totals[2024], $totals[2024]);

    $trendWord = $totalDiff >= 0 ? 'meningkat' : 'menurun';
    $insights[] = [
        'title' => 'Tren Total (2023–2025)',
        'badge' => ($totalGrowth >= 0 ? '+' : '') . $totalGrowth . '%',
        'tone'  => $totalDiff >= 0 ? 'positive' : 'negative',
        'text'  => sprintf(
            'Di %s, total data tercatat %s dari %s (2023) menjadi %s (2025), atau %s %s jiwa (YoY 2023→2024: %s%%; 2024→2025: %s%%).',
            $wilayahName,
            $trendWord,
            number_format($totals[2023], 0, ',', '.'),
            number_format($totals[2025], 0, ',', '.'),
            $totalDiff >= 0 ? 'bertambah' : 'berkurang',
            number_format(abs($totalDiff), 0, ',', '.'),
            ($g23_24 >= 0 ? '+' : '') . $g23_24,
            ($g24_25 >= 0 ? '+' : '') . $g24_25
        ),
    ];

    if (!empty($items)) {
        // Kategori dominan pada tahun aktif
        $byShare = $items;
        $pctKey = 'pct_' . $activeYear;
        $valKey = 'v' . $activeYear;
        usort($byShare, static fn($a, $b) => $b[$valKey] <=> $a[$valKey]);
        $dom = $byShare[0];

        $insights[] = [
            'title' => 'Komposisi Terbesar (' . $activeYear . ')',
            'badge' => $dom[$pctKey] . '%',
            'tone'  => 'accent',
            'text'  => sprintf(
                'Sub-kategori "%s" mendominasi di %s pada %d dengan %s jiwa (%s%% dari total %s).',
                $dom['label'],
                $wilayahName,
                $activeYear,
                number_format($dom[$valKey], 0, ',', '.'),
                $dom[$pctKey],
                number_format($totals[$activeYear], 0, ',', '.')
            ),
        ];

        // Perubahan terbesar 2023 -> 2025 (absolut dan persentase pada sub-kategori relevan >= 100 jiwa)
        $significant = array_values(array_filter($items, static fn($it) => $it['v2023'] >= 50 || $it['v2025'] >= 50));
        if (empty($significant)) {
            $significant = $items;
        }
        usort($significant, static fn($a, $b) => $b['diff_23_25'] <=> $a['diff_23_25']);
        $topGain = $significant[0];
        $topDrop = $significant[count($significant) - 1];

        $insights[] = [
            'title' => 'Perubahan Tertinggi (23→25)',
            'badge' => ($topGain['growth_23_25'] >= 0 ? '+' : '') . $topGain['growth_23_25'] . '%',
            'tone'  => $topGain['diff_23_25'] >= 0 ? 'positive' : 'neutral',
            'text'  => sprintf(
                'Kenaikan absolut tertinggi terjadi pada "%s" (+%s jiwa atau +%s%%). %s',
                $topGain['label'],
                number_format(max(0, $topGain['diff_23_25']), 0, ',', '.'),
                $topGain['growth_23_25'],
                $topDrop['diff_23_25'] < 0
                    ? sprintf('Sebaliknya, "%s" mengalami penurunan sebesar %s jiwa (%s%%).', $topDrop['label'], number_format(abs($topDrop['diff_23_25']), 0, ',', '.'), $topDrop['growth_23_25'])
                    : 'Seluruh sub-kategori utama menunjukkan tren stabil hingga bertumbuh.'
            ),
        ];
    }

    // Analisa khusus per kategori untuk konteks demografis yang lebih bermakna
    $map = [];
    foreach ($items as $it) {
        $map[$it['key']] = $it;
    }

    if ($category === 'jenis_kelamin' && isset($map['laki_laki'], $map['perempuan'])) {
        $lk = $map['laki_laki']['v' . $activeYear];
        $pr = $map['perempuan']['v' . $activeYear];
        $sexRatio = $pr > 0 ? round(($lk / $pr) * 100, 2) : 0;
        $insights[] = [
            'title' => 'Rasio Jenis Kelamin (' . $activeYear . ')',
            'badge' => $sexRatio . ' : 100',
            'tone'  => 'neutral',
            'text'  => sprintf(
                'Terdapat %s penduduk laki-laki per 100 perempuan (%s laki-laki vs %s perempuan), dengan selisih %s jiwa.',
                $sexRatio,
                number_format($lk, 0, ',', '.'),
                number_format($pr, 0, ',', '.'),
                number_format(abs($lk - $pr), 0, ',', '.')
            ),
        ];
    } elseif ($category === 'usia') {
        $muda = ($map['0-10']['v' . $activeYear] ?? 0) + ($map['11-20']['v' . $activeYear] ?? 0);
        $produktif = ($map['21-30']['v' . $activeYear] ?? 0)
            + ($map['31-40']['v' . $activeYear] ?? 0)
            + ($map['41-50']['v' . $activeYear] ?? 0)
            + ($map['51-60']['v' . $activeYear] ?? 0);
        $lansia = ($map['61-70']['v' . $activeYear] ?? 0)
            + ($map['71-80']['v' . $activeYear] ?? 0)
            + ($map['81-90']['v' . $activeYear] ?? 0)
            + ($map['90+']['v' . $activeYear] ?? 0);
        $prodPct = safe_pct($produktif, $totals[$activeYear]);
        $insights[] = [
            'title' => 'Struktur Usia Produktif (' . $activeYear . ')',
            'badge' => $prodPct . '% Produktif',
            'tone'  => 'accent',
            'text'  => sprintf(
                'Usia 21–60 tahun mencapai %s jiwa (%s%%), usia 0–20 tahun %s jiwa (%s%%), dan usia 61+ tahun %s jiwa (%s%%).',
                number_format($produktif, 0, ',', '.'),
                $prodPct,
                number_format($muda, 0, ',', '.'),
                safe_pct($muda, $totals[$activeYear]),
                number_format($lansia, 0, ',', '.'),
                safe_pct($lansia, $totals[$activeYear])
            ),
        ];
    } elseif ($category === 'pendidikan') {
        $tinggi = ($map['diploma1/2']['v' . $activeYear] ?? 0)
            + ($map['akademi/diploma3/S_Muda']['v' . $activeYear] ?? 0)
            + ($map['diploma4/strata1']['v' . $activeYear] ?? 0)
            + ($map['strata2']['v' . $activeYear] ?? 0)
            + ($map['strata3']['v' . $activeYear] ?? 0);
        $tinggi23 = ($map['diploma1/2']['v2023'] ?? 0)
            + ($map['akademi/diploma3/S_Muda']['v2023'] ?? 0)
            + ($map['diploma4/strata1']['v2023'] ?? 0)
            + ($map['strata2']['v2023'] ?? 0)
            + ($map['strata3']['v2023'] ?? 0);
        $tinggi25 = ($map['diploma1/2']['v2025'] ?? 0)
            + ($map['akademi/diploma3/S_Muda']['v2025'] ?? 0)
            + ($map['diploma4/strata1']['v2025'] ?? 0)
            + ($map['strata2']['v2025'] ?? 0)
            + ($map['strata3']['v2025'] ?? 0);
        $tinggiPct = safe_pct($tinggi, $totals[$activeYear]);
        $tinggiGrowth = safe_pct($tinggi25 - $tinggi23, $tinggi23);
        $insights[] = [
            'title' => 'Lulusan Pendidikan Tinggi',
            'badge' => $tinggiPct . '% (' . $activeYear . ')',
            'tone'  => 'positive',
            'text'  => sprintf(
                'Penduduk berpendidikan Diploma–S3 berjumlah %s jiwa (%s%%) pada %d, tumbuh %s%% dari 2023 ke 2025.',
                number_format($tinggi, 0, ',', '.'),
                $tinggiPct,
                $activeYear,
                ($tinggiGrowth >= 0 ? '+' : '') . $tinggiGrowth
            ),
        ];
    }

    if ($compareRegion !== null) {
        $diffAB = $totals[$activeYear] - $compareRegion['totals'][$activeYear];
        $insights[] = [
            'title' => 'Komparasi Wilayah (' . $activeYear . ')',
            'badge' => $compareRegion['wilayah'],
            'tone'  => 'neutral',
            'text'  => sprintf(
                '%s (%s jiwa) %s %s jiwa dibandingkan %s (%s jiwa) pada tahun %d.',
                $wilayahName,
                number_format($totals[$activeYear], 0, ',', '.'),
                $diffAB >= 0 ? 'lebih besar' : 'lebih kecil',
                number_format(abs($diffAB), 0, ',', '.'),
                $compareRegion['wilayah'],
                number_format($compareRegion['totals'][$activeYear], 0, ',', '.'),
                $activeYear
            ),
        ];
    }

    return $insights;
}

/**
 * Mengambil payload lengkap perbandingan tahun (2023–2025) & antar wilayah untuk API dan SSR.
 *
 * @return array<string, mixed>
 */
function get_category_comparison(
    string $category = 'jenis_kelamin',
    string $kodeA = KOTA_KODE,
    string $kodeB = '',
    int $activeYear = 2025
): array {
    $categories = agregat_categories();
    if (!isset($categories[$category])) {
        $category = 'jenis_kelamin';
    }
    if (!in_array($activeYear, AGGREGATE_YEARS, true)) {
        $activeYear = 2025;
    }

    $allYears = fetch_category_all_years($category);
    if (!isset($allYears[2025][$kodeA])) {
        $kodeA = KOTA_KODE;
    }

    $totalsA = [
        2023 => $allYears[2023][$kodeA]['total'],
        2024 => $allYears[2024][$kodeA]['total'],
        2025 => $allYears[2025][$kodeA]['total'],
    ];
    $wilayahNameA = $allYears[2025][$kodeA]['wilayah'];

    $metricKeys = array_keys($allYears[2025][$kodeA]['metrics']);
    $items = [];

    foreach ($metricKeys as $key) {
        $v23 = $allYears[2023][$kodeA]['metrics'][$key] ?? 0;
        $v24 = $allYears[2024][$kodeA]['metrics'][$key] ?? 0;
        $v25 = $allYears[2025][$kodeA]['metrics'][$key] ?? 0;

        $items[] = [
            'key'           => $key,
            'label'         => format_metric_label($category, $key),
            'v2023'         => $v23,
            'v2024'         => $v24,
            'v2025'         => $v25,
            'pct_2023'      => safe_pct($v23, $totalsA[2023]),
            'pct_2024'      => safe_pct($v24, $totalsA[2024]),
            'pct_2025'      => safe_pct($v25, $totalsA[2025]),
            'diff_23_24'    => $v24 - $v23,
            'diff_24_25'    => $v25 - $v24,
            'diff_23_25'    => $v25 - $v23,
            'growth_23_24'  => safe_pct($v24 - $v23, $v23),
            'growth_24_25'  => safe_pct($v25 - $v24, $v24),
            'growth_23_25'  => safe_pct($v25 - $v23, $v23),
        ];
    }

    // Khusus pekerjaan (94 kolom): urutkan dari terbesar di tahun aktif agar mudah dibaca.
    if ($category === 'pekerjaan') {
        $valKey = 'v' . $activeYear;
        usort($items, static fn($a, $b) => $b[$valKey] <=> $a[$valKey]);
    }

    // Jika Wilayah pembanding (kodeB) dipilih dan berbeda dari kodeA
    $compareRegion = null;
    if ($kodeB !== '' && $kodeB !== $kodeA && isset($allYears[2025][$kodeB])) {
        $totalsB = [
            2023 => $allYears[2023][$kodeB]['total'],
            2024 => $allYears[2024][$kodeB]['total'],
            2025 => $allYears[2025][$kodeB]['total'],
        ];
        $itemsB = [];
        foreach ($items as $it) {
            $k = $it['key'];
            $b23 = $allYears[2023][$kodeB]['metrics'][$k] ?? 0;
            $b24 = $allYears[2024][$kodeB]['metrics'][$k] ?? 0;
            $b25 = $allYears[2025][$kodeB]['metrics'][$k] ?? 0;
            $itemsB[$k] = [
                'v2023'    => $b23,
                'v2024'    => $b24,
                'v2025'    => $b25,
                'pct_2023' => safe_pct($b23, $totalsB[2023]),
                'pct_2024' => safe_pct($b24, $totalsB[2024]),
                'pct_2025' => safe_pct($b25, $totalsB[2025]),
                'diff_23_25' => $b25 - $b23,
                'growth_23_25' => safe_pct($b25 - $b23, $b23),
            ];
        }
        $compareRegion = [
            'kode'    => $kodeB,
            'wilayah' => $allYears[2025][$kodeB]['wilayah'],
            'totals'  => $totalsB,
            'items'   => $itemsB,
        ];
    }

    // Data perbandingan seluruh 11 kecamatan pada kategori ini (total & sub-kategori dominan)
    $kotaTotals = [
        2023 => $allYears[2023][KOTA_KODE]['total'],
        2024 => $allYears[2024][KOTA_KODE]['total'],
        2025 => $allYears[2025][KOTA_KODE]['total'],
    ];

    $districts = [];
    foreach ($allYears[2025] as $kode => $r25) {
        if ($r25['is_kota']) {
            continue;
        }
        $kodeKey = (string) $kode;
        $v23 = $allYears[2023][$kodeKey]['total'];
        $v24 = $allYears[2024][$kodeKey]['total'];
        $v25 = $r25['total'];

        // Cari sub-kategori terbesar di kecamatan ini pada tahun aktif
        $topSubKey = '';
        $topSubVal = -1;
        foreach ($allYears[$activeYear][$kodeKey]['metrics'] as $mk => $mv) {
            if ($mv > $topSubVal) {
                $topSubVal = $mv;
                $topSubKey = $mk;
            }
        }
        $activeDistTotal = $allYears[$activeYear][$kodeKey]['total'];

        $districts[] = [
            'kode'          => $kodeKey,
            'no'            => $r25['no'],
            'wilayah'       => $r25['wilayah'],
            'v2023'         => $v23,
            'v2024'         => $v24,
            'v2025'         => $v25,
            'share_2023'    => safe_pct($v23, $kotaTotals[2023]),
            'share_2024'    => safe_pct($v24, $kotaTotals[2024]),
            'share_2025'    => safe_pct($v25, $kotaTotals[2025]),
            'diff_23_25'    => $v25 - $v23,
            'growth_23_24'  => safe_pct($v24 - $v23, $v23),
            'growth_24_25'  => safe_pct($v25 - $v24, $v24),
            'growth_23_25'  => safe_pct($v25 - $v23, $v23),
            'dominant_label' => format_metric_label($category, $topSubKey),
            'dominant_val'   => $topSubVal,
            'dominant_pct'   => safe_pct($topSubVal, $activeDistTotal),
        ];
    }

    $analyses = generate_simple_analysis(
        $category,
        $wilayahNameA,
        $items,
        $totalsA,
        $activeYear,
        $compareRegion
    );

    return [
        'category' => [
            'id'          => $category,
            'label'       => $categories[$category]['label'],
            'description' => $categories[$category]['description'],
        ],
        'active_year' => $activeYear,
        'region' => [
            'kode'    => $kodeA,
            'wilayah' => $wilayahNameA,
            'is_kota' => ($kodeA === KOTA_KODE),
            'totals'  => $totalsA,
            'growth_23_24' => safe_pct($totalsA[2024] - $totalsA[2023], $totalsA[2023]),
            'growth_24_25' => safe_pct($totalsA[2025] - $totalsA[2024], $totalsA[2024]),
            'growth_23_25' => safe_pct($totalsA[2025] - $totalsA[2023], $totalsA[2023]),
        ],
        'compare_region' => $compareRegion,
        'items'          => $items,
        'districts'      => $districts,
        'analyses'       => $analyses,
    ];
}
