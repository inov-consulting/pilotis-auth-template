<#import "components/pilotis.ftl" as pl>
<#--
  Gabarit unique de tous les écrans du parcours d'authentification Pilotis
  (reproduction de `AuthShell` + `AuthShowcase` de la maquette
  `pilotis-authentification.html`) :

    • colonne gauche blanche : logo, contenu de l'écran centré (max 24rem), copyright ;
    • colonne droite (≥ 1024 px) bleu marine #122d60 : accroche + carrousel de
      quatre écrans de l'espace SGP ;
    • sous 1024 px, la colonne droite est remplacée par un bandeau marine au-dessus du formulaire.

  Sections qu'une page peut fournir :
    "title"           texte du <title> (suffixé par « · Pilotis ») ;
    "form"            contenu de l'écran ;
    "header", "info", "socialProviders"
                      utilisées par les pages du thème parent que Pilotis ne
                      redéfinit pas : elles sont rendues avec la même charte.

  Les pages Pilotis gèrent elles-mêmes les messages Keycloak et passent
  displayMessage=false ; les pages du thème parent gardent l'affichage générique.
-->
<#macro registrationLayout bodyClass="" displayInfo=false displayMessage=true displayRequiredFields=false showAnotherWayIfPresent=true others...>
<#assign LANG_CODE = "fr">
<#if locale?? && locale.currentLanguageTag??>
    <#assign LANG_CODE = locale.currentLanguageTag>
<#elseif locale??>
    <#list locale.supported as supportedLocale>
        <#if supportedLocale.label == locale.current>
            <#if supportedLocale.url?contains("kc_locale=")>
                <#assign LANG_CODE = supportedLocale.url?keep_after("kc_locale=")?keep_before("&")>
            </#if>
        </#if>
    </#list>
</#if>
<#assign plTitle><#nested "title"></#assign>
<#assign plHeader><#nested "header"></#assign>
<#-- Les pages du thème parent de Keycloak 26 écrivent littéralement « title » : on prend alors leur en-tête. -->
<#assign plTitleText = plTitle?markup_string?replace("<[^>]*>", "", "r")?trim>
<#if plTitleText == "title" || !plTitleText?has_content>
  <#assign plTitleText = plHeader?markup_string?replace("<[^>]*>", "", "r")?trim>
</#if>
<!DOCTYPE html>
<html class="${properties.kcHtmlClass!} pl-html" lang="${LANG_CODE}" dir="ltr">
<head>
    <meta charset="utf-8">
    <meta name="robots" content="noindex, nofollow">
    <meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
    <meta name="color-scheme" content="light">
    <title><#if plTitleText?has_content>${plTitleText?no_esc} · Pilotis Asset Management<#else>${msg("plPageAuth")} · Pilotis Asset Management</#if></title>

    <link rel="icon" href="${url.resourcesPath}/images/favicon.ico" type="image/x-icon">
    <link rel="apple-touch-icon" sizes="152x152" href="${url.resourcesPath}/images/logotype/apple-touch-icon-ipad-retina-152x152.png">
    <link rel="apple-touch-icon" sizes="120x120" href="${url.resourcesPath}/images/logotype/apple-touch-icon-iphone-retina-120x120.png">
    <link rel="apple-touch-icon" sizes="60x60" href="${url.resourcesPath}/images/logotype/apple-touch-icon-iphone-60x60.png">
    <link rel="preload" href="${url.resourcesPath}/fonts/geist.woff2" as="font" type="font/woff2" crossorigin>
    <link rel="preload" href="${url.resourcesPath}/fonts/saira.woff2" as="font" type="font/woff2" crossorigin>

    <#if properties.styles?has_content>
        <#list properties.styles?split(' ') as style>
            <link href="${url.resourcesPath}/${style}" rel="stylesheet">
        </#list>
    </#if>
    <#if properties.scripts?has_content>
        <#list properties.scripts?split(' ') as script>
            <script src="${url.resourcesPath}/${script}"></script>
        </#list>
    </#if>
    <#-- Repris du gabarit de base Keycloak : modules utilisés par les pages héritées (WebAuthn, passkeys…) -->
    <script type="importmap">
        { "imports": { "rfc4648": "${url.resourcesCommonPath}/vendor/rfc4648/rfc4648.js" } }
    </script>
    <#if scripts??>
        <#list scripts as script>
            <script src="${script}"></script>
        </#list>
    </#if>
    <#-- Mécanismes de session de Keycloak (24+) : reprise automatique quand la connexion
         aboutit dans un autre onglet, et détection d'une session d'authentification remplacée. -->
    <#if url.ssoLoginInOtherTabsUrl??>
    <script type="module">
        <#outputformat "JavaScript">
        import { startSessionPolling } from ${(url.resourcesPath + "/js/authChecker.js")?c};
        startSessionPolling(${url.ssoLoginInOtherTabsUrl?c});
        </#outputformat>
    </script>
    </#if>
    <#if authenticationSession?? && url.ssoLoginInOtherTabsUrl??>
    <script type="module">
        <#outputformat "JavaScript">
        import { checkAuthSession } from ${(url.resourcesPath + "/js/authChecker.js")?c};
        checkAuthSession(${authenticationSession.authSessionIdHash?c});
        </#outputformat>
    </script>
    </#if>
</head>
<body class="pl-body ${bodyClass}">
  <div class="pl-shell titres-pilotis">

    <div class="pl-main">
      <div class="pl-banner">
        <p>${msg("plTagline1")}<br>${msg("plTagline2")}</p>
      </div>

      <div class="pl-content">
        <#if realm.internationalizationEnabled && locale?? && locale.supported?size gt 1>
          <details class="pl-locale">
            <summary aria-label="${msg("plLanguage")}">${locale.current}<@pl.icon "chevron-down" "pl-i-sm"/></summary>
            <ul>
              <#list locale.supported as l>
                <#if l.label != locale.current><li><a href="${l.url}">${l.label}</a></li></#if>
              </#list>
            </ul>
          </details>
        </#if>

        <div class="pl-center">
          <a href="${url.loginUrl}" class="pl-logo-link">
            <img src="${url.resourcesPath}/images/pilotis-asset-management.svg" alt="Pilotis Asset Management" class="pl-logo" width="964" height="282">
          </a>

          <main class="pl-slot">
            <#if pl.hasContent(plHeader) || displayMessage>
              <div class="pl-generic pl-stack">
                <#if pl.hasContent(plHeader)><div class="pl-heading" style="margin-bottom:0"><h1 class="pl-h1">${plHeader}</h1></div></#if>
                <#if displayMessage && message?has_content && (message.type != 'warning' || !isAppInitiatedAction??)>
                  <#if message.type == 'success'>
                    <@pl.notice tone="ok" iconName="circle-check">${kcSanitize(message.summary)?no_esc}</@pl.notice>
                  <#elseif message.type == 'error'>
                    <@pl.alert text=kcSanitize(message.summary)?no_esc/>
                  <#else>
                    <@pl.notice tone="muted" iconName="info">${kcSanitize(message.summary)?no_esc}</@pl.notice>
                  </#if>
                </#if>
                <div><#nested "form"></div>
              </div>
            <#else> 
              <#nested "form">
            </#if>

            <#if auth?has_content && auth.showTryAnotherWayLink() && showAnotherWayIfPresent>
              <form id="kc-select-try-another-way-form" action="${url.loginAction}" method="post" class="pl-divider" style="margin-top:1.25rem">
                <input type="hidden" name="tryAnotherWay" value="on"/>
                <button type="submit" class="pl-link">${msg("doTryAnotherWay")}</button>
              </form>
            </#if>

            <#assign plSocial><#nested "socialProviders"></#assign>
            <#if pl.hasContent(plSocial)><div class="pl-generic" style="margin-top:1.25rem">${plSocial}</div></#if>

            <#if displayInfo>
              <#assign plInfo><#nested "info"></#assign>
              <#if pl.hasContent(plInfo)><div class="pl-generic pl-note">${plInfo}</div></#if>
            </#if>
          </main>
        </div>

        <p class="pl-copyright">${msg("plCopyright", .now?string("yyyy"))}</p>
      </div>
    </div>

    <#-- Colonne de marque de Pilotis Asset Management (AuthShowcase de la maquette V2) -->
    <#assign plSlides = [
      {"src": "accueil.webp", "titre": msg("plSlideHome"), "legende": msg("plSlideHomeText"),
       "alt": msg("plSlideHomeAlt")},
      {"src": "imports.webp", "titre": msg("plSlideImports"), "legende": msg("plSlideImportsText"),
       "alt": msg("plSlideImportsAlt")},
      {"src": "utilisateurs.webp", "titre": msg("plSlideUsers"), "legende": msg("plSlideUsersText"),
       "alt": msg("plSlideUsersAlt")},
      {"src": "societe-de-gestion.webp", "titre": msg("plSlideCompany"), "legende": msg("plSlideCompanyText"),
       "alt": msg("plSlideCompanyAlt")}
    ]>
    <aside class="pl-showcase" aria-label="Pilotis Asset Management">
      <div class="pl-showcase-glow" aria-hidden="true"></div>
      <div class="pl-showcase-copy">
        <h2>${msg("plTagline1")}<br>${msg("plTagline2")}</h2>
      </div>
      <section class="pl-carousel" data-pl-carousel aria-roledescription="${msg("plCarousel")}" aria-label="${msg("plCarouselLabel")}">
        <div class="pl-carousel-stage">
          <div class="pl-carousel-layer pl-carousel-layer-1" aria-hidden="true"></div>
          <div class="pl-carousel-layer pl-carousel-layer-2" aria-hidden="true"></div>
          <div class="pl-carousel-frame">
            <div class="pl-carousel-bar" aria-hidden="true"><i></i><i></i><i></i></div>
            <div class="pl-carousel-view">
              <#list plSlides as s>
                <img data-pl-slide data-titre="${s.titre}" data-legende="${s.legende}" src="${url.resourcesPath}/images/showcase/${s.src}"
                     width="1600" height="1000" loading="lazy" decoding="async" alt="${s.alt}"<#if s?index gt 0> hidden</#if>>
              </#list>
            </div>
          </div>
        </div>
        <div class="pl-carousel-footer">
          <div class="pl-carousel-caption" aria-live="polite">
            <p class="pl-carousel-title" data-pl-caption-title>${plSlides[0].titre}</p>
            <p class="pl-carousel-legend" data-pl-caption-text>${plSlides[0].legende}</p>
          </div>
          <div class="pl-carousel-nav">
            <button type="button" class="pl-carousel-arrow" data-pl-prev aria-label="${msg("plPrevScreen")}"><@pl.icon "chevron-left"/></button>
            <div class="pl-carousel-dots" role="group" aria-label="${msg("plChooseScreen")}">
              <#list plSlides as s>
                <button type="button" class="pl-carousel-dot" data-pl-dot<#if s?index == 0> aria-current="true"</#if> aria-label="${msg("plScreenPosition", s.titre, (s?index + 1)?c, plSlides?size?c)}"><span></span></button>
              </#list>
            </div>
            <button type="button" class="pl-carousel-arrow" data-pl-next aria-label="${msg("plNextScreen")}"><@pl.icon "chevron-right"/></button>
          </div>
        </div>
      </section>
    </aside>
  </div>

  <div class="pl-toaster" aria-live="polite"></div>
  <#-- Textes utilisés par resources/js/pilotis.js, dans la langue de la page -->
  <div id="pl-i18n" hidden
       data-required="${msg("plFieldRequired")}"
       data-email="${msg("plEmailInvalidShort")}"
       data-otp="${msg("plOtpRequired", "{n}")}"
       data-policy="${msg("plPasswordHint")}"
       data-match="${msg("plPasswordMismatch")}"
       data-show-password="${msg("plShowPassword")}"
       data-hide-password="${msg("plHidePassword")}"
       data-key-copied="${msg("plKeyCopied")}"
       data-copy-failed="${msg("plCopyFailed")}"
       data-copy-failed-help="${msg("plCopyFailedHelp")}"></div>
</body>
</html>
</#macro>
