(() => {
  const home = document.body.classList.contains('home-page');
  const translations = [...document.querySelectorAll('[data-fa]')].map(node => ({ node, fa: node.dataset.fa, de: node.dataset.de, en: node.innerHTML }));
  let language = document.documentElement.lang;
  if (home) {
    try { if (['fa', 'en', 'de'].includes(localStorage.getItem('movim-language'))) language = localStorage.getItem('movim-language'); } catch (_) {}
  }
  const fa = () => language === 'fa';
  const de = () => language === 'de';
  const toggles = document.querySelectorAll('button.language-toggle');
  const docsRoot = () => fa() ? 'docs/' : de() ? 'docs-de/' : 'docs-en/';
  function renderLanguage() {
    if (!home) return;
    document.documentElement.lang = language;
    document.documentElement.dir = fa() ? 'rtl' : 'ltr';
    translations.forEach(item => { item.node.innerHTML = item[language]; });
    toggles.forEach(button => button.setAttribute('aria-current', String(button.lang === language)));
    document.title = fa() ? 'موویم | ویرایشگر و راهنمای نصب' : de() ? 'movim | Editor und Installation' : 'movim | Editor and installation';
    document.querySelector('[data-nav-label]')?.setAttribute('aria-label', fa() ? 'ناوبری اصلی' : de() ? 'Hauptnavigation' : 'Main navigation');
    document.querySelector('[data-editor-label]')?.setAttribute('aria-label', fa() ? 'پیش‌نمایش تعاملی محیط movim' : de() ? 'Interaktive Vorschau von Movim' : 'Interactive preview of movim');
    document.querySelectorAll('[data-docs-link]').forEach(link => { link.href = docsRoot() + 'README.html'; });
    document.querySelectorAll('[data-ai-guide]').forEach(link => { link.href = docsRoot() + 'AI-PANEL.html'; });
    document.querySelectorAll('[data-install-link]').forEach(link => { link.href = docsRoot() + '19-platform-install.html'; });
    document.querySelectorAll('[data-guide-fa]').forEach(link => { link.href = fa() ? link.dataset.guideFa : link.dataset.guideEn; });
    document.querySelectorAll('[data-open-search]').forEach(button => button.setAttribute('aria-label', fa() ? 'جست‌وجوی مستندات' : de() ? 'Handbuch durchsuchen' : 'Search documentation'));
    document.querySelector('[data-copy-label]')?.setAttribute('aria-label', fa() ? 'کپی دستور' : de() ? 'Befehl kopieren' : 'Copy command');

  }
  toggles.forEach(button => button.addEventListener('click', () => {
    language = button.lang;
    try { localStorage.setItem('movim-language', language); } catch (_) {}
    renderLanguage();
  }));
  renderLanguage();
  document.querySelectorAll('a.language-toggle').forEach(link => link.addEventListener('click', () => { try { localStorage.setItem('movim-language', link.lang); } catch (_) {} }));
  document.querySelectorAll('.docs-page a[href="../index.html"], .docs-page a[href="../index.html#download"]').forEach(link => link.addEventListener('click', () => { try { localStorage.setItem('movim-language', language); } catch (_) {} }));

  const tabs = [...document.querySelectorAll('[data-preview]')];
  function selectPreview(tab) {
    tabs.forEach(item => {
      const selected = item === tab;
      item.classList.toggle('active', selected);
      item.setAttribute('aria-selected', String(selected));
      item.tabIndex = selected ? 0 : -1;
      document.getElementById(item.getAttribute('aria-controls')).hidden = !selected;
    });
  }
  tabs.forEach((tab, index) => {
    tab.addEventListener('click', () => selectPreview(tab));
    tab.addEventListener('keydown', event => {
      const movement = { ArrowRight: 1, ArrowLeft: -1, Home: -index, End: tabs.length - 1 - index }[event.key];
      if (movement === undefined) return;
      event.preventDefault();
      const next = tabs[(index + movement + tabs.length) % tabs.length];
      selectPreview(next);
      next.focus();
    });
  });

  document.querySelectorAll('[data-copy], .copy-code').forEach(button => button.addEventListener('click', async () => {
    const text = button.dataset.copy || button.closest('.code-block').querySelector('code').textContent;
    const original = button.textContent;
    try {
      await navigator.clipboard.writeText(text);
      button.textContent = fa() ? 'کپی شد ✓' : de() ? 'Kopiert ✓' : 'Copied ✓';
    } catch (_) {
      button.textContent = fa() ? 'متن را انتخاب کن' : de() ? 'Text auswählen' : 'Select the text';
    }
    setTimeout(() => { button.textContent = original; }, 1800);
  }));

  const dialog = document.getElementById('search-dialog');
  const input = document.getElementById('doc-search');
  const results = document.getElementById('search-results');
  const info = document.getElementById('search-info');
  let pages = null;
  let loading = null;
  let searchFailed = false;
  const rootForLanguage = () => home ? docsRoot() : './';
  let searchRoot;
  if (!home) translations.forEach(item => { item.node.innerHTML = item[language]; });
  function renderSearch() {
    results.replaceChildren();
    if (searchFailed) { info.textContent = fa() ? 'جست‌وجو بارگیری نشد. فهرست فصل‌ها همچنان در دسترس است؛ دوباره امتحان کن.' : de() ? 'Suche nicht verfügbar. Das Inhaltsverzeichnis ist weiterhin verfügbar.' : 'Search could not load. The chapter index is still available; try again.'; return; }
    if (!pages) { info.textContent = fa() ? 'در حال بارگیری فهرست…' : de() ? 'Handbuch wird geladen…' : 'Loading documentation…'; return; }
    const matches = window.movimSearch.searchPages(pages, input.value);
    info.textContent = input.value.trim() ? (matches.length ? (fa() ? `${matches.length.toLocaleString('fa')} نتیجه` : de() ? `${matches.length} Treffer` : `${matches.length} results`) : (fa() ? 'نتیجه‌ای پیدا نشد. عبارت دیگری امتحان کن.' : de() ? 'Keine Treffer. Versuche einen anderen Suchbegriff.' : 'No results. Try another search.')) : (fa() ? 'شروع مطالعه؛ یا در متن تمام فصل‌ها جست‌وجو کن.' : de() ? 'Alle Kapitel durchsuchen.' : 'Search any section of the English guide.');
    matches.forEach(page => {
      const item = document.createElement('li');
      const link = document.createElement('a');
      link.href = searchRoot + page.html;
      const title = document.createElement('strong');
      title.textContent = page.title;
      const excerpt = document.createElement('p');
      excerpt.textContent = page.excerpt;
      const file = document.createElement('small');
      file.textContent = page.html.replace('.html', '.md');
      link.append(title, excerpt, file);
      item.append(link);
      results.append(item);
    });
  }
  async function openSearch() {
    if (!dialog) return;
    const root = rootForLanguage();
    if (searchRoot !== root) {
      searchRoot = root; pages = null; loading = null; searchFailed = false;
    }
    dialog.dir = fa() ? 'rtl' : 'ltr';
    input.placeholder = fa() ? 'مثلاً دیباگ، تم یا Space ff…' : de() ? 'Handbuch durchsuchen…' : 'Search the English guide…';
    document.getElementById('search-title').textContent = fa() ? 'جست‌وجوی مستندات' : de() ? 'Handbuch durchsuchen' : 'Search documentation';
    dialog.querySelector('[data-close-search]').setAttribute('aria-label', fa() ? 'بستن جست‌وجو' : de() ? 'Suche schließen' : 'Close search');
    results.setAttribute('aria-label', fa() ? 'نتایج جست‌وجو' : de() ? 'Suchergebnisse' : 'Search results');
    if (!dialog.open) dialog.showModal();
    input.focus();
    renderSearch();
    if (!loading && !pages) {
      searchFailed = false;
      loading = fetch(searchRoot + 'search.json?v=' + encodeURIComponent(document.body.dataset.searchVersion)).then(response => { if (!response.ok) throw new Error('Search unavailable'); return response.json(); }).then(data => { if (root === searchRoot) pages = data; }).catch(() => { if (root === searchRoot) searchFailed = true; }).finally(() => { if (root === searchRoot) { loading = null; renderSearch(); } });
    }
    await loading;
  }
  document.querySelectorAll('[data-open-search]').forEach(button => button.addEventListener('click', openSearch));
  input?.addEventListener('input', renderSearch);
  dialog?.querySelector('[data-close-search]').addEventListener('click', () => dialog.close());
  dialog?.querySelector('form').addEventListener('submit', event => {
    event.preventDefault();
    results.querySelector('a')?.click();
  });
  dialog?.addEventListener('click', event => {
    if (event.target !== dialog) return;
    const bounds = dialog.getBoundingClientRect();
    if (event.clientX < bounds.left || event.clientX > bounds.right || event.clientY < bounds.top || event.clientY > bounds.bottom) dialog.close();
  });
  results?.addEventListener('click', event => { if (event.target.closest('a')) dialog.close(); });
  document.addEventListener('keydown', event => {
    const typing = event.target.closest('input,textarea,select,[contenteditable="true"]');
    if (((event.ctrlKey || event.metaKey) && event.key.toLowerCase() === 'k') || (event.key === '/' && !typing && !event.ctrlKey && !event.metaKey && !event.altKey)) { event.preventDefault(); openSearch(); }
    if (!dialog?.open || !['ArrowDown', 'ArrowUp'].includes(event.key)) return;
    event.preventDefault();
    const links = [...results.querySelectorAll('a')];
    if (!links.length) return;
    const current = links.indexOf(document.activeElement);
    const next = current < 0 ? (event.key === 'ArrowDown' ? 0 : links.length - 1) : (current + (event.key === 'ArrowDown' ? 1 : -1) + links.length) % links.length;
    links[next].focus();
  });

  const tocLinks = [...document.querySelectorAll('.docs-toc a')];
  if (tocLinks.length && typeof IntersectionObserver === 'function') {
    const observer = new IntersectionObserver(entries => {
      const visible = entries.filter(entry => entry.isIntersecting).sort((first, second) => first.boundingClientRect.top - second.boundingClientRect.top)[0];
      if (!visible) return;
      tocLinks.forEach(link => link.setAttribute('aria-current', String(decodeURIComponent(link.hash.slice(1)) === visible.target.id)));
    }, { rootMargin: '-90px 0px -65% 0px' });
    document.querySelectorAll('.markdown h2, .markdown h3').forEach(heading => observer.observe(heading));
  }
})();
