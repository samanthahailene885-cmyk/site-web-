(function () {
  const data = window.MONPSY;
  const topics = data.topics;
  const people = data.people;
  const groups = data.groups;
  const courses = data.courses;
  const articles = data.articles;
  const payments = data.payments;
  const faq = data.faq;

  const NAV = [
    ['accueil', 'Accueil'],
    ['psychologues', 'Psychologues'],
    ['groupes', 'Groupes de parole'],
    ['formations', 'Formations'],
    ['articles', 'Articles'],
    ['apropos', 'À propos'],
  ];

  const ICONS = {
    arrow: 'M5 12h14m-6-6 6 6-6 6',
    back: 'M19 12H5m6 6-6-6 6-6',
    chevron: 'm6 9 6 6 6-6',
    heart: 'M20.8 4.6a5.5 5.5 0 0 0-7.8 0l-1 1-1-1a5.5 5.5 0 0 0-7.8 7.8l1 1L12 21l7.8-7.6 1-1a5.5 5.5 0 0 0 0-7.8Z',
    shield: 'M12 22s7-3.7 7-10V5l-7-3-7 3v7c0 6.3 7 10 7 10Zm-3-10 2 2 4-4',
    clock: 'M12 7v5l3 2m7-2a10 10 0 1 1-20 0 10 10 0 0 1 20 0Z',
    chat: 'M21 11.5a8.5 8.5 0 0 1-8.5 8.5 9 9 0 0 1-4-.9L3 21l1.8-5a9 9 0 0 1-.8-4 8.5 8.5 0 0 1 8.5-8.5h.5a8.5 8.5 0 0 1 8 8Z',
    phone: 'M8 2h8a2 2 0 0 1 2 2v16a2 2 0 0 1-2 2H8a2 2 0 0 1-2-2V4a2 2 0 0 1 2-2Zm4 16h.01',
    video: 'M3 5h12v14H3zm12 5 6-4v12l-6-4',
    check: 'm5 12 4 4L19 6',
    waves: 'M2 7c3-4 7-4 10 0s7 4 10 0M2 12c3-4 7-4 10 0s7 4 10 0M2 17c3-4 7-4 10 0s7 4 10 0',
    rain: 'M6 15a4 4 0 0 1 0-8 6 6 0 0 1 11.7 1A3.5 3.5 0 1 1 18 15H6Zm2 3-1 2m6-2-1 2m6-2-1 2',
    users: 'M16 21v-2a4 4 0 0 0-4-4H7a4 4 0 0 0-4 4v2m19 0v-2a4 4 0 0 0-3-3.9M13.5 7.5a4 4 0 1 1-8 0 4 4 0 0 1 8 0Zm3-3.8a4 4 0 0 1 0 7.6',
    sun: 'M12 2v2m0 16v2M2 12h2m16 0h2M5 5l1.5 1.5m11 11L19 19M5 19l1.5-1.5m11-11L19 5m-2 7a5 5 0 1 1-10 0 5 5 0 0 1 10 0Z',
    sprout: 'M12 22v-7m0 1C5 16 2 12 2 6c6 0 10 3 10 9m0 0c0-6 4-9 10-10 0 6-3 10-10 10',
    leaf: 'M3 21 15 9M5 19C-1 7 11 3 21 3c0 10-4 22-16 16Z',
    pin: 'M20 10c0 5-8 11-8 11S4 15 4 10a8 8 0 1 1 16 0Zm-5 0a3 3 0 1 1-6 0 3 3 0 0 1 6 0Z',
    globe: 'M22 12a10 10 0 1 1-20 0 10 10 0 0 1 20 0ZM2 12h20m-10 10c-5-5-5-15 0-20 5 5 5 15 0 20Z',
    cal: 'M3 6h18v15H3zM7 3v6m10-6v6M3 11h18',
    menu: 'M3 6h18M3 12h18M3 18h18',
    close: 'm6 6 12 12M6 18 18 6',
    search: 'm21 21-5-5m2-5a7 7 0 1 1-14 0 7 7 0 0 1 14 0Z',
    mail: 'M3 5h18v14H3zm0 1 9 7 9-7',
  };

  const TONE = {
    anxiete: 'tone-sky',
    tristesse: 'tone-lilac',
    famille: 'tone-sand',
    couple: 'tone-rose',
    travail: 'tone-gold',
    ado: 'tone-mint',
    deuil: 'tone-cloud',
  };

  const MARK = '<svg width="44" height="44" viewBox="0 0 44 44" aria-hidden="true"><rect width="44" height="44" rx="12" fill="#1a3c34"/><path d="M28.8 14.9c-2.2-1.7-5.1-1-6.8 1.2-1.7-2.2-4.6-2.9-6.8-1.2-2.6 2-2.5 5.5-.3 7.9l7.1 7 7.1-7c2.2-2.4 2.3-5.9-.3-7.9Z" fill="none" stroke="#ffffff" stroke-width="2" stroke-linejoin="round"/><path d="M11 31l4.4-1.2" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/><circle cx="32.5" cy="11.5" r="2.5" fill="#c4704a"/></svg>';

  const header = document.getElementById('header');
  const main = document.getElementById('main');
  const footer = document.getElementById('footer');
  const modalRoot = document.getElementById('modal-root');

  const budgetValues = [10000, 15000, 20000];
  let menuOpen = false;
  let selected = [];
  let joins = {};
  let booking = null;
  let lastFocus = null;
  let active = 'accueil';
  let chooserMode = false;
  let dir = { q: '', filters: {} };
  let grpCat = '';
  let courseCat = '';
  let art = { q: '', cat: '' };

  function esc(value) {
    return String(value).replace(/[&<>"']/g, (char) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[char]));
  }

  function icon(name, size) {
    const path = ICONS[name] || ICONS.heart;
    return `<svg class="ico" width="${size || 20}" height="${size || 20}" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.65" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="${path}"/></svg>`;
  }

  function price(amount) {
    return `${new Intl.NumberFormat('fr-FR').format(amount)} FCFA`;
  }

  function norm(value) {
    return value.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g, '');
  }

  function distinct(items) {
    return [...new Set(items)];
  }

  function topicName(id) {
    const topic = topics.find((item) => item.id === id);
    return topic ? topic.name : id;
  }

  function nextDate(days) {
    const date = new Date();
    date.setDate(date.getDate() + days);
    return date;
  }

  function formatDate(date) {
    return new Intl.DateTimeFormat('fr-FR', { weekday: 'long', day: 'numeric', month: 'long' }).format(date);
  }

  function groupDate(item) {
    const delta = (item.day - new Date().getDay() + 7) % 7 || 7;
    return `${formatDate(nextDate(delta))} · ${item.when.split(', ')[1]} GMT`;
  }

  const slots = [1, 2, 3].flatMap((days) => ['09 h 00', '18 h 00'].map((time) => `${formatDate(nextDate(days))} · ${time} GMT`));

  function personInitials(person) {
    return person.n.split(' ').map((part) => part[0]).join('');
  }

  function spots(group) {
    return Math.max(0, group.left - (joins[group.title] || 0));
  }

  function spotLabel(count) {
    if (!count) return 'Complet';
    return `${count} place${count > 1 ? 's' : ''} disponible${count > 1 ? 's' : ''}`;
  }

  function photo(name, alt, cls, initials) {
    const init = initials ? ` data-initials="${esc(initials)}"` : '';
    return `<img src="assets/${esc(name)}.webp" alt="${esc(alt)}" class="${cls}"${init}>`;
  }

  function tags(items) {
    return `<div class="tags">${items.map((item) => `<span class="badge badge-sky">${esc(item)}</span>`).join('')}</div>`;
  }

  function meta(name, text) {
    return `<p class="meta">${icon(name, 16)}<span>${text}</span></p>`;
  }

  function logo(onDark) {
    return `<a class="logo${onDark ? ' on-dark' : ''}" href="#accueil" aria-label="Monpsy Africa, accueil">${MARK}<span class="word">Monpsy <em>Africa</em></span></a>`;
  }

  function heading(label, title, desc, link, action, center) {
    const linkHtml = link ? `<a class="btn btn-ghost" href="${link}">${esc(action)} ${icon('arrow', 17)}</a>` : '';
    return `<div class="section-head${center ? ' center' : ''}"><div><p class="eyebrow"><i></i>${esc(label)}</p><h2>${esc(title)}</h2>${desc ? `<p class="sub">${esc(desc)}</p>` : ''}</div>${linkHtml}</div>`;
  }

  function intro(label, title, desc, solo) {
    return `<section class="intro${solo ? ' solo' : ''}"><div class="wrap"><p class="eyebrow"><i></i>${esc(label)}</p><h1>${esc(title)}</h1><p class="lede">${esc(desc)}</p></div></section>`;
  }

  function emptyBlock(action) {
    return `<div class="empty">${icon('search', 28)}<h3>Aucun résultat ne correspond</h3><p>Essayez d’élargir votre recherche ou de retirer un filtre.</p><button type="button" class="btn btn-line" data-action="${action}">Réinitialiser</button></div>`;
  }

  function chipRow(group, options, current, allLabel) {
    const items = [{ value: '', title: allLabel }, ...options];
    return `<div class="chips">${items.map((item) => `<button type="button" class="chip${current === item.value ? ' is-on' : ''}" aria-pressed="${current === item.value}" data-action="chip" data-chip-group="${group}" data-value="${esc(item.value)}">${esc(item.title)}</button>`).join('')}</div>`;
  }

  function paymentList() {
    const colors = ['#e07b31', '#3ba6db', '#efbe26', '#4588a9', '#14283a'];
    return `<div class="pays">${payments.map((item, index) => `<span class="pay"><i style="background:${colors[index]}"></i>${esc(item)}</span>`).join('')}</div>`;
  }

  function personCard(person, index) {
    const href = `#profil/${index}${chooserMode ? '?rdv=1' : ''}`;
    const label = chooserMode ? 'Choisir' : 'Voir le profil';
    return `<article class="card"><div class="media">${photo(person.photo, person.n, 'cover portrait', personInitials(person))}<span class="badge badge-white" title="Badge de démonstration">${icon('shield', 15)} Vérifié · démo</span></div><div class="card-body"><div><h3>${esc(person.n)}</h3><p class="role">${esc(person.r)}</p></div>${meta('pin', `${esc(person.v)}, ${esc(person.p)} · ${person.years} ans d’expérience`)}${meta('globe', esc(person.l.join(' · ')))}${tags(person.tg)}<div class="card-foot"><div><strong class="price">${price(person.price)}</strong><span class="small muted">par séance · 45 min</span></div><a class="btn btn-line" href="${href}">${label} ${icon('arrow', 17)}</a></div></div></article>`;
  }

  function groupCard(item, index) {
    const left = spots(item);
    const button = left > 0 ? `<button type="button" class="btn btn-line" data-action="book-group" data-index="${index}">Rejoindre le groupe ${icon('arrow', 17)}</button>` : '';
    return `<article class="card"><div class="media">${photo(item.photo, '', 'cover')}<span class="badge badge-sand">${esc(topicName(item.tag))}</span></div><div class="card-body"><h3>${esc(item.title)}</h3><p class="muted">${esc(item.desc)}</p>${meta('users', `${esc(item.host)} · ${10 - left}/10 inscrits`)}${meta('cal', esc(groupDate(item)))}${meta('clock', esc(item.duration))}<span class="badge badge-mint">${spotLabel(left)}</span><div class="card-foot"><div><strong class="price">${price(item.price)}</strong><span class="small muted">par séance</span></div>${button}</div></div></article>`;
  }

  function courseCard(item, index) {
    return `<article class="card"><div class="media">${photo(item.photo, '', 'cover')}<span class="badge badge-sand">${esc(item.category)}</span></div><div class="card-body"><h3>${esc(item.title)}</h3>${meta('clock', esc(item.duration))}${meta('users', esc(item.audience))}${meta('cal', `${esc(item.date)} · date d’exemple`)}${meta('check', 'Attestation proposée')}<div class="card-foot"><strong class="price">${price(item.price)}</strong><button type="button" class="btn btn-line" data-action="book-course" data-index="${index}">S’inscrire ${icon('arrow', 17)}</button></div></div></article>`;
  }

  function articleCard(item, index) {
    return `<article class="card"><a class="card-link" href="#article/${index}" aria-label="Lire : ${esc(item.title)}"><div class="media">${photo(item.photo, '', 'cover')}</div><div class="card-body"><span class="badge badge-sky">${esc(item.category)}</span><h3>${esc(item.title)}</h3><p class="muted">${esc(item.desc)}</p>${meta('clock', `${esc(item.author)} · ${item.time} min de lecture`)}</div></a></article>`;
  }

  function heroHTML() {
    return `<section class="hero"><div class="wrap hero-grid"><div><div class="kicker"><i></i> La santé mentale, sans frontières</div><h1 class="display">Prendre soin de votre santé mentale, <span class="accent">où que vous soyez.<svg viewBox="0 0 500 18" preserveAspectRatio="none" aria-hidden="true"><path d="M4 13c130-14 256-12 491-5M45 16C190 6 325 7 454 12" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round"/></svg></span></h1><p class="lede">Rencontrez des psychologues qualifiés, échangez dans un cadre bienveillant et avancez à votre rythme.</p><div class="actions"><a class="btn btn-gold" href="#psychologues">Trouver un psychologue ${icon('arrow', 17)}</a><a class="btn btn-line" href="#groupes">Découvrir les groupes de parole ${icon('chat', 17)}</a></div></div><div class="hero-visual"><span class="blob" aria-hidden="true"></span><div class="hero-photo">${photo('hero', 'Trois adultes discutent et sourient dans un salon lumineux', 'hero-img')}</div><div class="float f1"><span class="ficon video">${icon('video', 16)}</span> Consultation en ligne</div><div class="float f2"><span class="ficon ok">${icon('shield', 17)}</span> Psychologues vérifiés</div><p class="hero-note">${icon('heart', 16)} Accompagnement personnalisé</p></div></div></section>`;
  }

  function trustHTML() {
    const items = [
      ['shield', 'Psychologues vérifiés', 'Qualifications contrôlées', 't-sky'],
      ['clock', '15 minutes offertes', 'Pour faire connaissance', 't-gold'],
      ['users', 'Groupes encadrés', 'De 6 à 10 personnes', 't-mint'],
      ['phone', 'Paiement Mobile Money', 'Simple et accessible', 't-sky'],
    ];
    return `<section class="trust"><div class="wrap trust-grid">${items.map(([name, title, caption, tone]) => `<div class="trust-item"><span class="ticon ${tone}">${icon(name, 21)}</span><span><strong>${title}</strong><span>${caption}</span></span></div>`).join('')}</div></section>`;
  }

  function feelingsHTML() {
    const buttons = topics.slice(0, 6).map((topic) => {
      const on = selected.includes(topic.id);
      return `<button type="button" class="feel${on ? ' is-on' : ''}" data-action="topic" data-id="${topic.id}" data-topic="${topic.id}" aria-pressed="${on}"><span class="feel-ico ${TONE[topic.id] || ''}">${icon(topic.icon, 23)}</span><span>${esc(topic.name)}</span><span class="feel-check">${icon('check', 12)}</span></button>`;
    }).join('');
    return `${heading('Un premier pas, à votre rythme', 'Comment vous sentez-vous aujourd’hui ?', 'Choisissez une ou plusieurs situations pour trouver un accompagnement qui vous correspond.', '', '', true)}<div class="feel-grid">${buttons}</div><div class="center-row"><button type="button" class="btn btn-dark" data-action="go-psy">Voir les psychologues adaptés<span id="feel-n">${selected.length ? ` (${selected.length})` : ''}</span> ${icon('arrow', 17)}</button></div>`;
  }

  function stepsHTML() {
    const steps = [
      ['search', 'Choisissez votre accompagnement', 'Trouvez un psychologue, un groupe ou une formation qui correspond à vos besoins.'],
      ['video', 'Rencontrez votre psychologue', 'Faites connaissance lors d’un premier échange de 15 minutes offert.'],
      ['sprout', 'Avancez à votre rythme', 'Poursuivez avec l’accompagnement qui vous convient, au moment qui vous convient.'],
    ];
    return `<section class="band band-sage"><div class="wrap">${heading('Le parcours Monpsy', 'Un pas après l’autre', '', '', '', true)}<div class="cols three">${steps.map(([name, title, desc], index) => `<article class="step"><div class="step-top"><span class="step-ico">${icon(name, 27)}</span><span class="step-no">0${index + 1}</span></div><h3>${esc(title)}</h3><p>${esc(desc)}</p></article>`).join('')}</div></div></section>`;
  }

  function homeHTML() {
    return `${heroHTML()}${trustHTML()}<section class="band band-plain"><div class="wrap">${feelingsHTML()}</div></section><section class="band band-sky"><div class="wrap">${heading('Des professionnels à votre écoute', 'Rencontrez nos psychologues', 'Des accompagnements dans votre langue. Les profils présentés sont fictifs.', '#psychologues', 'Tous les psychologues')}<div class="cols three">${people.slice(0, 3).map((person, index) => personCard(person, index)).join('')}</div></div></section><section class="band band-sand"><div class="wrap">${heading('Parler ensemble', 'Les prochains groupes de parole', 'Écouter, partager, se sentir moins seul : des rencontres en petit comité, encadrées par un psychologue.', '#groupes', 'Tous les groupes')}<div class="cols three">${groups.slice(0, 3).map((item, index) => groupCard(item, index)).join('')}</div></div></section><section class="band band-plain"><div class="wrap">${heading('Apprendre et transmettre', 'Se former à la santé mentale', 'Des formations courtes et accessibles, avec attestation.', '#formations', 'Toutes les formations')}<div class="cols three">${courses.slice(0, 3).map((item, index) => courseCard(item, index)).join('')}</div></div></section>${stepsHTML()}<section class="band band-plain"><div class="wrap">${heading('Le journal Monpsy', 'Comprendre, pour aller mieux', 'Des lectures pour mettre des mots sur ce que vous vivez.', '#articles', 'Tous les articles')}<div class="cols three">${articles.slice(0, 3).map((item, index) => articleCard(item, index)).join('')}</div></div></section>`;
  }

  function dirtyFilters() {
    return Boolean(dir.q || Object.values(dir.filters).some(Boolean) || (!chooserMode && selected.length));
  }

  function maxBudget() {
    const label = dir.filters['Budget maximum'];
    if (!label) return Infinity;
    const index = budgetValues.map(price).indexOf(label);
    return index < 0 ? Infinity : budgetValues[index];
  }

  function filteredPeople() {
    const query = norm(dir.q.trim());
    return people.map((person, index) => ({ person, index })).filter(({ person }) => {
      const haystack = norm([person.n, person.r, person.v, person.p, ...person.tg, ...person.l].join(' '));
      if (query && !haystack.includes(query)) return false;
      if (dir.filters.Pays && person.p !== dir.filters.Pays) return false;
      if (dir.filters.Langue && !person.l.includes(dir.filters.Langue)) return false;
      if (dir.filters['Spécialité'] && person.r !== dir.filters['Spécialité']) return false;
      if (dir.filters['Mode de consultation'] && !person.m.includes(dir.filters['Mode de consultation'])) return false;
      if (person.price > maxBudget()) return false;
      if (!chooserMode && selected.length && !person.t.some((topic) => selected.includes(topic))) return false;
      return true;
    });
  }

  function picksHTML() {
    if (chooserMode || !selected.length) return '';
    return `<strong>Vos choix :</strong>${selected.map((id) => `<button type="button" class="pick" data-action="topic" data-id="${id}" aria-label="Retirer le filtre ${esc(topicName(id))}">${esc(topicName(id))} ${icon('close', 16)}</button>`).join('')}`;
  }

  function peopleResults() {
    const list = filteredPeople();
    if (!list.length) return emptyBlock('reset-dir');
    return `<div class="cols three">${list.map(({ person, index }) => personCard(person, index)).join('')}</div>`;
  }

  function directoryHTML() {
    const fields = [
      ['Pays', distinct(people.map((person) => person.p))],
      ['Langue', distinct(people.flatMap((person) => person.l))],
      ['Spécialité', distinct(people.map((person) => person.r))],
      ['Mode de consultation', distinct(people.flatMap((person) => person.m))],
      ['Budget maximum', budgetValues.map(price)],
    ];
    const filters = fields.map(([label, options]) => {
      const value = dir.filters[label] || '';
      return `<label class="lbl">${esc(label)}<select class="input" data-filter="${esc(label)}"><option value="">Tous</option>${options.map((option) => `<option value="${esc(option)}"${option === value ? ' selected' : ''}>${esc(option)}</option>`).join('')}</select></label>`;
    }).join('');
    const list = filteredPeople();
    const title = chooserMode ? 'Avec qui souhaitez-vous échanger ?' : 'Trouvez le psychologue qui vous correspond.';
    const label = chooserMode ? 'Prendre rendez-vous' : 'Le répertoire Monpsy';
    return `${intro(label, title, 'Recherchez par langue, pays, spécialité ou budget. Les profils, prix et disponibilités sont des exemples.')}<section class="wrap page"><div class="panel"><label class="lbl">Rechercher un nom, une ville ou une expertise<span class="search">${icon('search', 18)}<input id="dir-q" class="input" type="search" placeholder="Rechercher un nom, une ville ou une expertise" value="${esc(dir.q)}"></span></label><div class="filter-grid">${filters}</div><div class="picks" id="picks">${picksHTML()}</div></div><div class="results-bar"><p id="dir-count" role="status">${list.length} profil${list.length === 1 ? '' : 's'}</p><button type="button" class="btn btn-ghost" id="dir-clear" data-action="reset-dir"${dirtyFilters() ? '' : ' hidden'}>Effacer les filtres</button></div><div id="dir-results">${peopleResults()}</div></section>`;
  }

  function profileHTML(person, index, fromChooser) {
    return `<section class="wrap page"><a class="btn btn-ghost back" href="${fromChooser ? '#rendez-vous' : '#psychologues'}">${icon('back', 17)} Retour aux psychologues</a><div class="profile"><article class="panel-card"><div class="who">${photo(person.photo, person.n, 'avatar', personInitials(person))}<div><span class="badge badge-mint">${icon('shield', 15)} Profil vérifié · exemple</span><h1>${esc(person.n)}</h1><p class="role">${esc(person.r)}</p>${meta('pin', `${esc(person.v)}, ${esc(person.p)}`)}</div></div><div class="blocks"><section><h2>Présentation</h2><p>${esc(person.bio)}</p></section><section><h2>Diplômes et expérience</h2><p>${esc(person.qualification)} · ${person.years} ans d’expérience (données fictives).</p></section><section><h2>Domaines d’expertise</h2>${tags(person.tg)}</section><section><h2>Langues et modes de consultation</h2><p>${esc(person.l.join(' · '))}<br>${esc(person.m.join(' · '))}</p></section></div></article><aside class="side"><h2>Tarifs et disponibilités</h2><p><strong class="price">${price(person.price)}</strong> <span class="muted">· séance de 45 min</span></p><label class="lbl">Créneau indicatif<select id="slot-select" class="input"><option value="">Choisir un créneau</option>${slots.map((slot) => `<option>${esc(slot)}</option>`).join('')}</select></label><button type="button" class="btn btn-gold" data-action="book-person" data-index="${index}" data-free="0">Réserver une consultation ${icon('arrow', 17)}</button><button type="button" class="btn btn-line" data-action="book-person" data-index="${index}" data-free="1">15 minutes offertes ${icon('arrow', 17)}</button><p class="small muted">Ce profil et les créneaux sont fictifs. Aucun rendez-vous réel ne sera pris.</p></aside></div></section>`;
  }

  function visibleGroups() {
    return groups.map((group, index) => ({ group, index })).filter(({ group }) => !grpCat || group.tag === grpCat);
  }

  function groupsHTML() {
    const options = topics.filter((topic) => groups.some((group) => group.tag === topic.id)).map((topic) => ({ value: topic.id, title: topic.name }));
    const list = visibleGroups();
    return `${intro('Écouter et se sentir écouté', 'Groupes de parole', 'Entre 6 et 10 personnes en visio, accompagnées par un psychologue. Vous pouvez prendre la parole ou simplement écouter.')}<section class="wrap page">${chipRow('group', options, grpCat, 'Tous les thèmes')}<div class="results-bar"><p id="group-count" role="status">${list.length} groupe${list.length === 1 ? '' : 's'} · démonstration</p></div><div id="group-results"><div class="cols three">${list.map(({ group, index }) => groupCard(group, index)).join('')}</div></div><div class="banner"><div><h2>Un groupe ne remplace pas un suivi individuel.</h2><p class="muted">Vous pouvez commencer par un échange de 15 minutes avec un psychologue pour savoir quel accompagnement vous convient.</p></div><a class="btn btn-line" href="#rendez-vous">Trouver un psychologue ${icon('arrow', 17)}</a></div></section>`;
  }

  function visibleCourses() {
    return courses.map((course, index) => ({ course, index })).filter(({ course }) => !courseCat || course.category === courseCat);
  }

  function coursesHTML() {
    const options = distinct(courses.map((course) => course.category)).map((category) => ({ value: category, title: category }));
    const list = visibleCourses();
    const offers = [
      ['Pour votre entreprise ou association', 'Ateliers sur mesure : gestion du stress, écoute active ou prévention de l’épuisement.', 'Demander un devis'],
      ['Vous animez des formations ?', 'Proposez une formation ou un groupe de parole à Monpsy Africa.', 'Devenir partenaire'],
    ];
    return `${intro('Apprendre et transmettre', 'Formations en santé mentale', 'Apprenez à reconnaître la détresse, à écouter et à orienter. Des formats courts avec attestation, ouverts aux particuliers et aux équipes.')}<section class="wrap page">${chipRow('course', options, courseCat, 'Toutes les catégories')}<div class="results-bar"><p id="course-count" role="status">${list.length} formation${list.length === 1 ? '' : 's'} · démonstration</p></div><div id="course-results"><div class="cols three">${list.map(({ course, index }) => courseCard(course, index)).join('')}</div></div><div class="duo spacer">${offers.map(([title, desc, action]) => `<article class="soft bg-sand"><h2>${esc(title)}</h2><p class="muted">${esc(desc)}</p><button type="button" class="btn btn-line" data-action="book-info" data-kind="${esc(action)}" data-title="${esc(title)}">${esc(action)} ${icon('arrow', 17)}</button></article>`).join('')}</div></section>`;
  }

  function visibleArticles() {
    const query = norm(art.q.trim());
    return articles.map((item, index) => ({ item, index })).filter(({ item }) => {
      if (art.cat && item.category !== art.cat) return false;
      const haystack = norm([item.title, item.desc, item.author, item.category].join(' '));
      return !query || haystack.includes(query);
    });
  }

  function articlesHTML() {
    const lead = articles[0];
    const options = distinct(articles.map((item) => item.category)).map((category) => ({ value: category, title: category }));
    const list = visibleArticles();
    const featuredHidden = art.cat || art.q.trim() ? ' hidden' : '';
    return `${intro('Le journal Monpsy', 'Comprendre, pour aller mieux.', 'Des repères en santé mentale pour le quotidien : anxiété, travail, famille et bien-être. Contenus et signatures de démonstration.')}<section class="wrap page"><article class="feature" id="featured"${featuredHidden}>${photo(lead.photo, '', 'feature-img')}<div class="feature-body"><p class="eyebrow"><i></i>À la une</p><h2>${esc(lead.title)}</h2><p class="deck">${esc(lead.desc)}</p>${meta('clock', `${esc(lead.author)} · ${lead.time} min de lecture`)}<div class="actions"><a class="btn btn-gold" href="#article/0">Lire l’article ${icon('arrow', 17)}</a></div></div></article><div class="panel"><label class="lbl">Rechercher un article<span class="search">${icon('search', 18)}<input id="art-q" class="input" type="search" placeholder="Rechercher un article" value="${esc(art.q)}"></span></label>${chipRow('art', options, art.cat, 'Toutes les catégories')}</div><div class="results-bar"><p id="art-count" role="status">${list.length} article${list.length === 1 ? '' : 's'}</p></div><div id="art-results">${list.length ? `<div class="cols three">${list.map(({ item, index }) => articleCard(item, index)).join('')}</div>` : emptyBlock('reset-art')}</div></section>`;
  }

  function articleHTML(item) {
    const others = articles.map((article, index) => ({ article, index })).filter(({ article }) => article !== item).slice(0, 3);
    return `<section class="wrap page"><a class="btn btn-ghost back" href="#articles">${icon('back', 17)} Tous les articles</a><div class="article-layout"><article><p class="eyebrow"><i></i>${esc(item.category)}</p><h1>${esc(item.title)}</h1><p class="deck">${esc(item.desc)}</p>${meta('clock', `${esc(item.author)} · ${esc(item.date)} · ${item.time} min`)}${photo(item.photo, '', 'article-hero')}<div class="prose">${item.body.map((paragraph) => `<p>${esc(paragraph)}</p>`).join('')}<p class="callout">Article de démonstration à visée informative. Il ne remplace pas un avis médical ou psychologique.</p></div></article><aside class="aside"><h2>À lire aussi</h2><div class="more">${others.map(({ article, index }) => `<a href="#article/${index}"><span>${esc(article.category)}</span>${esc(article.title)}</a>`).join('')}</div></aside></div></section>`;
  }

  function aboutHTML() {
    return `${intro('À propos de Monpsy Africa', 'La santé mentale, accessible partout en Afrique.', 'Notre projet rapproche les personnes et les psychologues, au-delà des distances, des langues et des tabous.')}<section class="wrap page stack-lg"><article class="split-card">${photo('hero', 'Trois personnes échangent dans un salon', 'split-img')}<div class="card-body"><p class="eyebrow"><i></i>Notre raison d’être</p><h2>Lever les obstacles à l’écoute.</h2><p class="muted"><strong>Notre mission :</strong> rendre l’accompagnement psychologique plus simple d’accès, quelles que soient la distance ou la langue.</p><p class="muted"><strong>Notre vision :</strong> une société où prendre soin de sa santé mentale est aussi naturel que prendre soin de sa santé physique.</p></div></article><div class="duo"><article class="soft bg-mint"><h2>Nos engagements</h2><ul class="bullets"><li>Qualifications vérifiées et prix affichés avant réservation.</li><li>Consultations confidentielles, non enregistrées.</li><li>Accompagnement en plusieurs langues et options audio selon le profil.</li></ul></article><article class="soft bg-sky"><h2>Des paiements accessibles</h2><p class="muted">Les moyens de paiement prévus. Aucun paiement n’est traité dans ce prototype.</p>${paymentList()}</article></div><div class="duo"><article class="soft bg-white"><h2>Vous êtes psychologue ?</h2><p class="muted">Proposez des consultations, animez des groupes ou partagez vos connaissances lors de formations. Le projet prévoit un agenda, des rappels et le paiement Mobile Money.</p><button type="button" class="btn btn-line" data-action="book-info" data-kind="Candidature" data-title="Devenir psychologue partenaire">Postuler ${icon('arrow', 17)}</button></article><article class="soft bg-white"><h2>Annoncer sur Monpsy Africa</h2><p class="muted">Bannière, carré ou encart éditorial, clairement signalés. Pas de publicité dans les consultations ou les formulaires, ni de ciblage par données de santé. Les annonces trompeuses, jeux d’argent et alcools sont exclus.</p><button type="button" class="btn btn-line" data-action="book-info" data-kind="Publicité" data-title="Kit annonceur Monpsy Africa">Demander le kit annonceur ${icon('arrow', 17)}</button></article></div><div>${heading('Les réponses à vos questions', 'Questions fréquentes')}<div class="stack">${faq.map(([question, answer]) => `<details class="faq"><summary>${esc(question)} ${icon('chevron', 18)}</summary><p>${esc(answer)}</p></details>`).join('')}</div></div><article class="urgent"><h2>Besoin d’aide tout de suite ?</h2><p class="muted">Monpsy Africa n’est pas un service d’urgence. En cas de danger immédiat ou si vous songez à vous faire du mal, contactez les urgences de votre pays ou le service de santé le plus proche. Si possible, parlez-en à une personne de confiance.</p></article></section>`;
  }

  function notFoundHTML() {
    return `<section class="wrap notfound"><h1>Page introuvable</h1><a class="btn btn-dark" href="#accueil">Retour à l’accueil ${icon('arrow', 17)}</a></section>`;
  }

  function entry(list, id) {
    if (!/^\d+$/.test(id)) return null;
    return list[Number(id)] || null;
  }

  function currentRoute() {
    const raw = location.hash.slice(1) === 'main' ? active : (location.hash.slice(1) || 'accueil');
    const [path, query = ''] = raw.split('?');
    const [page, id = ''] = path.split('/');
    const chooser = page === 'rendez-vous';
    const nav = page === 'profil' || chooser ? 'psychologues' : page === 'article' ? 'articles' : page;
    return { raw, path, page, id, query, chooser, nav };
  }

  function titleFor(route) {
    const known = ['accueil', 'psychologues', 'profil', 'groupes', 'formations', 'articles', 'article', 'apropos', 'conditions', 'confidentialite', 'rendez-vous'];
    if (!known.includes(route.page)) return 'Page introuvable · Monpsy Africa';
    if (route.page === 'profil') {
      const profile = entry(people, route.id);
      return profile ? `${profile.n} · Monpsy Africa` : 'Page introuvable · Monpsy Africa';
    }
    if (route.page === 'article') {
      const story = entry(articles, route.id);
      return story ? `${story.title} · Monpsy Africa` : 'Page introuvable · Monpsy Africa';
    }
    if (route.page === 'conditions') return 'Conditions d’utilisation · Monpsy Africa';
    if (route.page === 'confidentialite') return 'Confidentialité · Monpsy Africa';
    if (route.chooser) return 'Prendre rendez-vous · Monpsy Africa';
    const label = NAV.find(([id]) => id === route.nav)?.[1];
    return `${label || 'Démonstration'} · Monpsy Africa`;
  }

  function headerHTML(route) {
    const links = NAV.map(([id, label]) => `<a href="#${id}" class="${route.nav === id ? 'active' : ''}"${route.nav === id ? ' aria-current="page"' : ''}>${label}</a>`).join('');
    return `<div class="wrap header-bar">${logo(false)}<nav class="nav" aria-label="Navigation principale">${links}</nav><div class="header-actions"><a class="btn btn-gold header-cta" href="#rendez-vous">${icon('cal', 17)} Prendre rendez-vous</a><a class="icon-btn header-cal" href="#rendez-vous" aria-label="Prendre rendez-vous">${icon('cal', 18)}</a><button type="button" class="icon-btn menu-btn" aria-controls="mobile-nav" aria-expanded="${menuOpen}" aria-label="${menuOpen ? 'Fermer le menu' : 'Ouvrir le menu'}" data-action="menu">${icon(menuOpen ? 'close' : 'menu')}</button></div></div><div class="wrap"><nav id="mobile-nav" class="mobile-nav" aria-label="Navigation mobile"${menuOpen ? '' : ' hidden'}>${links}<a class="btn btn-gold" href="#rendez-vous">${icon('cal', 17)} Prendre rendez-vous</a></nav></div>`;
  }

  function footerHTML() {
    const links = NAV.map(([id, label]) => `<a href="#${id}">${label}</a>`).join('');
    return `<div class="wrap foot-grid"><div>${logo(true)}<p class="foot-muted">Un espace bienveillant pour prendre soin de votre santé mentale, où que vous soyez.</p><p class="pill">Prototype · données fictives</p></div><div><h2>Explorer</h2><div class="foot-links">${links}</div></div><div><h2>Nous retrouver</h2><a class="contact-link" href="mailto:contact@monpsy.africa">${icon('mail', 17)} contact@monpsy.africa</a><p class="foot-muted">Réseaux sociaux : liens officiels non renseignés.</p><div class="legal-links"><a href="#conditions">Conditions d’utilisation</a><a href="#confidentialite">Confidentialité</a></div></div></div><div class="legal"><div class="wrap"><p>© ${new Date().getFullYear()} Monpsy Africa · Maquette de démonstration · Aucun service médical ni paiement réel.</p></div></div>`;
  }

  function renderMain(route) {
    chooserMode = !!route.chooser;
    const page = route.chooser ? 'psychologues' : route.page;
    let html = '';
    if (page === 'accueil') html = homeHTML();
    else if (page === 'psychologues') html = directoryHTML();
    else if (page === 'profil') {
      const person = entry(people, route.id);
      html = person ? profileHTML(person, Number(route.id), route.query === 'rdv=1') : notFoundHTML();
    } else if (page === 'groupes') html = groupsHTML();
    else if (page === 'formations') html = coursesHTML();
    else if (page === 'articles') html = articlesHTML();
    else if (page === 'article') {
      const item = entry(articles, route.id);
      html = item ? articleHTML(item) : notFoundHTML();
    } else if (page === 'apropos') html = aboutHTML();
    else if (page === 'conditions') html = intro('Informations légales', 'Conditions d’utilisation', 'Ce prototype permet de découvrir des parcours fictifs. Il ne fournit ni consultation de santé, ni réservation, ni transaction réelle.', true);
    else if (page === 'confidentialite') html = intro('Informations légales', 'Confidentialité', 'Le prototype n’envoie pas les valeurs saisies et ne les conserve pas après fermeture du formulaire. Les places simulées restent en mémoire jusqu’au rechargement. N’utilisez pas de données personnelles réelles.', true);
    else html = notFoundHTML();
    main.innerHTML = html;
  }

  function paintTopics() {
    document.querySelectorAll('[data-topic]').forEach((button) => {
      const on = selected.includes(button.dataset.topic);
      button.classList.toggle('is-on', on);
      button.setAttribute('aria-pressed', String(on));
    });
    const count = document.getElementById('feel-n');
    if (count) count.textContent = selected.length ? ` (${selected.length})` : '';
  }

  function paintPeople() {
    const box = document.getElementById('dir-results');
    if (!box) return;
    const list = filteredPeople();
    document.getElementById('dir-count').textContent = `${list.length} profil${list.length === 1 ? '' : 's'}`;
    box.innerHTML = peopleResults();
    const picks = document.getElementById('picks');
    if (picks) picks.innerHTML = picksHTML();
    const clear = document.getElementById('dir-clear');
    if (clear) clear.hidden = !dirtyFilters();
  }

  function syncChips(group, value) {
    document.querySelectorAll(`[data-chip-group="${group}"]`).forEach((button) => {
      const on = button.dataset.value === value;
      button.classList.toggle('is-on', on);
      button.setAttribute('aria-pressed', String(on));
    });
  }

  function paintGroups() {
    const box = document.getElementById('group-results');
    if (!box) return;
    const list = visibleGroups();
    document.getElementById('group-count').textContent = `${list.length} groupe${list.length === 1 ? '' : 's'} · démonstration`;
    box.innerHTML = `<div class="cols three">${list.map(({ group, index }) => groupCard(group, index)).join('')}</div>`;
    syncChips('group', grpCat);
  }

  function paintCourses() {
    const box = document.getElementById('course-results');
    if (!box) return;
    const list = visibleCourses();
    document.getElementById('course-count').textContent = `${list.length} formation${list.length === 1 ? '' : 's'} · démonstration`;
    box.innerHTML = `<div class="cols three">${list.map(({ course, index }) => courseCard(course, index)).join('')}</div>`;
    syncChips('course', courseCat);
  }

  function paintArticles() {
    const box = document.getElementById('art-results');
    if (!box) return;
    const list = visibleArticles();
    const featured = document.getElementById('featured');
    if (featured) featured.hidden = Boolean(art.cat || art.q.trim());
    document.getElementById('art-count').textContent = `${list.length} article${list.length === 1 ? '' : 's'}`;
    box.innerHTML = list.length ? `<div class="cols three">${list.map(({ item, index }) => articleCard(item, index)).join('')}</div>` : emptyBlock('reset-art');
    syncChips('art', art.cat);
  }

  function amountLabel(value) {
    const base = value.amount === undefined ? 'Demande d’information' : value.amount === 0 ? 'Offert' : price(value.amount);
    return base + (value.suffix ? ` · ${value.suffix}` : '');
  }

  function modalHTML() {
    if (booking.done) {
      return `<div class="overlay" id="overlay"><div class="sheet" role="dialog" aria-modal="true" aria-labelledby="booking-title"><div class="sheet-head"><div><p class="eyebrow"><i></i>Simulation terminée</p><h2 id="booking-title" tabindex="-1">Merci, ${esc(booking.who)} !</h2></div><button type="button" class="icon-btn" aria-label="Fermer" data-action="close-modal">${icon('close')}</button></div><div class="form"><p class="callout" role="status">Le parcours de démonstration est terminé. Rien n’a été envoyé, aucun rendez-vous réel n’a été pris et aucun paiement n’a été effectué.</p><button type="button" class="btn btn-dark" data-action="close-modal">Terminer</button></div></div></div>`;
    }
    const fields = [
      ['name', 'Prénom', 'text', 'Ex. Alex'],
      ['phone', 'Numéro WhatsApp', 'tel', 'Ex. +225 01 23 45 67 89'],
      ['city', 'Ville', 'text', 'Ex. Abidjan'],
      ['country', 'Pays', 'text', 'Ex. Côte d’Ivoire'],
    ];
    const paymentsBlock = booking.amount !== undefined && booking.amount > 0 ? `<fieldset><legend>Moyens de paiement envisagés</legend>${paymentList()}</fieldset>` : '';
    const slotBlock = booking.slot ? `<label class="lbl">Créneau souhaité<select class="input" name="slot" required><option value="">Sélectionner une disponibilité</option>${slots.map((slot) => `<option${slot === booking.defaultSlot ? ' selected' : ''}>${esc(slot)}</option>`).join('')}</select></label>` : '';
    return `<div class="overlay" id="overlay"><div class="sheet" role="dialog" aria-modal="true" aria-labelledby="booking-title"><div class="sheet-head"><div><p class="eyebrow"><i></i>${esc(booking.kind)}</p><h2 id="booking-title" tabindex="-1">${esc(booking.title)}</h2></div><button type="button" class="icon-btn" aria-label="Fermer" data-action="close-modal">${icon('close')}</button></div><form id="book-form" class="form" novalidate autocomplete="off"><div class="note"><strong>${amountLabel(booking)}</strong>${booking.note ? `<p class="small muted">${esc(booking.note)}</p>` : ''}<p class="small muted">Démonstration uniquement. Utilisez des informations fictives.</p></div><div class="form-grid">${fields.map(([id, label, type, hint]) => `<label class="lbl">${label}<input class="input" name="${id}" type="${type}" placeholder="${hint}" maxlength="75" required></label>`).join('')}</div>${slotBlock}${paymentsBlock}<p id="book-error" class="form-error" role="alert" hidden></p><button type="submit" class="btn btn-gold">Confirmer la simulation ${icon('arrow', 17)}</button></form></div></div>`;
  }

  function renderModal() {
    if (!booking) {
      modalRoot.innerHTML = '';
      document.body.classList.remove('modal-open');
      return;
    }
    document.body.classList.add('modal-open');
    modalRoot.innerHTML = modalHTML();
    const target = booking.done ? document.getElementById('booking-title') : modalRoot.querySelector('input, select, button');
    target?.focus();
  }

  function openBooking(value) {
    lastFocus = document.activeElement;
    booking = { ...value, done: false };
    renderModal();
  }

  function closeModal() {
    booking = null;
    renderModal();
    if (lastFocus && typeof lastFocus.focus === 'function') lastFocus.focus();
  }

  function validPhone(phone) {
    const digits = phone.replace(/\D/g, '').length;
    return /^\+?[\d .()\-]+$/.test(phone) && digits >= 8 && digits <= 15;
  }

  function onBookSubmit(event) {
    event.preventDefault();
    const form = event.target;
    const formData = new FormData(form);
    const phone = String(formData.get('phone') || '').trim();
    const name = String(formData.get('name') || '').trim();
    const city = String(formData.get('city') || '').trim();
    const country = String(formData.get('country') || '').trim();
    let invalid = null;
    if (!name) invalid = ['name', 'Indiquez un prénom.'];
    else if (!validPhone(phone)) invalid = ['phone', 'Saisissez un numéro WhatsApp valide, avec l’indicatif du pays.'];
    else if (!city) invalid = ['city', 'Indiquez une ville.'];
    else if (!country) invalid = ['country', 'Indiquez un pays.'];
    else if (booking.slot && !formData.get('slot')) invalid = ['slot', 'Choisissez un créneau.'];
    const error = document.getElementById('book-error');
    if (invalid) {
      error.hidden = false;
      error.textContent = invalid[1];
      form.elements[invalid[0]]?.focus();
      return;
    }
    if (booking.kind === 'Groupe de parole') joins[booking.title] = (joins[booking.title] || 0) + 1;
    booking.done = true;
    booking.who = name;
    renderModal();
    const route = currentRoute();
    if (booking.kind === 'Groupe de parole' && (route.page === 'accueil' || route.page === 'groupes')) renderMain(route);
    document.getElementById('booking-title')?.focus();
  }

  function resetDirectory() {
    dir = { q: '', filters: {} };
    selected = [];
    const query = document.getElementById('dir-q');
    if (query) query.value = '';
    document.querySelectorAll('[data-filter]').forEach((select) => { select.value = ''; });
    paintPeople();
    paintTopics();
  }

  function onClick(event) {
    if (event.target.id === 'overlay') {
      closeModal();
      return;
    }
    const el = event.target.closest('[data-action]');
    if (!el) return;
    const action = el.dataset.action;
    if (action === 'menu') {
      menuOpen = !menuOpen;
      header.innerHTML = headerHTML(currentRoute());
      return;
    }
    if (action === 'close-modal') {
      closeModal();
      return;
    }
    if (action === 'topic') {
      const id = el.dataset.id;
      selected = selected.includes(id) ? selected.filter((item) => item !== id) : [...selected, id];
      paintTopics();
      paintPeople();
      return;
    }
    if (action === 'go-psy') {
      location.hash = 'psychologues';
      return;
    }
    if (action === 'reset-dir') {
      resetDirectory();
      return;
    }
    if (action === 'reset-art') {
      art = { q: '', cat: '' };
      const query = document.getElementById('art-q');
      if (query) query.value = '';
      paintArticles();
      return;
    }
    if (action === 'chip') {
      const group = el.dataset.chipGroup;
      const value = el.dataset.value;
      if (group === 'group') { grpCat = value; paintGroups(); }
      if (group === 'course') { courseCat = value; paintCourses(); }
      if (group === 'art') { art.cat = value; paintArticles(); }
      return;
    }
    if (action === 'book-group') {
      const group = groups[Number(el.dataset.index)];
      if (!group || spots(group) <= 0) return;
      openBooking({ kind: 'Groupe de parole', title: group.title, amount: group.price, suffix: 'par séance', note: groupDate(group) });
      return;
    }
    if (action === 'book-course') {
      const course = courses[Number(el.dataset.index)];
      if (!course) return;
      openBooking({ kind: 'Formation', title: course.title, amount: course.price, note: course.date });
      return;
    }
    if (action === 'book-person') {
      const person = people[Number(el.dataset.index)];
      if (!person) return;
      const free = el.dataset.free === '1';
      const slot = document.getElementById('slot-select')?.value || '';
      openBooking({
        kind: free ? 'Premier échange · 15 min' : 'Consultation individuelle · 45 min',
        title: person.n,
        amount: free ? 0 : person.price,
        slot: true,
        defaultSlot: slot,
      });
      return;
    }
    if (action === 'book-info') {
      openBooking({ kind: el.dataset.kind, title: el.dataset.title });
    }
  }

  function trapFocus(event) {
    if (event.key !== 'Tab' || !booking) return;
    const items = [...modalRoot.querySelectorAll('a, button, input, select, textarea')].filter((el) => !el.disabled);
    if (!items.length) return;
    const first = items[0];
    const last = items[items.length - 1];
    if (event.shiftKey && document.activeElement === first) {
      event.preventDefault();
      last.focus();
    } else if (!event.shiftKey && document.activeElement === last) {
      event.preventDefault();
      first.focus();
    }
  }

  function navigate() {
    active = location.hash.slice(1) || 'accueil';
    menuOpen = false;
    booking = null;
    renderModal();
    dir = { q: '', filters: {} };
    grpCat = '';
    courseCat = '';
    art = { q: '', cat: '' };
    const route = currentRoute();
    document.title = titleFor(route);
    header.innerHTML = headerHTML(route);
    renderMain(route);
    window.scrollTo(0, 0);
    main.focus({ preventScroll: true });
  }

  document.addEventListener('click', onClick);
  document.addEventListener('submit', (event) => {
    if (event.target.id === 'book-form') onBookSubmit(event);
  });
  document.addEventListener('input', (event) => {
    if (event.target.id === 'dir-q') {
      dir.q = event.target.value;
      paintPeople();
    }
    if (event.target.id === 'art-q') {
      art.q = event.target.value;
      paintArticles();
    }
  });
  document.addEventListener('change', (event) => {
    const select = event.target.closest('[data-filter]');
    if (!select) return;
    dir.filters[select.dataset.filter] = select.value;
    paintPeople();
  });
  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape') {
      if (booking) {
        event.preventDefault();
        closeModal();
      } else if (menuOpen) {
        menuOpen = false;
        header.innerHTML = headerHTML(currentRoute());
      }
      return;
    }
    trapFocus(event);
  });
  document.addEventListener('error', (event) => {
    const img = event.target;
    if (!(img instanceof HTMLImageElement)) return;
    const placeholder = document.createElement('div');
    placeholder.className = `ph ${img.className}`;
    if (img.alt) {
      placeholder.setAttribute('role', 'img');
      placeholder.setAttribute('aria-label', img.alt);
    }
    if (img.dataset.initials) placeholder.textContent = img.dataset.initials;
    else placeholder.innerHTML = icon('leaf', 42);
    img.replaceWith(placeholder);
  }, true);
  window.addEventListener('scroll', () => {
    document.body.classList.toggle('is-scrolled', window.scrollY > 8);
  }, { passive: true });
  window.addEventListener('hashchange', () => {
    if (location.hash === '#main') {
      history.replaceState(null, '', `#${active || 'accueil'}`);
      main.focus();
      return;
    }
    navigate();
  });

  // Smooth scrolling for anchor links
  document.addEventListener('click', (event) => {
    const link = event.target.closest('a[href^="#"]');
    if (link && link.getAttribute('href') !== '#') {
      const targetId = link.getAttribute('href').slice(1);
      const target = document.getElementById(targetId);
      if (target) {
        event.preventDefault();
        target.scrollIntoView({ behavior: 'smooth', block: 'start' });
        history.pushState(null, '', `#${targetId}`);
      }
    }
  });

  // Add loading state to buttons
  document.addEventListener('click', (event) => {
    const btn = event.target.closest('.btn');
    if (btn && btn.dataset.action && ['book-person', 'book-group', 'book-course'].includes(btn.dataset.action)) {
      btn.style.opacity = '0.7';
      btn.style.pointerEvents = 'none';
      setTimeout(() => {
        btn.style.opacity = '';
        btn.style.pointerEvents = '';
      }, 500);
    }
  });

  footer.innerHTML = footerHTML();
  navigate();
})();
