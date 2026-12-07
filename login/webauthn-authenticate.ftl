<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Utilisez votre clé de sécurité » (maquette : /authentification/cle-de-securite).
  Authentificateur WebAuthn de Keycloak : la cérémonie navigator.credentials.get()
  est lancée par resources/js/pilotis.js, qui renvoie la réponse signée au
  formulaire #webauth (mêmes champs que le thème de base Keycloak).
  En cas d'échec, Keycloak affiche webauthn-error.ftl (état « Clé non reconnue »).
-->
<@layout.registrationLayout displayMessage=false showAnotherWayIfPresent=false; section>
<#if section = "title">
  Clé de sécurité
<#elseif section = "form">
  <#assign otpExecId = "">
  <#if auth?? && auth.authenticationSelections??>
    <#list auth.authenticationSelections as s>
      <#if s.displayName == "otp-display-name"><#assign otpExecId = s.authExecId></#if>
    </#list>
  </#if>
  <#assign uid = isUserIdentified!'false'><#if uid?is_boolean><#assign uid = uid?c></#if>
  <#assign timeout = createTimeout!0><#if timeout?is_number><#assign timeout = timeout?c></#if>

  <div class="pl-stack">
    <div>
      <#if otpExecId?has_content>
        <@pl.executionLink execId=otpExecId formId="pl-back-code" label="Retour au code" cls="pl-back" iconName="chevron-left"/>
      <#else>
        <@pl.backLink href=url.loginRestartFlowUrl/>
      </#if>
      <@pl.heading title="Utilisez votre clé de sécurité" subtitle="Branchez votre clé ou approchez-la de votre appareil, puis touchez-la quand elle clignote."/>
    </div>

    <div class="pl-key-panel" aria-live="polite">
      <span class="pl-key-badge"><span data-pl-key-icon><@pl.icon "usb" "pl-i-lg"/></span></span>
      <p class="pl-key-title" data-pl-key-state="idle">Aucune clé détectée pour l'instant</p>
      <p class="pl-key-title" data-pl-key-state="waiting" hidden>En attente de votre clé…</p>
      <p class="pl-key-text" data-pl-key-state="idle">Votre navigateur vous demandera de confirmer.</p>
      <p class="pl-key-text" data-pl-key-state="waiting" hidden>Suivez les instructions de votre navigateur.</p>
    </div>

    <#if message?has_content && message.type == "error">
      <div data-pl-key-alert><@pl.alert title="Clé non reconnue" text=kcSanitize(message.summary)?no_esc/></div>
    </#if>

    <button type="button" id="authenticateWebAuthnButton" class="pl-btn pl-btn-primary" data-pl-webauthn-start autofocus>
      <@pl.icon "key-round"/>Utiliser ma clé de sécurité
    </button>

    <#if otpExecId?has_content>
      <div class="pl-center-text">
        <@pl.executionLink execId=otpExecId formId="pl-use-code" label="Saisir un code à la place"/>
      </div>
    </#if>
  </div>

  <div hidden data-pl-webauthn
       data-challenge="${challenge!''}"
       data-rp-id="${rpId!''}"
       data-user-verification="${userVerification!'not specified'}"
       data-timeout="${timeout}"
       data-user-identified="${uid}"
       data-unsupported="${msg('webauthn-unsupported-browser-text')}"></div>

  <form id="webauth" action="${url.loginAction}" method="post" hidden>
    <input type="hidden" id="clientDataJSON" name="clientDataJSON"/>
    <input type="hidden" id="authenticatorData" name="authenticatorData"/>
    <input type="hidden" id="signature" name="signature"/>
    <input type="hidden" id="credentialId" name="credentialId"/>
    <input type="hidden" id="userHandle" name="userHandle"/>
    <input type="hidden" id="error" name="error"/>
  </form>

  <#if authenticators?? && authenticators.authenticators??>
    <form id="authn_select" hidden>
      <#list authenticators.authenticators as authenticator>
        <input type="hidden" name="authn_use_chk" value="${authenticator.credentialId}"/>
      </#list>
    </form>
  </#if>
</#if>
</@layout.registrationLayout>
