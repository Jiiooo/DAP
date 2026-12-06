// Demo only: no backend. Client-side validation and notices.
(function () {
  var form = document.getElementById('form');
  var status = document.getElementById('status');
  function show(el, msg) { el.textContent = msg; el.hidden = false; }
  function err(id, msg) {
    var input = document.getElementById(id), p = document.getElementById(id + '-err');
    p.textContent = msg || '';
    if (msg) input.setAttribute('aria-invalid', 'true'); else input.removeAttribute('aria-invalid');
    return !msg;
  }
  function emailOk(v) { return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v); }
  if (form) form.addEventListener('submit', function (e) {
    e.preventDefault();
    var ok = true, v = function (id) { return document.getElementById(id); };
    var email = v('email').value.trim();
    ok = err('email', !email ? 'Email wajib diisi.' : !emailOk(email) ? 'Format email tidak valid.' : '') && ok;
    if (v('password')) {
      var p = v('password').value, signup = !!v('password2');
      ok = err('password', !p ? 'Kata sandi wajib diisi.' : signup && p.length < 8 ? 'Kata sandi minimal 8 karakter.' : '') && ok;
      if (signup) ok = err('password2', v('password2').value !== p ? 'Kata sandi tidak sama.' : '') && ok;
    }
    if (!ok) { var bad = form.querySelector('[aria-invalid="true"]'); if (bad) bad.focus(); return; }
    show(status, 'Ini hanya demo: tidak ada server, jadi tidak ada data yang dikirim atau disimpan.');
  });
  document.querySelectorAll('[data-demo]').forEach(function (b) {
    b.addEventListener('click', function () {
      var f = document.getElementById('form'), s = document.getElementById('status');
      show(s, b.dataset.demo + ' tidak tersedia pada demo ini.');
    });
  });
})();
