const hud = document.getElementById('hud');
const el = {
  clock: document.getElementById('clock'),
  job: document.getElementById('job'),
  voice: document.getElementById('voice-mode'),
  ping: document.getElementById('ping'),
  player: document.getElementById('player'),
  cash: document.getElementById('cash'),
  bank: document.getElementById('bank'),
  pingWrap: document.getElementById('ping-wrap'),
  cashWrap: document.getElementById('cash-wrap'),
  bankWrap: document.getElementById('bank-wrap'),
  logo: document.getElementById('logo'),
  brandWrap: document.getElementById('brand-wrap'),
  brand: document.getElementById('brand'),
};

let cfg = {
  currency: "€",
  showCash: true,
  showBank: true,
  showPing: true,
  showPlayers: true,
  showLogo: true,
  showBrand: true,
  brandText: 'OFFMETA',
  brandRGB: true,
  brandSpeed: 12
};

function setCSSVar(name, val) {
  document.documentElement.style.setProperty(name, val);
}

function voiceModeLabel(mode){
  // pma-voice: 1 whisper, 2 normal, 3 shout
  if (mode === 1) return "1";
  if (mode === 2) return "2";
  if (mode === 3) return "3";
  return String(mode || 2);
}

function moneyFmt(n){
  try{
    return n.toLocaleString('en-US');
  }catch(e){
    return String(n);
  }
}

window.addEventListener('message', (e) => {
  const msg = e.data || {};
  switch(msg.action){
    case 'visibility':
      hud.classList.toggle('hidden', !msg.show);
      break;
    case 'safezone':
      // Right/Top offsets influenced by safezone: we nudge inward when players increase safezone
      const sz = msg.safezone || 1.0;
      const pad = (1.0 - sz) * 100; // px-ish feel
      setCSSVar('--offRight', `${(msg.offRight||24) + pad}px`);
      setCSSVar('--offTop', `${(msg.offTop||24) + pad}px`);
      break;
    case 'setAll':
      cfg = {...cfg, ...(msg.config||{})};
      if(cfg.brandText) el.brand.textContent = cfg.brandText;
      if(!cfg.showBrand) el.brandWrap.style.display='none';
      if(!cfg.showLogo) el.logo.style.display='none';
      const speed = Number(cfg.brandSpeed)||12; document.documentElement.style.setProperty('--rgbSpeed', speed + 's');
      if(!cfg.brandRGB) el.brand.classList.remove('rgb'); else el.brand.classList.add('rgb');
      if(!cfg.showPing) el.pingWrap.style.display='none';
      if(!cfg.showCash) el.cashWrap.style.display='none';
      if(!cfg.showBank) el.bankWrap.style.display='none';
      if(!cfg.showLogo) el.logo.style.display='none';
      // fallthrough to update fields
    case 'tick':
      if(msg.data){
        if (typeof msg.data.time !== 'undefined') el.clock.textContent = msg.data.time;
        if (typeof msg.data.players !== 'undefined') {
          // Not shown, but reserved if we want to display it later
        }
      }
      break;
    case 'player':
      if (msg.data){
        const id = msg.data.id ?? 0;
        el.player.textContent = `${msg.data.name || 'Player'} (${id})`;
      }
      break;
    case 'job':
      if (msg.data){
        const grade = msg.data.grade ? ` - ${msg.data.grade}` : '';
        el.job.textContent = `${msg.data.label || 'Unemployed'}${grade}`;
      }
      break;
    case 'money':
      if (msg.data){
        if (typeof msg.data.cash !== 'undefined') el.cash.textContent = `${cfg.currency}${moneyFmt(msg.data.cash)}`;
        if (typeof msg.data.bank !== 'undefined') el.bank.textContent = `${cfg.currency}${moneyFmt(msg.data.bank)}`;
      }
      break;
    case 'ping':
      el.ping.textContent = `${msg.ping ?? 0}ms`;
      break;
    case 'voiceMode':
      el.voice.textContent = voiceModeLabel(msg.mode);
      break;
    case 'radio':
      // reserved if you want to show radio channel next to wifi icon
      break;
    default:
      break;
  }
});

// Show immediately (resource start)
hud.classList.remove('hidden');
