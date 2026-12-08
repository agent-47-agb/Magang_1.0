<?php $c = $site['about'] ?? []; ?>
<section id="tentang" class="section section-alt">
  <div class="container about-grid">
    <div class="about-text reveal">
      <h2 class="section-title"><?= e($c['title'] ?? 'Cakupan Data & Metodologi') ?></h2>
      <p><?= e($c['text'] ?? '') ?></p>
      <?php if (!empty($c['stats'])): ?>
        <div class="stats-row">
          <?php foreach ($c['stats'] as $stat): ?>
            <div class="stat">
              <strong><?= e($stat['value'] ?? '') ?></strong>
              <span><?= e($stat['label'] ?? '') ?></span>
            </div>
          <?php endforeach; ?>
        </div>
      <?php endif; ?>
    </div>

    <div class="about-visual reveal">
      <div class="visual-card visual-card--php">
        <span class="visual-card__label">Database MariaDB</span>
        <code>data_agregat_2023-2025</code>
        <small>15 tabel: agama, jenis_kelamin, pekerjaan, pendidikan, usia (2023–2025)</small>
      </div>
      <div class="visual-card visual-card--js">
        <span class="visual-card__label">Wilayah Cakupan</span>
        <code>11 Kecamatan + Kota Jambi</code>
        <small>Telanaipura, Jambi Selatan, Jambi Timur, Pasar Jambi, Pelayangan, Danau Teluk, Kota Baru, Jelutung, Alam Barajo, Danau Sipin, Paal Merah</small>
      </div>
      <div class="visual-card visual-card--html">
        <span class="visual-card__label">Sifat Aplikasi</span>
        <code>Read-Only · Tanpa Admin</code>
        <small>Perbandingan antar tahun (2023–2025), komposisi %, diagram interaktif, dan analisa otomatis.</small>
      </div>
    </div>
  </div>
</section>
