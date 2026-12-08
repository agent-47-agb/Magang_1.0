<?php $site = $site ?? site_content(); ?>
  </main>

  <footer class="site-footer">
    <div class="container footer-wrap">
      <div class="footer-brand">
        <span class="brand-logo" aria-hidden="true">◈</span>
        <strong><?= e($site['site']['name'] ?? 'Agregat Jambi 23–25') ?></strong>
      </div>
      <nav class="footer-nav" aria-label="Navigasi footer">
        <?php foreach (($site['menu'] ?? []) as $item): ?>
          <a href="<?= e($item['href'] ?? '#') ?>"><?= e($item['label'] ?? '') ?></a>
        <?php endforeach; ?>
      </nav>
      <p class="footer-copy"><?= e($site['footer']['copyright'] ?? '© ' . date('Y') . ' ' . ($site['site']['name'] ?? 'Agregat Jambi 23–25')) ?></p>
    </div>
  </footer>

  <?php if (!empty($initialData)): ?>
    <script>
      window.__INITIAL_AGREGAT__ = <?= json_encode($initialData, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES) ?>;
    </script>
  <?php endif; ?>
  <script src="js/main.js" defer></script>
</body>
</html>
