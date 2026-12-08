<?php
$c = $site['hero'] ?? [];
$totals = $overview['totals'] ?? [2023 => 0, 2024 => 0, 2025 => 0];
?>
<section id="beranda" class="hero">
  <div class="container">
    <p class="hero-eyebrow reveal"><?= e($site['site']['tagline'] ?? '') ?></p>
    <h1 class="hero-title reveal"><?= e($c['title'] ?? 'Perbandingan Data Agregat 2023–2025') ?></h1>
    <p class="hero-subtitle reveal"><?= e($c['subtitle'] ?? '') ?></p>

    <div class="hero-actions reveal">
      <a class="btn btn-primary" href="<?= e($c['cta_link'] ?? '#perbandingan') ?>"><?= e($c['cta_text'] ?? 'Mulai Bandingkan Data') ?></a>
      <a class="btn btn-ghost" href="<?= e($c['secondary_cta_link'] ?? '#wilayah') ?>"><?= e($c['secondary_cta_text'] ?? 'Lihat Semua Kecamatan') ?></a>
    </div>

    <?php if (!empty($overview)): ?>
      <div class="kpi-strip reveal">
        <article class="kpi-card">
          <span class="kpi-label">Penduduk 2023</span>
          <strong class="kpi-value"><?= e(format_id($totals[2023])) ?></strong>
          <span class="kpi-meta">Basis awal Kota Jambi</span>
        </article>
        <article class="kpi-card">
          <span class="kpi-label">Penduduk 2024</span>
          <strong class="kpi-value"><?= e(format_id($totals[2024])) ?></strong>
          <span class="kpi-meta is-positive">+<?= e(format_id($overview['growth_23_24'], 2)) ?>% dari 2023</span>
        </article>
        <article class="kpi-card kpi-card--highlight">
          <span class="kpi-label">Penduduk 2025</span>
          <strong class="kpi-value"><?= e(format_id($totals[2025])) ?></strong>
          <span class="kpi-meta is-positive">+<?= e(format_id($overview['growth_24_25'], 2)) ?>% YoY · +<?= e(format_id($overview['growth_23_25'], 2)) ?>% (23→25)</span>
        </article>
        <article class="kpi-card">
          <span class="kpi-label">Kecamatan Terbesar</span>
          <strong class="kpi-value"><?= e($overview['top_district']['wilayah'] ?? '-') ?></strong>
          <span class="kpi-meta"><?= e(format_id($overview['top_district']['v2025'] ?? 0)) ?> jiwa (<?= e(format_id($overview['top_district']['share_2025'] ?? 0, 2)) ?>%)</span>
        </article>
      </div>
    <?php endif; ?>
  </div>
</section>
