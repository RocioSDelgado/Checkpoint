document.addEventListener('DOMContentLoaded', () => {
const $ = (sel, root = document) => root.querySelector(sel);
const $$ = (sel, root = document) => Array.from(root.querySelectorAll(sel));


const norm = (s = '') =>
String(s)
.toLowerCase()
.normalize('NFD')
.replace(/[\u0300-\u036f]/g, '')
.trim();

const debounce = (fn, ms = 120) => {
let t;
return (...args) => {
clearTimeout(t);
t = setTimeout(() => fn(...args), ms);
};
};

const sortSel = $('form select[name="sort"]');
if (sortSel?.form) {
sortSel.addEventListener('change', () => sortSel.form.submit());
}

const quickFilter = $('#quickFilter');
if (quickFilter) {
const cards = $$('[data-game-card]');
const filtra = () => {
const q = norm(quickFilter.value);
cards.forEach(card => {
const title = norm(card.dataset.title || '');
const plats = norm(card.dataset.platform || '');
card.style.display =
(title.includes(q) || plats.includes(q)) ? '' : 'none';
});
};
quickFilter.addEventListener('input', debounce(filtra, 120));
}

try {
const url = new URL(window.location.href);
const msg = url.searchParams.get('ok');
if (msg) {
showToast(msg);
url.searchParams.delete('ok');
history.replaceState(
{},
'',
url.pathname + (url.search ? url.search : '') + url.hash
);
}
} catch {
}
});


function showToast(message = 'Acción realizada') {
let t = document.getElementById('toastNotice');
if (!t) {
t = document.createElement('div');
t.id = 'toastNotice';
t.className = 'toast-notice';
t.setAttribute('role', 'status');
t.setAttribute('aria-live', 'polite');
t.innerHTML = `
<span class="toast-icon">✓</span>
<span class="toast-msg"></span>
<button class="toast-close" aria-label="Cerrar">×</button>
`;
document.body.appendChild(t);
t.querySelector('.toast-close')?.addEventListener('click', () => {
t.classList.remove('show');
});
}

const msgEl = t.querySelector('.toast-msg');
if (msgEl) msgEl.textContent = String(message);

t.classList.add('show');
clearTimeout(showToast._tmr);
showToast._tmr = setTimeout(() => t.classList.remove('show'), 2800);
}
