<#--
  Kit de composants du parcours d'authentification Pilotis.

  Chaque macro reproduit un composant de la maquette `pilotis-authentification.html` :
    heading      → AuthHeading           backLink   → AuthBackLink
    stateCard    → AuthStateCard         note       → AuthNote
    field        → AuthField             password   → PasswordField
    otp          → InputOTP (6 cases)    submit     → AuthSubmit / Button
    icon         → icônes lucide-react (tracés identiques)
  Les styles correspondants sont dans resources/css/pilotis.css, les
  comportements dans resources/js/pilotis.js.
-->

<#-- Vrai si un contenu capturé (<#assign x>…</#assign>) contient autre chose que des blancs. -->
<#function hasContent v>
  <#if !v??><#return false></#if>
  <#if v?is_markup_output><#return v?markup_string?trim?has_content></#if>
  <#return v?string?trim?has_content>
</#function>

<#-- ── Icônes lucide (mêmes tracés que la maquette) ── -->
<#macro icon name cls="pl-i" attrs="">
<svg class="${cls}" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true" focusable="false" ${attrs?no_esc}><#switch name>
<#case "mail"><path d="m22 7-8.991 5.727a2 2 0 0 1-2.009 0L2 7"/><rect x="2" y="4" width="20" height="16" rx="2"/><#break>
<#case "mail-check"><path d="M22 13V6a2 2 0 0 0-2-2H4a2 2 0 0 0-2 2v12c0 1.1.9 2 2 2h8"/><path d="m22 7-8.97 5.7a1.94 1.94 0 0 1-2.06 0L2 7"/><path d="m16 19 2 2 4-4"/><#break>
<#case "lock"><rect width="18" height="11" x="3" y="11" rx="2" ry="2"/><path d="M7 11V7a5 5 0 0 1 10 0v4"/><#break>
<#case "lock-keyhole"><circle cx="12" cy="16" r="1"/><rect x="3" y="10" width="18" height="12" rx="2"/><path d="M7 10V7a5 5 0 0 1 10 0v3"/><#break>
<#case "eye"><path d="M2.062 12.348a1 1 0 0 1 0-.696 10.75 10.75 0 0 1 19.876 0 1 1 0 0 1 0 .696 10.75 10.75 0 0 1-19.876 0"/><circle cx="12" cy="12" r="3"/><#break>
<#case "eye-off"><path d="M10.733 5.076a10.744 10.744 0 0 1 11.205 6.575 1 1 0 0 1 0 .696 10.747 10.747 0 0 1-1.444 2.49"/><path d="M14.084 14.158a3 3 0 0 1-4.242-4.242"/><path d="M17.479 17.499a10.75 10.75 0 0 1-15.417-5.151 1 1 0 0 1 0-.696 10.75 10.75 0 0 1 4.446-5.143"/><path d="m2 2 20 20"/><#break>
<#case "chevron-left"><path d="m15 18-6-6 6-6"/><#break>
<#case "chevron-right"><path d="m9 18 6-6-6-6"/><#break>
<#case "chevron-down"><path d="m6 9 6 6 6-6"/><#break>
<#case "check"><path d="M20 6 9 17l-5-5"/><#break>
<#case "circle-check"><circle cx="12" cy="12" r="10"/><path d="m9 12 2 2 4-4"/><#break>
<#case "shield-off"><path d="m2 2 20 20"/><path d="M5 5a1 1 0 0 0-1 1v7c0 5 3.5 7.5 7.67 8.94a1 1 0 0 0 .67.01c2.35-.82 4.48-1.97 5.9-3.71"/><path d="M9.309 3.652A12.252 12.252 0 0 0 11.24 2.28a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1v7a9.784 9.784 0 0 1-.08 1.264"/><#break>
<#case "shield-check"><path d="M20 13c0 5-3.5 7.5-7.66 8.95a1 1 0 0 1-.67-.01C7.5 20.5 4 18 4 13V6a1 1 0 0 1 1-1c2 0 4.5-1.2 6.24-2.72a1.17 1.17 0 0 1 1.52 0C14.51 3.81 17 5 19 5a1 1 0 0 1 1 1z"/><path d="m9 12 2 2 4-4"/><#break>
<#case "smartphone"><rect width="14" height="20" x="5" y="2" rx="2" ry="2"/><path d="M12 18h.01"/><#break>
<#case "key-round"><path d="M2.586 17.414A2 2 0 0 0 2 18.828V21a1 1 0 0 0 1 1h3a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h1a1 1 0 0 0 1-1v-1a1 1 0 0 1 1-1h.172a2 2 0 0 0 1.414-.586l.814-.814a6.5 6.5 0 1 0-4-4z"/><circle cx="16.5" cy="7.5" r=".5" fill="currentColor"/><#break>
<#case "usb"><circle cx="10" cy="7" r="1"/><circle cx="4" cy="20" r="1"/><path d="M4.7 19.3 19 5"/><path d="m21 3-3 1 2 2Z"/><path d="M9.26 7.68 5 12l2 5"/><path d="m10 14 5 2 3.5-3.5"/><path d="m18 12 1-1 1 1-1 1Z"/><#break>
<#case "copy"><rect width="14" height="14" x="8" y="8" rx="2" ry="2"/><path d="M4 16c-1.1 0-2-.9-2-2V4c0-1.1.9-2 2-2h10c1.1 0 2 .9 2 2"/><#break>
<#case "clock"><circle cx="12" cy="12" r="10"/><path d="M12 6v6l4 2"/><#break>
<#case "user-check"><path d="m16 11 2 2 4-4"/><path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><#break>
<#case "ban"><circle cx="12" cy="12" r="10"/><path d="M4.929 4.929 19.07 19.071"/><#break>
<#case "send-horizontal"><path d="M3.714 3.048a.498.498 0 0 0-.683.627l2.843 7.627a2 2 0 0 1 0 1.396l-2.842 7.627a.498.498 0 0 0 .682.627l18-8.5a.5.5 0 0 0 0-.904z"/><path d="M6 12h16"/><#break>
<#case "triangle-alert"><path d="m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3"/><path d="M12 9v4"/><path d="M12 17h.01"/><#break>
<#case "log-out"><path d="m16 17 5-5-5-5"/><path d="M21 12H9"/><path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><#break>
<#case "hourglass"><path d="M5 22h14"/><path d="M5 2h14"/><path d="M17 22v-4.172a2 2 0 0 0-.586-1.414L12 12l-4.414 4.414A2 2 0 0 0 7 17.828V22"/><path d="M7 2v4.172a2 2 0 0 0 .586 1.414L12 12l4.414-4.414A2 2 0 0 0 17 6.172V2"/><#break>
<#case "info"><circle cx="12" cy="12" r="10"/><path d="M12 16v-4"/><path d="M12 8h.01"/><#break>
<#case "circle-alert"><circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/><#break>
<#case "loader-circle"><path d="M21 12a9 9 0 1 1-6.219-8.56"/><#break>
<#case "link"><path d="M10 13a5 5 0 0 0 7.54.54l3-3a5 5 0 0 0-7.07-7.07l-1.72 1.71"/><path d="M14 11a5 5 0 0 0-7.54-.54l-3 3a5 5 0 0 0 7.07 7.07l1.71-1.71"/><#break>
<#case "file-text"><path d="M15 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V7Z"/><path d="M14 2v4a2 2 0 0 0 2 2h4"/><path d="M10 9H8"/><path d="M16 13H8"/><path d="M16 17H8"/><#break>
<#default><circle cx="12" cy="12" r="10"/>
</#switch></svg>
</#macro>

<#-- ── AuthHeading ── -->
<#macro heading title subtitle="">
  <div class="pl-heading">
    <h1 class="pl-h1">${title}</h1>
    <#if subtitle?has_content><p class="pl-subtitle">${subtitle}</p></#if>
  </div>
</#macro>

<#-- ── AuthBackLink (lien simple) ── -->
<#macro backLink href label="Retour à la connexion">
  <a href="${href}" class="pl-back"><@icon "chevron-left" "pl-i-sm"/>${label}</a>
</#macro>

<#-- ── Lien qui choisit une autre étape du flux Keycloak (POST authenticationExecution) ── -->
<#macro executionLink execId label formId cls="pl-link" iconName="">
  <form id="${formId}" action="${url.loginAction}" method="post" class="pl-inline-form">
    <input type="hidden" name="authenticationExecution" value="${execId}"/>
  </form>
  <a href="#" class="${cls}" data-pl-post="${formId}"><#if iconName?has_content><@icon iconName "pl-i-sm"/></#if>${label}</a>
</#macro>

<#-- ── AuthNote ── -->
<#macro note>
  <p class="pl-note"><#nested></p>
</#macro>

<#-- ── AuthStateCard : icône ronde, titre, description, action(s) en contenu imbriqué ── -->
<#macro stateCard icon title description="" tone="neutral" variant="" hidden=false detail="">
  <#local actions><#nested></#local>
  <div class="pl-state"<#if variant?has_content> data-variant="${variant}" data-title="${title}"</#if><#if hidden> hidden</#if>>
    <span class="pl-state-icon pl-tone-${tone}"><@.namespace.icon icon "pl-i-md"/></span>
    <h1 class="pl-state-title">${title}</h1>
    <#if description?has_content><p class="pl-state-desc">${description}</p></#if>
    <#if detail?has_content><p class="pl-state-detail">${detail}</p></#if>
    <#if hasContent(actions)><div class="pl-state-action">${actions}</div></#if>
  </div>
</#macro>

<#-- ── Boutons ── -->
<#macro submit label iconName="" variant="primary" name="" value="" id="" extraClass="pl-btn-submit" formnovalidate=false>
  <button type="submit" class="pl-btn pl-btn-${variant} ${extraClass}"<#if id?has_content> id="${id}"</#if><#if name?has_content> name="${name}"</#if><#if value?has_content> value="${value}"</#if><#if formnovalidate> formnovalidate</#if><#if variant == "primary"> data-pl-submit</#if>>
    <@icon "loader-circle" "pl-i pl-spinner"/>
    <#if iconName?has_content><span class="pl-btn-ico"><@icon iconName/></span></#if>
    ${label}
  </button>
</#macro>
<#macro linkButton href label variant="primary" iconName="" id="">
  <a href="${href}" class="pl-btn pl-btn-${variant}"<#if id?has_content> id="${id}"</#if>><#if iconName?has_content><@icon iconName/></#if>${label}</a>
</#macro>

<#-- ── Message sous un champ : erreur serveur prioritaire, sinon aide ── -->
<#macro fieldMessage id error="" hint="">
  <span id="${id}-msg" class="<#if error?has_content>pl-error<#else>pl-hint</#if>" data-hint="${hint}"<#if error?has_content> role="alert"</#if><#if !error?has_content && !hint?has_content> hidden</#if>><#if error?has_content><@icon "circle-alert" "pl-i-sm"/><span>${error}</span><#else>${hint}</#if></span>
</#macro>

<#-- ── AuthField ── -->
<#macro field id name label type="text" value="" iconName="" placeholder="" autocomplete="off" error="" hint="" autofocus=false readonly=false validate="" messages={} invalid=false>
  <div class="pl-field">
    <label for="${id}" class="pl-label">${label}</label>
    <div class="pl-control">
      <#if iconName?has_content><@icon iconName "pl-i pl-control-icon"/></#if>
      <input id="${id}" name="${name}" type="${type}" value="${value}"
             class="pl-input<#if iconName?has_content> pl-has-icon</#if>"
             <#if placeholder?has_content>placeholder="${placeholder}"</#if>
             autocomplete="${autocomplete}" autocapitalize="none" spellcheck="false"
             aria-invalid="${(invalid || error?has_content)?c}" aria-describedby="${id}-msg"
             <#if validate?has_content && !readonly>data-pl-validate="${validate}"</#if>
             <#list messages as rule, text>data-msg-${rule}="${text}" </#list>
             <#if validate?contains("required") && !readonly>aria-required="true"</#if>
             <#if autofocus && !readonly>autofocus</#if><#if readonly> readonly</#if> />
    </div>
    <@fieldMessage id=id error=error hint=hint/>
  </div>
</#macro>

<#-- ── PasswordField (avec bascule de visibilité ; contenu imbriqué = action à droite du libellé) ── -->
<#macro password id name label autocomplete="current-password" error="" hint="" autofocus=false validate="required" messages={} placeholder="••••••••">
  <#local labelAction><#nested></#local>
  <div class="pl-field">
    <div class="pl-label-row">
      <label for="${id}" class="pl-label">${label}</label>
      <#if hasContent(labelAction)>${labelAction}</#if>
    </div>
    <div class="pl-control">
      <input id="${id}" name="${name}" type="password" class="pl-input pl-has-toggle" placeholder="${placeholder}"
             autocomplete="${autocomplete}" aria-invalid="${error?has_content?c}" aria-describedby="${id}-msg"
             <#if validate?has_content>data-pl-validate="${validate}"</#if>
             <#list messages as rule, text>data-msg-${rule}="${text}" </#list>
             <#if validate?contains("required")>aria-required="true"</#if>
             <#if autofocus>autofocus</#if> />
      <button type="button" class="pl-toggle" data-pl-toggle="${id}" aria-controls="${id}" aria-pressed="false" aria-label="Afficher le mot de passe"><@icon "eye"/></button>
    </div>
    <@fieldMessage id=id error=error hint=hint/>
  </div>
</#macro>

<#-- ── InputOTP : une vraie <input> (collage, remplissage SMS/gestionnaire) sous 6 cases visuelles ── -->
<#macro otp id name length=6 label="Code à usage unique" error="" autofocus=false>
  <div class="pl-otp-field">
    <#if label?has_content><label for="${id}" class="pl-label">${label}</label></#if>
    <div class="pl-otp" data-pl-otp>
      <input id="${id}" name="${name}" class="pl-otp-input" type="text" inputmode="numeric" pattern="[0-9]*"
             maxlength="${length}" autocomplete="one-time-code" spellcheck="false"
             aria-label="Code à ${length} chiffres" aria-invalid="${error?has_content?c}" aria-describedby="${id}-msg"
             aria-required="true" data-pl-validate="otp" data-msg-otp="Saisissez les ${length} chiffres du code."
             <#if autofocus>autofocus</#if> />
      <div class="pl-otp-slots" aria-hidden="true"><#list 1..length as i><div class="pl-otp-slot" data-active="false"></div></#list></div>
    </div>
    <@fieldMessage id=id error=error/>
  </div>
</#macro>

<#-- ── Alerte d'erreur (même rendu que « Clé non reconnue ») ── -->
<#macro alert title="" text="">
  <div class="pl-alert" role="alert">
    <#if title?has_content><p class="pl-alert-title">${title}</p></#if>
    <#if text?has_content><p class="<#if title?has_content>pl-alert-text<#else>pl-alert-title</#if>">${text}</p></#if>
  </div>
</#macro>

<#-- ── Bandeau d'information ou de succès ── -->
<#macro notice tone="muted" iconName="info">
  <div class="pl-notice pl-notice-${tone}"<#if tone == "ok"> role="status"</#if>><@icon iconName/><span><#nested></span></div>
</#macro>

<#-- ── Message global Keycloak (erreurs non rattachées à un champ, avertissements…) ── -->
<#macro globalMessage skipErrors=false ignore=[]>
  <#if message?has_content && !ignore?seq_contains(message.summary)>
    <#if message.type == "error" && !skipErrors>
      <@alert text=kcSanitize(message.summary)?no_esc/>
    <#elseif message.type == "warning">
      <@notice tone="muted" iconName="info">${kcSanitize(message.summary)?no_esc}</@notice>
    <#elseif message.type == "info">
      <@notice tone="muted" iconName="info">${kcSanitize(message.summary)?no_esc}</@notice>
    </#if>
  </#if>
</#macro>
