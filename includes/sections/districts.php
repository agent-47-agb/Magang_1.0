<section id="wilayah" class="section">
  <div class="container">
    <div class="section-head">
      <div>
        <h2 class="section-title reveal">Perbandingan Antar Wilayah / Kecamatan</h2>
        <p class="section-subtitle reveal">Bandingkan seluruh 11 kecamatan di Kota Jambi berdasarkan kategori aktif dan tahun fokus. Klik baris kecamatan untuk menampilkannya di dashboard utama.</p>
      </div>
      <div class="chart-mode-toggle" id="district-metric-toggle">
        <button type="button" class="mini-btn active" data-dmetric="year">Total Tahun</button>
        <button type="button" class="mini-btn" data-dmetric="share">Kontribusi (%)</button>
        <button type="button" class="mini-btn" data-dmetric="growth">Pertumbuhan 23→25 (%)</button>
      </div>
    </div>

    <article class="chart-card">
      <div class="chart-header">
        <div>
          <h3 id="district-chart-title">Sebaran 11 Kecamatan (2025)</h3>
          <p id="district-chart-subtitle">Kategori aktif: Jenis Kelamin · Kontribusi dihitung terhadap total Kota Jambi.</p>
        </div>
      </div>
      <div class="chart-canvas-wrap">
        <canvas id="chart-districts" height="330"></canvas>
        <div class="chart-tooltip" id="tooltip-districts" hidden></div>
      </div>
    </article>

    <article class="table-card">
      <div class="table-header">
        <div>
          <h3>Tabel Perbandingan 11 Kecamatan (2023–2025)</h3>
          <p>Menampilkan jumlah, kontribusi terhadap Kota Jambi, pertumbuhan 2023→2025, serta sub-kategori dominan pada tahun fokus.</p>
        </div>
      </div>
      <div class="table-scroll">
        <table class="data-table" id="districts-table">
          <thead>
            <tr>
              <th>No</th>
              <th>Kecamatan</th>
              <th class="num">2023</th>
              <th class="num">2024</th>
              <th class="num">2025</th>
              <th class="num">Porsi Kota</th>
              <th class="num">Tumbuh 23→25</th>
              <th>Dominan</th>
              <th>Aksi</th>
            </tr>
          </thead>
          <tbody id="districts-tbody"></tbody>
        </table>
      </div>
    </article>
  </div>
</section>
