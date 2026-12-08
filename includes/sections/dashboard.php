<section id="perbandingan" class="section section-alt">
  <div class="container">
    <div class="section-head">
      <div>
        <h2 class="section-title reveal">Perbandingan Interaktif 2023, 2024 &amp; 2025</h2>
        <p class="section-subtitle reveal">Pilih kategori data, wilayah utama, wilayah pembanding, dan tahun fokus untuk melihat persentase, diagram, dan analisa otomatis.</p>
      </div>
      <div class="readonly-badge" title="Database bersifat mutlak (tidak dapat diubah)">
        <span class="dot-live" aria-hidden="true"></span> Data Mutlak · Read-Only
      </div>
    </div>

    <!-- Filter Kontrol -->
    <div class="controls-panel" id="agregat-controls">
      <div class="category-tabs" role="tablist" aria-label="Kategori data">
        <?php foreach ($categories as $catId => $cat): ?>
          <button
            type="button"
            class="cat-tab <?= $catId === 'jenis_kelamin' ? 'active' : '' ?>"
            data-category="<?= e($catId) ?>"
            role="tab"
            aria-selected="<?= $catId === 'jenis_kelamin' ? 'true' : 'false' ?>"
          ><?= e($cat['label']) ?></button>
        <?php endforeach; ?>
      </div>

      <div class="controls-grid">
        <div class="control-group">
          <label for="select-wilayah">Wilayah Utama</label>
          <select id="select-wilayah">
            <?php foreach ($wilayahList as $w): ?>
              <option value="<?= e($w['kode']) ?>" <?= $w['is_kota'] ? 'selected' : '' ?>>
                <?= e($w['is_kota'] ? $w['wilayah'] . ' (Agregat Kota)' : 'Kec. ' . $w['wilayah']) ?>
              </option>
            <?php endforeach; ?>
          </select>
        </div>

        <div class="control-group">
          <label for="select-compare">Bandingkan dengan Wilayah Lain</label>
          <select id="select-compare">
            <option value="">— Tidak Membandingkan Wilayah —</option>
            <?php foreach ($wilayahList as $w): ?>
              <option value="<?= e($w['kode']) ?>">
                <?= e($w['is_kota'] ? $w['wilayah'] . ' (Agregat Kota)' : 'Kec. ' . $w['wilayah']) ?>
              </option>
            <?php endforeach; ?>
          </select>
        </div>

        <div class="control-group">
          <label for="select-year">Tahun Fokus (Diagram Komposisi %)</label>
          <div class="year-pills" id="year-pills" role="group" aria-label="Pilih tahun fokus">
            <button type="button" class="year-pill" data-year="2023">2023</button>
            <button type="button" class="year-pill" data-year="2024">2024</button>
            <button type="button" class="year-pill active" data-year="2025">2025</button>
          </div>
        </div>

        <div class="control-group control-group--search" id="pekerjaan-filter-box" hidden>
          <label for="input-search-metric">Cari / Batas Sub-Kategori Pekerjaan</label>
          <div class="inline-inputs">
            <input type="search" id="input-search-metric" placeholder="Cari pekerjaan (mis. Guru, Swasta)…">
            <select id="select-top-n" aria-label="Jumlah kategori tampil">
              <option value="8">Top 8</option>
              <option value="12" selected>Top 12</option>
              <option value="20">Top 20</option>
              <option value="999">Semua (94)</option>
            </select>
          </div>
        </div>
      </div>

      <div class="active-context-bar" id="active-context-bar">
        <span id="context-summary">Memuat ringkasan konteks…</span>
        <span class="loading-indicator" id="loading-indicator" hidden>Memuat data…</span>
      </div>
    </div>

    <!-- Analisa Sederhana -->
    <div class="analysis-grid" id="analysis-grid">
      <?php foreach (($initialData['analyses'] ?? []) as $a): ?>
        <article class="analysis-card tone-<?= e($a['tone']) ?>">
          <div class="analysis-head">
            <h3><?= e($a['title']) ?></h3>
            <span class="analysis-badge"><?= e($a['badge']) ?></span>
          </div>
          <p><?= e($a['text']) ?></p>
        </article>
      <?php endforeach; ?>
    </div>

    <!-- Diagram Interaktif -->
    <div class="charts-grid">
      <article class="chart-card chart-card--wide">
        <div class="chart-header">
          <div>
            <h3 id="bar-chart-title">Perbandingan Nilai 2023 vs 2024 vs 2025</h3>
            <p id="bar-chart-subtitle">Arahkan kursor ke batang diagram untuk melihat detail angka dan persentase.</p>
          </div>
          <div class="chart-mode-toggle" id="bar-mode-toggle">
            <button type="button" class="mini-btn active" data-mode="value">Angka</button>
            <button type="button" class="mini-btn" data-mode="percent">Persentase (%)</button>
          </div>
        </div>
        <div class="chart-canvas-wrap">
          <canvas id="chart-comparison" height="320"></canvas>
          <div class="chart-tooltip" id="tooltip-comparison" hidden></div>
        </div>
        <div class="chart-legend" id="legend-comparison"></div>
      </article>

      <article class="chart-card">
        <div class="chart-header">
          <div>
            <h3 id="donut-chart-title">Komposisi Persentase (2025)</h3>
            <p id="donut-chart-subtitle">Proporsi setiap sub-kategori terhadap total wilayah terpilih.</p>
          </div>
        </div>
        <div class="donut-layout">
          <div class="chart-canvas-wrap chart-canvas-wrap--donut">
            <canvas id="chart-donut" height="250"></canvas>
            <div class="chart-tooltip" id="tooltip-donut" hidden></div>
          </div>
          <ul class="donut-legend" id="legend-donut"></ul>
        </div>
      </article>

      <article class="chart-card">
        <div class="chart-header">
          <div>
            <h3 id="trend-chart-title">Tren Total Penduduk (2023–2025)</h3>
            <p id="trend-chart-subtitle">Laju pertumbuhan tahun ke tahun (YoY) wilayah utama vs pembanding.</p>
          </div>
        </div>
        <div class="chart-canvas-wrap">
          <canvas id="chart-trend" height="250"></canvas>
          <div class="chart-tooltip" id="tooltip-trend" hidden></div>
        </div>
        <div class="chart-legend" id="legend-trend"></div>
      </article>
    </div>

    <!-- Tabel Persentase & Perbandingan -->
    <article class="table-card">
      <div class="table-header">
        <div>
          <h3 id="table-title">Rincian Persentase &amp; Perubahan (2023–2025)</h3>
          <p id="table-subtitle">Klik judul kolom untuk mengurutkan data. Persentase dihitung terhadap total masing-masing tahun.</p>
        </div>
        <div class="table-actions">
          <input type="search" id="table-filter" placeholder="Filter baris tabel…" aria-label="Filter baris tabel">
        </div>
      </div>
      <div class="table-scroll">
        <table class="data-table" id="detail-table">
          <thead id="detail-thead"></thead>
          <tbody id="detail-tbody"></tbody>
          <tfoot id="detail-tfoot"></tfoot>
        </table>
      </div>
    </article>
  </div>
</section>
