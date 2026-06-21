/* ============================================================
   MOBILE NAV
============================================================ */
const menuBtn   = document.getElementById('menuBtn');
const mobileNav = document.getElementById('mobileNav');

menuBtn.addEventListener('click', () => {
  mobileNav.classList.toggle('is-open');
});

function closeMobileNav() {
  mobileNav.classList.remove('is-open');
}

/* ============================================================
   MÁSCARAS
============================================================ */
document.getElementById('cpf').addEventListener('input', function () {
  let v = this.value.replace(/\D/g, '').slice(0, 11);
  if      (v.length > 9) v = v.replace(/(\d{3})(\d{3})(\d{3})(\d{1,2})/, '$1.$2.$3-$4');
  else if (v.length > 6) v = v.replace(/(\d{3})(\d{3})(\d{1,3})/,        '$1.$2.$3');
  else if (v.length > 3) v = v.replace(/(\d{3})(\d{1,3})/,               '$1.$2');
  this.value = v;
});

document.getElementById('matricula').addEventListener('input', function () {
  this.value = this.value.replace(/\D/g, '');
});

document.getElementById('telefone').addEventListener('input', function () {
  let v = this.value.replace(/\D/g, '').slice(0, 11);
  if      (v.length > 10) v = v.replace(/(\d{2})(\d{5})(\d{4})/, '($1) $2-$3');
  else if (v.length > 6)  v = v.replace(/(\d{2})(\d{4,5})(\d*)/, '($1) $2-$3');
  else if (v.length > 2)  v = v.replace(/(\d{2})(\d*)/,          '($1) $2');
  this.value = v;
});

/* ============================================================
   VALIDAÇÃO DE CPF
============================================================ */
function validarCPF(raw) {
  const cpf = raw.replace(/\D/g, '');
  if (cpf.length !== 11 || /^(\d)\1{10}$/.test(cpf)) return false;
  let soma = 0, resto;
  for (let i = 1; i <= 9; i++) soma += +cpf[i - 1] * (11 - i);
  resto = (soma * 10) % 11;
  if (resto === 10 || resto === 11) resto = 0;
  if (resto !== +cpf[9]) return false;
  soma = 0;
  for (let i = 1; i <= 10; i++) soma += +cpf[i - 1] * (12 - i);
  resto = (soma * 10) % 11;
  if (resto === 10 || resto === 11) resto = 0;
  return resto === +cpf[10];
}

/* ============================================================
   HELPERS DE ESTADO DE CAMPO
============================================================ */
function setError(id, msg) {
  const field = document.getElementById('field-' + id);
  const msgEl = document.getElementById('msg-'   + id);
  if (!field) return;
  field.classList.remove('is-valid');
  field.classList.add('is-error');
  if (msgEl) msgEl.textContent = msg;
}

function setValid(id, msg) {
  const field = document.getElementById('field-' + id);
  const msgEl = document.getElementById('msg-'   + id);
  if (!field) return;
  field.classList.remove('is-error');
  field.classList.add('is-valid');
  if (msgEl) msgEl.textContent = msg || '';
}

function clearState(id) {
  const field = document.getElementById('field-' + id);
  const msgEl = document.getElementById('msg-'   + id);
  if (!field) return;
  field.classList.remove('is-error', 'is-valid');
  if (msgEl) msgEl.textContent = '';
}

/* ============================================================
   REGRAS DE VALIDAÇÃO
============================================================ */
function validateField(id) {
  const el = document.getElementById(id);
  if (!el) return true;
  const val = el.value.trim();

  if (id === 'nome') {
    if (!val)                                 { setError('nome', 'Nome é obrigatório.'); return false; }
    if (val.split(/\s+/).filter(Boolean).length < 2) { setError('nome', 'Informe o nome completo (nome e sobrenome).'); return false; }
    if (val.length < 5)                       { setError('nome', 'Nome muito curto.'); return false; }
    setValid('nome'); return true;
  }

  if (id === 'email') {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
    if (!val)         { setError('email', 'E-mail é obrigatório.'); return false; }
    if (!re.test(val)){ setError('email', 'Informe um e-mail válido.'); return false; }
    setValid('email'); return true;
  }

  if (id === 'matricula') {
    if (!val)           { setError('matricula', 'Matrícula é obrigatória.'); return false; }
    if (val.length < 4) { setError('matricula', 'Matrícula deve ter ao menos 4 dígitos.'); return false; }
    setValid('matricula'); return true;
  }

  if (id === 'cpf') {
    if (!val)             { setError('cpf', 'CPF é obrigatório.'); return false; }
    if (!validarCPF(val)) { setError('cpf', 'CPF inválido. Verifique os dígitos.'); return false; }
    setValid('cpf'); return true;
  }

  if (id === 'escola') {
    if (!val) { setError('escola', 'Nome da escola é obrigatório.'); return false; }
    setValid('escola'); return true;
  }

  if (id === 'serie') {
    if (!val) { setError('serie', 'Selecione a série.'); return false; }
    setValid('serie'); return true;
  }

  return true;
}

/* ============================================================
   LIVE VALIDATION (blur)
============================================================ */
['nome', 'email', 'matricula', 'cpf', 'escola', 'serie'].forEach(id => {
  const el = document.getElementById(id);
  if (!el) return;
  el.addEventListener('blur', () => {
    if (el.value.trim()) validateField(id);
  });
  el.addEventListener('input', () => {
    const field = document.getElementById('field-' + id);
    if (field && field.classList.contains('is-error')) validateField(id);
  });
});

/* ============================================================
   SUBMIT
============================================================ */
document.getElementById('mainForm').addEventListener('submit', function (e) {
  e.preventDefault();

  const fields   = ['nome', 'email', 'matricula', 'cpf', 'escola', 'serie'];
  const allValid = fields.map(validateField).every(Boolean);

  // valida checkbox
  const check    = document.getElementById('confirmacao');
  const checkMsg = document.getElementById('msg-confirmacao');
  if (!check.checked) {
    checkMsg.textContent = 'Você precisa confirmar as informações antes de enviar.';
    if (allValid) check.closest('.form-row').scrollIntoView({ behavior: 'smooth', block: 'center' });
  } else {
    checkMsg.textContent = '';
  }

  if (!allValid || !check.checked) {
    const firstError = document.querySelector('.field.is-error');
    if (firstError) firstError.scrollIntoView({ behavior: 'smooth', block: 'center' });
    return;
  }

  // --- loading state ---
  const btn      = document.getElementById('submitBtn');
  const label    = btn.querySelector('.btn__label');
  const loader   = btn.querySelector('.btn__loader');
  btn.disabled   = true;
  label.hidden   = true;
  loader.hidden  = false;

  // Simula requisição — substitua por fetch() real
  setTimeout(() => {
    document.getElementById('mainForm').hidden    = true;
    document.getElementById('successState').hidden = false;
    document.getElementById('successState').scrollIntoView({ behavior: 'smooth', block: 'center' });
  }, 1600);
});

/* ============================================================
   RESET
============================================================ */
function resetForm() {
  const form = document.getElementById('mainForm');
  form.reset();

  ['nome', 'email', 'matricula', 'cpf', 'escola', 'serie', 'telefone'].forEach(clearState);

  document.getElementById('msg-confirmacao').textContent = '';

  const btn    = document.getElementById('submitBtn');
  btn.disabled = false;
  btn.querySelector('.btn__label').hidden = false;
  btn.querySelector('.btn__loader').hidden = true;

  document.getElementById('successState').hidden = true;
  form.hidden = false;

  document.getElementById('atualizar').scrollIntoView({ behavior: 'smooth', block: 'start' });
}

/* ============================================================
   SMOOTH HEADER SHADOW
============================================================ */
window.addEventListener('scroll', () => {
  const header = document.querySelector('.header');
  header.style.boxShadow = window.scrollY > 10
    ? '0 2px 20px rgba(0,0,0,.25)'
    : '0 1px 0 rgba(255,255,255,.06)';
}, { passive: true });
