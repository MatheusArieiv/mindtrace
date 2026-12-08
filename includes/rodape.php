  </main>

  <footer class="rodape">
    <p>MINDTRACE &copy; <?= date('Y') ?> · Teste recreativo de afinidade com áreas da tecnologia. Não é um instrumento psicológico nem profissional validado.</p>
  </footer>

  <script src="js/audio.js"></script>
<?php foreach (($scripts ?? []) as $src): ?>
  <script src="<?= htmlspecialchars($src) ?>"></script>
<?php endforeach; ?>
</body>
</html>