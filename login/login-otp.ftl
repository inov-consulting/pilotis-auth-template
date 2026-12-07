<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Saisissez votre code » (maquette : /authentification/verification).
  Second facteur TOTP de Keycloak (OTPFormAuthenticator).

  « Utiliser une clé de sécurité » bascule réellement vers l'authentificateur
  WebAuthn du flux (POST authenticationExecution), et n'est proposé que si
  l'utilisateur a enregistré une clé. Si d'autres méthodes existent (codes de
  récupération…), le lien générique « Essayer une autre méthode » prend le relais.
-->
<@layout.registrationLayout displayMessage=false showAnotherWayIfPresent=false; section>
<#if section = "title">
  Vérification
<#elseif section = "form">
  <#assign keyExecId = "">
  <#if auth?? && auth.authenticationSelections??>
    <#list auth.authenticationSelections as s>
      <#if s.displayName == "webauthn-display-name" || s.displayName == "webauthn-passwordless-display-name">
        <#assign keyExecId = s.authExecId>
      </#if>
    </#list>
  </#if>
  <#assign otpError = "">
  <#if messagesPerField.existsError('totp')><#assign otpError = kcSanitize(messagesPerField.get('totp'))?no_esc></#if>

  <div class="pl-stack">
    <div>
      <@pl.backLink href=url.loginRestartFlowUrl/>
      <@pl.heading title="Saisissez votre code" subtitle="Ouvrez votre application d'authentification et entrez le code à 6 chiffres affiché pour Pilotis."/>
    </div>

    <@pl.notice tone="muted" iconName="smartphone">Le code change toutes les 30 secondes environ.</@pl.notice>
    <@pl.globalMessage skipErrors=otpError?has_content/>

    <form id="kc-otp-login-form" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
      <#if otpLogin?? && otpLogin.userOtpCredentials?size gt 1>
        <fieldset class="pl-field" style="border:0;margin:0;padding:0">
          <legend class="pl-label" style="margin-bottom:.375rem">Appareil</legend>
          <div class="pl-choices">
            <#list otpLogin.userOtpCredentials as cred>
              <label class="pl-choice">
                <input type="radio" name="selectedCredentialId" value="${cred.id}" <#if cred.id == otpLogin.selectedCredentialId>checked</#if>>
                <span class="pl-choice-icon"><@pl.icon "smartphone"/></span>
                <span class="pl-choice-title">${cred.userLabel!"Application d'authentification"}</span>
              </label>
            </#list>
          </div>
        </fieldset>
      </#if>

      <@pl.otp id="otp" name="otp" error=otpError autofocus=true/>

      <@pl.submit label="Vérifier" name="login" id="kc-login"/>
    </form>

    <#if keyExecId?has_content>
      <div class="pl-divider">
        <@pl.executionLink execId=keyExecId formId="pl-use-key" label="Utiliser une clé de sécurité" iconName="key-round"/>
      </div>
    <#elseif auth?? && auth.showTryAnotherWayLink()>
      <form id="kc-select-try-another-way-form" action="${url.loginAction}" method="post" class="pl-divider">
        <input type="hidden" name="tryAnotherWay" value="on"/>
        <button type="submit" class="pl-link"><@pl.icon "key-round" "pl-i-sm"/>Essayer une autre méthode</button>
      </form>
    </#if>

    <@pl.note>Application indisponible ou téléphone perdu ? Contactez votre administrateur, il pourra réinitialiser votre second facteur.</@pl.note>
  </div>
</#if>
</@layout.registrationLayout>
