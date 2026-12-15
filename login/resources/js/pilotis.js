/*
 * Pilotis — comportements du parcours d'authentification (thème Keycloak "login").
 *
 * Reproduit les interactions de la maquette `pilotis-authentification.html`
 * sans framework : bascule de visibilité des mots de passe, saisie du code à
 * 6 chiffres (façon input-otp), validation des formulaires, prévention des
 * doubles soumissions, carrousel de la colonne de marque, toasts (façon sonner),
 * copie de la clé TOTP, cérémonie WebAuthn et choix de la variante d'écran
 * pour les liens d'action (invitation / réinitialisation).
 *
 * Toute la logique d'authentification reste côté Keycloak : ce script ne fait
 * que soumettre les formulaires natifs de Keycloak.
 */
(function () {
  'use strict';

  var P = (window.Pilotis = window.Pilotis || {});

  /* ── Icônes lucide utilisées dynamiquement ───────────────────────────── */
  var ICONS = {
    eye: '<path d="M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0"/><circle cx="12" cy="12" r="3"/>',
    eyeOff: '<path d="M10.733 5.076a10.744 10.744 0 0 1 11.205 6.575 1 1 0 0 1 0 .696 10.747 10.747 0 0 1-1.444 2.49"/><path d="M14.084 14.158a3 3 0 0 1-4.242-4.242"/><path d="M17.479 17.499a10.75 10.75 0 0 1-15.417-5.151 1 1 0 0 1 0-.696 10.75 10.75 0 0 1 4.446-5.143"/><path d="m2 2 20 20"/>',
    success: '<circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/>',
    error: '<path d="m15 9-6 6"/><path d="M2.586 16.726A2 2 0 0 1 2 15.312V8.688a2 2 0 0 1 .586-1.414l4.688-4.688A2 2 0 0 1 8.688 2h6.624a2 2 0 0 1 1.414.586l4.688 4.688A2 2 0 0 1 22 8.688v6.624a2 2 0 0 1-.586 1.414l-4.688 4.688a2 2 0 0 1-1.414.586H8.688a2 2 0 0 1-1.414-.586z"/><path d="m9 9 6 6"/>',
    info: '<circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/>',
    alert: '<circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>'
  };
  var APP_NAME = 'Pilotis Asset Management';

  /* ── Textes traduits fournis par la page (#pl-i18n, rendu par template.ftl) ── */
  P.t = function (name, fallback) {
    var box = document.getElementById('pl-i18n');
    var attr = 'data-' + name.replace(/[A-Z]/g, function (c) { return '-' + c.toLowerCase(); });
    var v = box && box.getAttribute(attr);
    return v || fallback;
  };
  function svg(inner, cls) {
    return '<svg class="' + (cls || 'pl-i') + '" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false">' + inner + '</svg>';
  }
  function each(root, sel, fn) { Array.prototype.forEach.call(root.querySelectorAll(sel), fn); }

  /* ── Stockage de session tolérant (navigation privée, stockage bloqué…) ── */
  P.flow = {
    set: function (v) { try { sessionStorage.setItem('pilotis.flow', v); } catch (e) { /* ignoré */ } },
    get: function () { try { return sessionStorage.getItem('pilotis.flow'); } catch (e) { return null; } },
    clear: function () { try { sessionStorage.removeItem('pilotis.flow'); } catch (e) { /* ignoré */ } }
  };

  /* ── Jeton d'action Keycloak présent dans l'URL (/login-actions/action-token?key=…) ──
     Lu uniquement pour choisir le bon écran (invitation ou réinitialisation,
     lien expiré ou déjà utilisé). Aucune décision de sécurité n'en dépend :
     c'est Keycloak qui a déjà validé ou refusé le jeton. */
  P.actionToken = function () {
    try {
      var key = new URLSearchParams(window.location.search).get('key');
      if (!key) return null;
      var part = key.split('.')[1];
      if (!part) return null;
      var json = decodeURIComponent(Array.prototype.map.call(atob(b64urlNormalize(part)), function (c) {
        return '%' + ('00' + c.charCodeAt(0).toString(16)).slice(-2);
      }).join(''));
      var payload = JSON.parse(json);
      return {
        raw: key,
        type: payload.typ || '',
        expired: typeof payload.exp === 'number' ? payload.exp * 1000 < Date.now() : false
      };
    } catch (e) {
      return null;
    }
  };

  /* ── Bascule entre variantes d'un même écran ─────────────────────────── */
  P.showVariant = function (container, name) {
    if (!container) return;
    var found = false;
    each(container, '[data-variant]', function (el) {
      var on = el.getAttribute('data-variant') === name;
      el.hidden = !on;
      if (on) found = true;
    });
    if (!found) return;
    var title = container.querySelector('[data-variant="' + name + '"]').getAttribute('data-title');
    if (title) document.title = title + ' · ' + APP_NAME;
  };

  /* Écran d'erreur : précise la variante quand l'erreur provient d'un lien d'action. */
  P.resolveErrorVariant = function () {
    var box = document.querySelector('[data-pl-error]');
    if (!box) return;
    var kind = box.getAttribute('data-kind');
    var token = P.actionToken();
    if (!token) return; // la variante choisie côté serveur reste affichée
    if (token.type === 'execute-actions') {
      if (kind === 'disabled' || kind === 'invalid-user') P.showVariant(box, 'invitation-revoque');
      else if (token.expired) P.showVariant(box, 'invitation-expire');
      else if (kind === 'expired' || kind === 'invalid') P.showVariant(box, 'invitation-utilise');
    } else if (token.type === 'reset-credentials') {
      if (kind === 'expired' || kind === 'invalid' || token.expired) P.showVariant(box, 'lien-expire');
    }
  };

  /* Écran « nouveau mot de passe » : activation d'invitation ou réinitialisation. */
  P.resolvePasswordVariant = function () {
    var box = document.querySelector('[data-pl-password]');
    if (!box) return;
    var invitation = P.flow.get() === 'invitation';
    P.showVariant(box, invitation ? 'invitation' : 'reinitialisation');
    // Les champs sont partagés : seuls titres, carte d'identité, bouton et note changent.
    each(document, '[data-only]', function (el) {
      el.hidden = el.getAttribute('data-only') !== (invitation ? 'invitation' : 'reinitialisation');
    });
  };

  /* ── Toasts (rendu « sonner ») ───────────────────────────────────────── */
  P.toast = function (type, title, description) {
    var host = document.querySelector('.pl-toaster');
    if (!host) return;
    var el = document.createElement('div');
    el.className = 'pl-toast';
    el.setAttribute('role', type === 'error' ? 'alert' : 'status');
    el.innerHTML = svg(ICONS[type] || ICONS.info, 'pl-i') +
      '<div><div class="pl-toast-title"></div>' + (description ? '<div class="pl-toast-desc"></div>' : '') + '</div>';
    el.querySelector('.pl-toast-title').textContent = title;
    if (description) el.querySelector('.pl-toast-desc').textContent = description;
    host.appendChild(el);
    setTimeout(function () {
      el.setAttribute('data-leaving', '');
      setTimeout(function () { el.remove(); }, 260);
    }, 4000);
  };

  /* ── Copie dans le presse-papiers ────────────────────────────────────── */
  function copyText(text) {
    if (navigator.clipboard && window.isSecureContext) return navigator.clipboard.writeText(text);
    return new Promise(function (resolve, reject) {
      var ta = document.createElement('textarea');
      ta.value = text;
      ta.setAttribute('readonly', '');
      ta.style.position = 'fixed';
      ta.style.opacity = '0';
      document.body.appendChild(ta);
      ta.select();
      var ok = false;
      try { ok = document.execCommand('copy'); } catch (e) { ok = false; }
      ta.remove();
      ok ? resolve() : reject(new Error('copy'));
    });
  }
  function initCopy(root) {
    each(root, '[data-pl-copy]', function (btn) {
      btn.addEventListener('click', function () {
        copyText(btn.getAttribute('data-pl-copy').replace(/\s+/g, '')).then(function () {
          P.toast('success', P.t('keyCopied', 'Clé copiée'));
        }, function () {
          P.toast('error', P.t('copyFailed', 'Copie impossible'), P.t('copyFailedHelp', 'Sélectionnez la clé et copiez-la à la main.'));
        });
      });
    });
  }

  /* ── Visibilité des mots de passe ────────────────────────────────────── */
  function initToggles(root) {
    each(root, '[data-pl-toggle]', function (btn) {
      var input = document.getElementById(btn.getAttribute('data-pl-toggle'));
      if (!input) return;
      btn.addEventListener('click', function () {
        var show = input.type === 'password';
        input.type = show ? 'text' : 'password';
        btn.setAttribute('aria-label', show ? P.t('hidePassword', 'Masquer le mot de passe') : P.t('showPassword', 'Afficher le mot de passe'));
        btn.setAttribute('aria-pressed', show ? 'true' : 'false');
        btn.innerHTML = svg(show ? ICONS.eyeOff : ICONS.eye, 'pl-i');
      });
    });
  }

  /* ── Saisie du code à usage unique (une seule vraie <input>, 6 cases visuelles) ── */
  function initOtp(root) {
    each(root, '[data-pl-otp]', function (wrap) {
      var input = wrap.querySelector('.pl-otp-input');
      var slots = Array.prototype.slice.call(wrap.querySelectorAll('.pl-otp-slot'));
      var len = slots.length;
      if (!input || !len) return;

      function render() {
        var v = input.value;
        var focused = document.activeElement === input;
        var active = Math.min(v.length, len - 1);
        slots.forEach(function (slot, i) {
          slot.textContent = v.charAt(i);
          var isActive = focused && i === active;
          slot.setAttribute('data-active', isActive ? 'true' : 'false');
          if (isActive && !v.charAt(i)) {
            var caret = document.createElement('span');
            caret.className = 'pl-otp-caret';
            slot.appendChild(caret);
          }
        });
      }
      function caretToEnd() {
        var n = input.value.length;
        try { input.setSelectionRange(n, n); } catch (e) { /* type non compatible */ }
      }
      input.addEventListener('input', function () {
        var clean = input.value.replace(/\D/g, '').slice(0, len);
        if (clean !== input.value) input.value = clean;
        caretToEnd();
        render();
      });
      ['focus', 'blur', 'keyup', 'click'].forEach(function (evt) {
        input.addEventListener(evt, function () { if (evt !== 'blur') caretToEnd(); render(); });
      });
      // Ctrl/Cmd+A puis frappe : on repart de zéro plutôt que d'insérer au milieu.
      input.addEventListener('select', caretToEnd);
      render();
    });
  }

  /* ── Validation des formulaires ──────────────────────────────────────── */
  var EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/;
  // Messages par défaut lus à la demande : #pl-i18n est en bas de page, après le chargement de ce script.
  var FALLBACK_MSG = {
    required: 'Ce champ est obligatoire.',
    email: 'Saisissez une adresse e-mail valide.',
    otp: 'Saisissez les {n} chiffres du code.',
    policy: '8 caractères minimum, au moins une majuscule et un chiffre.',
    match: 'Les mots de passe ne correspondent pas.'
  };
  function defaultMsg(k) { return P.t(k, FALLBACK_MSG[k]); }

  function fieldMessage(input) {
    var id = input.getAttribute('aria-describedby');
    return id ? document.getElementById(id) : null;
  }
  function setFieldError(input, text) {
    var msg = fieldMessage(input);
    input.setAttribute('aria-invalid', text ? 'true' : 'false');
    if (!msg) return;
    if (text) {
      // Erreur de champ de la V2 : icône d'alerte + message
      msg.innerHTML = svg(ICONS.alert, 'pl-i-sm') + '<span></span>';
      msg.lastChild.textContent = text;
      msg.className = 'pl-error';
      msg.hidden = false;
    } else {
      var hint = msg.getAttribute('data-hint') || '';
      msg.textContent = hint;
      msg.className = 'pl-hint';
      msg.hidden = !hint;
    }
  }
  function validateField(input) {
    if (input.disabled || input.closest('[hidden]')) return '';
    var rules = (input.getAttribute('data-pl-validate') || '').split(/\s+/);
    var v = input.value;
    var trimmed = v.trim();
    for (var i = 0; i < rules.length; i++) {
      var r = rules[i];
      if (!r) continue;
      var custom = input.getAttribute('data-msg-' + r.split(':')[0]);
      if (r === 'required' && !trimmed) return custom || defaultMsg('required');
      if (r === 'email' && trimmed && !EMAIL_RE.test(trimmed)) return custom || defaultMsg('email');
      if (r === 'otp') {
        var n = parseInt(input.getAttribute('maxlength'), 10) || 6;
        if (!new RegExp('^\\d{' + n + '}$').test(v)) return custom || defaultMsg('otp').replace('{n}', String(n));
      }
      if (r === 'policy' && v && (v.length < 8 || !/[A-Z]/.test(v) || !/\d/.test(v))) return custom || defaultMsg('policy');
      if (r.indexOf('match:') === 0) {
        var other = document.getElementById(r.slice(6));
        if (other && v && v !== other.value) return custom || defaultMsg('match');
      }
    }
    return '';
  }

  function setLoading(form, submitter) {
    var btn = submitter && submitter.matches && submitter.matches('.pl-btn') ? submitter : form.querySelector('[data-pl-submit]');
    if (btn) {
      btn.setAttribute('data-loading', '');
      btn.setAttribute('aria-busy', 'true');
    }
    each(form, '.pl-btn', function (b) { b.setAttribute('aria-disabled', 'true'); });
  }
  function resetLoading(root) {
    each(root, 'form[data-pl-submitting]', function (f) { f.removeAttribute('data-pl-submitting'); });
    each(root, '.pl-btn[data-loading]', function (b) { b.removeAttribute('data-loading'); b.removeAttribute('aria-busy'); });
    each(root, '.pl-btn[aria-disabled="true"]:not([data-keep-disabled])', function (b) { b.removeAttribute('aria-disabled'); });
  }

  function initForms(root) {
    each(root, 'form[data-pl-form]', function (form) {
      form.setAttribute('novalidate', '');
      var inputs = function () { return Array.prototype.slice.call(form.querySelectorAll('[data-pl-validate]')); };

      // Une erreur renvoyée par Keycloak disparaît dès que l'utilisateur corrige le champ.
      inputs().forEach(function (input) {
        input.addEventListener('input', function () {
          if (form.hasAttribute('data-pl-tried')) setFieldError(input, validateField(input));
          else if (input.getAttribute('aria-invalid') === 'true') setFieldError(input, '');
          // La confirmation est revérifiée quand le mot de passe principal change.
          each(form, '[data-pl-validate*="match:' + input.id + '"]', function (c) {
            if (c.value && form.hasAttribute('data-pl-tried')) setFieldError(c, validateField(c));
          });
        });
      });

      form.addEventListener('submit', function (e) {
        if (form.hasAttribute('data-pl-submitting')) { e.preventDefault(); return; }
        var submitter = e.submitter || document.activeElement;
        // Les boutons « Annuler » / « Non » ne valident pas les champs.
        if (!(submitter && submitter.hasAttribute && submitter.hasAttribute('formnovalidate'))) {
          form.setAttribute('data-pl-tried', '');
          var firstInvalid = null;
          inputs().forEach(function (input) {
            var err = validateField(input);
            setFieldError(input, err);
            if (err && !firstInvalid) firstInvalid = input;
          });
          if (firstInvalid) {
            e.preventDefault();
            firstInvalid.focus();
            return;
          }
        }
        form.setAttribute('data-pl-submitting', '');
        setLoading(form, submitter);
      });
    });

    // Retour arrière depuis la page suivante (bfcache) : le bouton ne doit pas rester bloqué.
    window.addEventListener('pageshow', function (e) { if (e.persisted) resetLoading(document); });
  }

  /* ── Soumission d'un lien d'action en POST (choix d'une autre méthode…) ── */
  function initPostLinks(root) {
    each(root, '[data-pl-post]', function (link) {
      link.addEventListener('click', function (e) {
        var form = document.getElementById(link.getAttribute('data-pl-post'));
        if (!form) return;
        e.preventDefault();
        form.submit();
      });
    });
  }

  /* ── Carrousel de la colonne de marque ───────────────────────────────── */
  function initCarousel(root) {
    each(root, '[data-pl-carousel]', function (section) {
      var slides = Array.prototype.slice.call(section.querySelectorAll('[data-pl-slide]'));
      var dots = Array.prototype.slice.call(section.querySelectorAll('[data-pl-dot]'));
      var n = slides.length;
      if (n < 2) return;
      var index = 0;
      var capTitle = section.querySelector('[data-pl-caption-title]');
      var capText = section.querySelector('[data-pl-caption-text]');
      // Changement d'écran de la V2 : l'écran sortant glisse dans un sens, l'entrant arrive de l'autre (450 ms).
      function go(i, sens) {
        var next = (i + n) % n;
        if (next === index) return;
        sens = sens || (next > index ? 1 : -1);
        var prev = slides[index];
        var cur = slides[next];
        var reduce = window.matchMedia && matchMedia('(prefers-reduced-motion: reduce)').matches;
        cur.loading = 'eager';
        cur.hidden = false;
        prev.setAttribute('aria-hidden', 'true');
        cur.removeAttribute('aria-hidden');
        if (!reduce && cur.animate) {
          var opts = { duration: 450, easing: 'cubic-bezier(.2,.7,.2,1)', fill: 'both' };
          cur.animate([{ transform: 'translateX(' + (100 * sens) + '%)' }, { transform: 'translateX(0)' }], opts);
          var out = prev.animate([{ transform: 'translateX(0)' }, { transform: 'translateX(' + (-100 * sens) + '%)' }], opts);
          out.onfinish = function () { if (slides[index] !== prev) { prev.hidden = true; out.cancel(); } };
        } else {
          prev.hidden = true;
        }
        index = next;
        if (capTitle) capTitle.textContent = cur.getAttribute('data-titre') || '';
        if (capText) capText.textContent = cur.getAttribute('data-legende') || '';
        dots.forEach(function (d, j) {
          if (j === index) d.setAttribute('aria-current', 'true');
          else d.removeAttribute('aria-current');
        });
      }
      each(section, '[data-pl-prev]', function (b) { b.addEventListener('click', function () { go(index - 1, -1); }); });
      each(section, '[data-pl-next]', function (b) { b.addEventListener('click', function () { go(index + 1, 1); }); });
      dots.forEach(function (d, j) { d.addEventListener('click', function () { go(j); }); });
      section.addEventListener('keydown', function (e) {
        if (e.key === 'ArrowRight') go(index + 1, 1);
        if (e.key === 'ArrowLeft') go(index - 1, -1);
      });
      // Une fois la colonne visible (desktop), on précharge les autres écrans pour un changement instantané.
      if (section.offsetParent !== null) {
        window.addEventListener('load', function () {
          slides.forEach(function (s) { s.loading = 'eager'; if (s.decode) s.decode().catch(function () {}); });
        });
      }
    });
  }

  /* ── Demande d'un nouveau lien d'invitation (endpoint backend configurable) ── */
  function initRenewal(root) {
    each(root, '[data-pl-renew]', function (btn) {
      btn.addEventListener('click', function () {
        var endpoint = btn.getAttribute('data-pl-renew');
        var token = P.actionToken();
        var box = btn.closest('[data-pl-error]');
        var failure = box && box.querySelector('[data-pl-renew-error]');
        if (!endpoint || !token) return;
        btn.setAttribute('data-loading', '');
        btn.setAttribute('aria-busy', 'true');
        if (failure) failure.hidden = true;
        fetch(endpoint, {
          method: 'POST',
          headers: { 'Content-Type': 'application/json', Accept: 'application/json' },
          credentials: 'omit',
          body: JSON.stringify({ token: token.raw })
        }).then(function (res) {
          if (!res.ok) throw new Error('HTTP ' + res.status);
          P.showVariant(box, 'lien-demande');
        }).catch(function () {
          if (failure) failure.hidden = false;
        }).then(function () {
          btn.removeAttribute('data-loading');
          btn.removeAttribute('aria-busy');
        });
      });
    });
  }

  /* ── WebAuthn : authentification par clé de sécurité ────────────────── */
  function b64urlNormalize(s) {
    s = String(s).replace(/-/g, '+').replace(/_/g, '/').replace(/\s/g, '');
    while (s.length % 4) s += '=';
    return s;
  }
  function b64urlToBytes(s) {
    var bin = atob(b64urlNormalize(s));
    var out = new Uint8Array(bin.length);
    for (var i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
    return out;
  }
  function bytesToB64url(buf) {
    var bytes = new Uint8Array(buf);
    var bin = '';
    for (var i = 0; i < bytes.length; i++) bin += String.fromCharCode(bytes[i]);
    return btoa(bin).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
  }

  function initWebAuthn(root) {
    var cfg = root.querySelector('[data-pl-webauthn]');
    if (!cfg) return;
    var form = document.getElementById('webauth');
    var btn = root.querySelector('[data-pl-webauthn-start]');
    if (!form || !btn) return;

    function field(id, value) { var el = document.getElementById(id); if (el) el.value = value; }
    function setWaiting(on) {
      each(root, '[data-pl-key-state]', function (el) {
        el.hidden = el.getAttribute('data-pl-key-state') !== (on ? 'waiting' : 'idle');
      });
      var badge = root.querySelector('[data-pl-key-icon]');
      if (badge) badge.classList.toggle('pl-pulse', on);
      each(root, '[data-pl-key-alert]', function (el) { if (on) el.hidden = true; });
      btn.disabled = on;
    }

    btn.addEventListener('click', function () {
      if (!window.PublicKeyCredential || !navigator.credentials) {
        field('error', cfg.getAttribute('data-unsupported') || 'WebAuthn is not supported by this browser.');
        form.submit();
        return;
      }
      var allow = [];
      if (cfg.getAttribute('data-user-identified') === 'true') {
        each(document, 'input[name="authn_use_chk"]', function (el) {
          if (el.value) allow.push({ id: b64urlToBytes(el.value), type: 'public-key' });
        });
      }
      var publicKey = {
        rpId: cfg.getAttribute('data-rp-id'),
        challenge: b64urlToBytes(cfg.getAttribute('data-challenge'))
      };
      var timeout = parseInt(cfg.getAttribute('data-timeout'), 10);
      if (timeout) publicKey.timeout = timeout * 1000;
      if (allow.length) publicKey.allowCredentials = allow;
      var uv = cfg.getAttribute('data-user-verification');
      if (uv && uv !== 'not specified') publicKey.userVerification = uv;

      setWaiting(true);
      navigator.credentials.get({ publicKey: publicKey }).then(function (result) {
        field('clientDataJSON', bytesToB64url(result.response.clientDataJSON));
        field('authenticatorData', bytesToB64url(result.response.authenticatorData));
        field('signature', bytesToB64url(result.response.signature));
        field('credentialId', result.id);
        if (result.response.userHandle) field('userHandle', bytesToB64url(result.response.userHandle));
        form.submit();
      }).catch(function (err) {
        // Comme le thème de base Keycloak : l'erreur est transmise au serveur,
        // qui affiche l'écran « Clé non reconnue » (webauthn-error.ftl).
        field('error', String(err && err.message ? err.name + ': ' + err.message : err));
        form.submit();
      });
    });
  }

  /* ── Initialisation ──────────────────────────────────────────────────── */
  P.init = function (root) {
    root = root || document;
    initToggles(root);
    initOtp(root);
    initForms(root);
    initPostLinks(root);
    initCarousel(root);
    initCopy(root);
    initRenewal(root);
    initWebAuthn(root);
  };

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', function () { P.init(document); });
  else P.init(document);
})();
