<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Whisper Wall — Share Anonymously</title>
  <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,400;0,700;1,400&family=Lora:ital,wght@0,400;0,500;1,400&display=swap" rel="stylesheet"/>
  <style>
    *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

    :root {
      --bg: #0d0d0f;
      --card-bg: #1a1a24;
      --border: rgba(255,255,255,0.07);
      --glow: #c8a96e;
      --glow-soft: rgba(200, 169, 110, 0.12);
      --text: #e8e0d0;
      --muted: #6b6570;
      --accent: #c8a96e;
      --danger: #c06060;
    }

    html, body { min-height: 100%; background: var(--bg); color: var(--text); font-family: 'Lora', Georgia, serif; }

    body::before {
      content: ''; position: fixed; inset: 0;
      background-image:
        radial-gradient(1px 1px at 10% 20%, rgba(255,255,255,0.15) 0%, transparent 100%),
        radial-gradient(1px 1px at 30% 80%, rgba(255,255,255,0.10) 0%, transparent 100%),
        radial-gradient(1px 1px at 60% 35%, rgba(255,255,255,0.12) 0%, transparent 100%),
        radial-gradient(1px 1px at 80% 70%, rgba(255,255,255,0.08) 0%, transparent 100%),
        radial-gradient(1.5px 1.5px at 90% 10%, rgba(200,169,110,0.2) 0%, transparent 100%),
        radial-gradient(1.5px 1.5px at 5%  90%, rgba(200,169,110,0.15) 0%, transparent 100%);
      pointer-events: none; z-index: 0;
    }

    .page { position: relative; z-index: 1; max-width: 780px; margin: 0 auto; padding: 60px 24px 80px; }

    /* Header */
    header { text-align: center; margin-bottom: 56px; }
    .logo-icon {
      display: inline-flex; align-items: center; justify-content: center;
      width: 52px; height: 52px; border-radius: 50%;
      background: var(--glow-soft); border: 1px solid rgba(200,169,110,0.25);
      margin-bottom: 20px; box-shadow: 0 0 24px rgba(200,169,110,0.15);
    }
    .logo-icon svg { width: 24px; height: 24px; stroke: var(--glow); }
    h1 { font-family: 'Playfair Display', serif; font-size: clamp(2rem, 5vw, 3rem); font-weight: 700; letter-spacing: -0.01em; color: var(--text); line-height: 1.1; }
    h1 em { font-style: italic; color: var(--accent); }
    .subtitle { margin-top: 12px; font-size: 0.95rem; color: var(--muted); letter-spacing: 0.02em; }

    /* Divider */
    .divider { display: flex; align-items: center; gap: 16px; margin-bottom: 28px; color: var(--muted); font-size: 0.75rem; letter-spacing: 0.1em; text-transform: uppercase; }
    .divider::before, .divider::after { content: ''; flex: 1; height: 1px; background: var(--border); }

    /* Compose */
    .compose {
      background: var(--card-bg); border: 1px solid var(--border); border-radius: 16px;
      padding: 28px; margin-bottom: 44px;
      box-shadow: 0 4px 40px rgba(0,0,0,0.4), 0 0 0 1px rgba(200,169,110,0.04);
      transition: box-shadow 0.3s;
    }
    .compose:focus-within { box-shadow: 0 4px 40px rgba(0,0,0,0.5), 0 0 0 1px rgba(200,169,110,0.15), 0 0 32px rgba(200,169,110,0.06); }
    .compose-label { display: block; font-size: 0.78rem; letter-spacing: 0.12em; text-transform: uppercase; color: var(--muted); margin-bottom: 16px; }

    /* To: row */
    .to-row {
      display: flex; align-items: center; gap: 10px;
      padding-bottom: 16px; margin-bottom: 16px;
      border-bottom: 1px solid var(--border);
    }
    .to-tag {
      font-family: 'Playfair Display', serif; font-style: italic;
      font-size: 1rem; color: var(--accent); white-space: nowrap;
    }
    .to-row input {
      flex: 1; background: transparent; border: none; outline: none;
      color: var(--text); font-family: 'Lora', serif; font-size: 0.95rem;
    }
    .to-row input::placeholder { color: var(--muted); }

    textarea {
      width: 100%; background: transparent; border: none; outline: none; resize: none;
      color: var(--text); font-family: 'Lora', Georgia, serif; font-size: 1rem;
      line-height: 1.75; min-height: 110px;
    }
    textarea::placeholder { color: var(--muted); }

    .compose-footer { display: flex; align-items: center; justify-content: space-between; margin-top: 18px; padding-top: 18px; border-top: 1px solid var(--border); gap: 12px; flex-wrap: wrap; }
    .char-count { font-size: 0.78rem; color: var(--muted); }
    .char-count.warn { color: var(--danger); }

    .btn-submit {
      display: inline-flex; align-items: center; gap: 8px; padding: 10px 24px;
      background: var(--accent); color: #0d0d0f; border: none; border-radius: 8px;
      font-family: 'Lora', serif; font-size: 0.88rem; font-weight: 500; letter-spacing: 0.04em;
      cursor: pointer; transition: opacity 0.2s, transform 0.15s;
    }
    .btn-submit:hover { opacity: 0.88; transform: translateY(-1px); }
    .btn-submit:active { transform: translateY(0); }
    .btn-submit:disabled { opacity: 0.4; cursor: not-allowed; transform: none; }
    .btn-submit svg { width: 14px; height: 14px; }

    /* Search */
    .search-wrap { position: relative; margin-bottom: 20px; }
    .search-icon { position: absolute; left: 16px; top: 50%; transform: translateY(-50%); width: 16px; height: 16px; stroke: var(--muted); pointer-events: none; }
    .search-input {
      width: 100%; background: var(--card-bg); border: 1px solid var(--border); border-radius: 40px;
      padding: 13px 44px; color: var(--text); font-family: 'Lora', serif; font-size: 0.93rem;
      outline: none; transition: border-color 0.2s, box-shadow 0.2s;
    }
    .search-input::placeholder { color: var(--muted); }
    .search-input:focus { border-color: rgba(200,169,110,0.35); box-shadow: 0 0 0 3px rgba(200,169,110,0.07); }
    .search-clear { position: absolute; right: 14px; top: 50%; transform: translateY(-50%); background: none; border: none; cursor: pointer; color: var(--muted); font-size: 1.1rem; line-height: 1; padding: 4px; display: none; transition: color 0.2s; }
    .search-clear:hover { color: var(--text); }

    /* Result banner */
    .result-banner {
      display: none; align-items: center; justify-content: space-between;
      background: var(--glow-soft); border: 1px solid rgba(200,169,110,0.2);
      border-radius: 10px; padding: 11px 18px; margin-bottom: 28px;
      font-size: 0.85rem; color: var(--accent); gap: 10px;
    }
    .result-banner.on { display: flex; }
    .result-banner strong { font-weight: 600; }
    .btn-show-all { background: none; border: none; cursor: pointer; font-size: 0.75rem; color: var(--muted); letter-spacing: 0.06em; text-transform: uppercase; transition: color 0.2s; white-space: nowrap; }
    .btn-show-all:hover { color: var(--text); }

    /* Feed */
    .feed-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
    .feed-title { font-family: 'Playfair Display', serif; font-size: 1.1rem; font-style: italic; color: var(--muted); }
    .count-badge { background: var(--glow-soft); border: 1px solid rgba(200,169,110,0.2); color: var(--accent); padding: 3px 10px; border-radius: 20px; font-size: 0.75rem; letter-spacing: 0.06em; }

    #messages-list { display: flex; flex-direction: column; gap: 16px; }

    /* Card */
    .msg-card {
      background: var(--card-bg); border: 1px solid var(--border); border-radius: 14px;
      padding: 22px 26px; position: relative; overflow: hidden;
      animation: slideIn 0.4s cubic-bezier(0.22, 1, 0.36, 1) both;
    }
    .msg-card.match { border-color: rgba(200,169,110,0.28); background: linear-gradient(135deg, #1a1a24, #1e1c2a); }
    .msg-card::before {
      content: '"'; position: absolute; top: 8px; left: 18px;
      font-family: 'Playfair Display', serif; font-size: 5rem; line-height: 1;
      color: rgba(200,169,110,0.06); pointer-events: none; user-select: none;
    }
    @keyframes slideIn { from { opacity: 0; transform: translateY(14px); } to { opacity: 1; transform: translateY(0); } }

    .card-to { display: flex; align-items: center; gap: 7px; margin-bottom: 11px; }
    .card-to-lbl { font-size: 0.78rem; letter-spacing: 0.08em; text-transform: uppercase; color: var(--muted); }
    .card-to-name { font-family: 'Playfair Display', serif; font-size: 1rem; font-style: italic; color: var(--accent); }

    .msg-text { font-size: 0.975rem; line-height: 1.8; color: var(--text); white-space: pre-wrap; word-break: break-word; padding-left: 8px; }
    .msg-meta { display: flex; align-items: center; justify-content: space-between; margin-top: 14px; font-size: 0.72rem; color: var(--muted); letter-spacing: 0.06em; }
    .msg-anon { display: flex; align-items: center; gap: 6px; }
    .anon-dot { width: 6px; height: 6px; border-radius: 50%; background: var(--glow); opacity: 0.5; }

    /* Empty */
    .empty-state { text-align: center; padding: 52px 0; color: var(--muted); }
    .empty-state svg { width: 40px; height: 40px; stroke: var(--muted); margin-bottom: 16px; opacity: 0.5; }
    .empty-state p { font-style: italic; font-size: 0.92rem; line-height: 1.7; }

    /* Toast */
    .toast { position: fixed; bottom: 28px; left: 50%; transform: translateX(-50%) translateY(20px); background: var(--card-bg); border: 1px solid rgba(200,169,110,0.3); color: var(--text); padding: 12px 24px; border-radius: 30px; font-size: 0.85rem; box-shadow: 0 8px 32px rgba(0,0,0,0.5); opacity: 0; transition: opacity 0.3s, transform 0.3s; pointer-events: none; z-index: 999; white-space: nowrap; }
    .toast.show { opacity: 1; transform: translateX(-50%) translateY(0); }

    ::-webkit-scrollbar { width: 6px; }
    ::-webkit-scrollbar-track { background: var(--bg); }
    ::-webkit-scrollbar-thumb { background: #2a2a35; border-radius: 3px; }
  </style>
</head>
<body>
<div class="page">

  <header>
    <div class="logo-icon">
      <svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
        <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
      </svg>
    </div>
    <h1>The <em>Whisper</em> Wall</h1>
    <p class="subtitle">Leave your thoughts. No name. No judgment. Just words.</p>
  </header>

  <!-- Compose -->
  <section class="compose">
    <label class="compose-label">Write a message</label>

    <div class="to-row">
      <span class="to-tag">To:</span>
      <input id="to-input" type="text" maxlength="60" placeholder="Who is this for? (name, nickname, 'the one who knows'…)" autocomplete="off"/>
    </div>

    <textarea id="msg-input" maxlength="500" placeholder="What's on your mind? Say anything…" rows="4"></textarea>

    <div class="compose-footer">
      <span class="char-count" id="char-count">0 / 500</span>
      <button class="btn-submit" id="submit-btn" disabled>
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/>
        </svg>
        Send Anonymously
      </button>
    </div>
  </section>

  <!-- Search -->
  <div class="divider">Find your messages</div>
  <div class="search-wrap">
    <svg class="search-icon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
      <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
    </svg>
    <input type="text" class="search-input" id="search-input" placeholder="Type your name to see if someone left you a message…" autocomplete="off"/>
    <button class="search-clear" id="search-clear">✕</button>
  </div>

  <div class="result-banner" id="result-banner">
    <span id="banner-text"></span>
    <button class="btn-show-all" id="btn-show-all">Show all</button>
  </div>

  <!-- Feed -->
  <div class="feed-header">
    <span class="feed-title" id="feed-title">Voices from the wall</span>
    <span class="count-badge" id="msg-count">0 whispers</span>
  </div>

  <div id="messages-list"></div>
</div>

<div class="toast" id="toast">✦ Your message has been shared</div>

<script>
  const textarea      = document.getElementById('msg-input');
  const toInput       = document.getElementById('to-input');
  const submitBtn     = document.getElementById('submit-btn');
  const charCount     = document.getElementById('char-count');
  const msgList       = document.getElementById('messages-list');
  const msgCountEl    = document.getElementById('msg-count');
  const feedTitleEl   = document.getElementById('feed-title');
  const toast         = document.getElementById('toast');
  const searchInput   = document.getElementById('search-input');
  const searchClear   = document.getElementById('search-clear');
  const resultBanner  = document.getElementById('result-banner');
  const bannerText    = document.getElementById('banner-text');
  const btnShowAll    = document.getElementById('btn-show-all');

  let messages     = JSON.parse(localStorage.getItem('whisper_msgs') || '[]');
  let activeSearch = '';

  /* ── char counter ── */
  textarea.addEventListener('input', () => {
    const len = textarea.value.length;
    charCount.textContent = `${len} / 500`;
    charCount.classList.toggle('warn', len > 450);
    submitBtn.disabled = len === 0 || len > 500;
  });

  /* ── submit ── */
  submitBtn.addEventListener('click', () => {
    const text = textarea.value.trim();
    if (!text) return;
    const to = toInput.value.trim();
    const msg = { text, to, time: Date.now() };
    messages.unshift(msg);
    localStorage.setItem('whisper_msgs', JSON.stringify(messages));

    textarea.value = '';
    toInput.value  = '';
    charCount.textContent = '0 / 500';
    charCount.classList.remove('warn');
    submitBtn.disabled = true;
    renderAll(activeSearch);
    showToast();
  });

  /* ── search ── */
  let debounce;
  searchInput.addEventListener('input', () => {
    clearTimeout(debounce);
    debounce = setTimeout(() => {
      activeSearch = searchInput.value.trim();
      searchClear.style.display = activeSearch ? 'block' : 'none';
      renderAll(activeSearch);
    }, 180);
  });

  searchClear.addEventListener('click', resetSearch);
  btnShowAll.addEventListener('click', resetSearch);

  function resetSearch() {
    searchInput.value = '';
    searchClear.style.display = 'none';
    activeSearch = '';
    renderAll('');
  }

  /* ── filter ── */
  function filter(q) {
    if (!q) return messages;
    const lc = q.toLowerCase();
    return messages.filter(m => m.to && m.to.toLowerCase().includes(lc));
  }

  /* ── render all ── */
  function renderAll(q) {
    const list = filter(q);
    msgList.innerHTML = '';

    if (list.length === 0) {
      msgList.appendChild(makeEmpty(q));
    } else {
      list.forEach(m => msgList.appendChild(makeCard(m, !!q)));
    }

    /* count badge */
    const n = list.length;
    msgCountEl.textContent = n === 1 ? '1 whisper' : `${n} whispers`;

    /* feed title */
    feedTitleEl.textContent = q ? `Messages for "${q}"` : 'Voices from the wall';

    /* banner */
    if (q) {
      resultBanner.classList.add('on');
      if (n === 0) {
        bannerText.innerHTML = `No messages found for <strong>"${esc(q)}"</strong> yet`;
      } else {
        bannerText.innerHTML = `<strong>${n}</strong> message${n !== 1 ? 's' : ''} for <strong>"${esc(q)}"</strong>`;
      }
    } else {
      resultBanner.classList.remove('on');
    }
  }

  /* ── card factory ── */
  function makeCard(msg, isMatch) {
    const card = document.createElement('div');
    card.className = 'msg-card' + (isMatch ? ' match' : '');

    const toHtml = msg.to
      ? `<div class="card-to">
           <span class="card-to-lbl">To</span>
           <span class="card-to-name">${esc(msg.to)}</span>
         </div>`
      : '';

    card.innerHTML = `
      ${toHtml}
      <p class="msg-text">${esc(msg.text)}</p>
      <div class="msg-meta">
        <span class="msg-anon"><span class="anon-dot"></span>Anonymous</span>
        <span>${fmt(msg.time)}</span>
      </div>`;
    return card;
  }

  /* ── empty state ── */
  function makeEmpty(q) {
    const div = document.createElement('div');
    div.className = 'empty-state';
    if (q) {
      div.innerHTML = `
        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
          <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
        </svg>
        <p>No messages for <em>"${esc(q)}"</em> yet…<br>maybe someone's still writing one ✨</p>`;
    } else {
      div.innerHTML = `
        <svg viewBox="0 0 24 24" fill="none" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
          <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
        </svg>
        <p>No whispers yet. Be the first to speak.</p>`;
    }
    return div;
  }

  /* ── helpers ── */
  function fmt(ts) {
    const d = new Date(ts);
    return d.toLocaleDateString(undefined, { month: 'short', day: 'numeric' })
      + ' · ' + d.toLocaleTimeString(undefined, { hour: '2-digit', minute: '2-digit' });
  }
  function esc(s) {
    return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
  }
  function showToast() {
    toast.classList.add('show');
    setTimeout(() => toast.classList.remove('show'), 2800);
  }

  renderAll('');
</script>
</body>
</html>
