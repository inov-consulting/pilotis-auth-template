<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  État « Clé non reconnue » (maquette : /authentification/cle-de-securite?etat=echec).
  Keycloak rend ce template quand la vérification WebAuthn échoue ; « Réessayer »
  relance la même exécution (isSetRetry=retry), exactement comme le thème de base.
-->
<@layout.registrationLayout displayMessage=false showAnotherWayIfPresent=false; section>
<#if section = "title">
  ${msg("plSecurityKey")}
<#elseif section = "form">
  <#assign otpExecId = "">
  <#if auth?? && auth.authenticationSelections??>
    <#list auth.authenticationSelections as s>
      <#if s.displayName == "otp-display-name"><#assign otpExecId = s.authExecId></#if>
    </#list>
  </#if>

  <div class="pl-stack">
    <div>
      <#if otpExecId?has_content>
        <@pl.executionLink execId=otpExecId formId="pl-back-code" label=msg("plBackToCode") cls="pl-back" iconName="chevron-left"/>
      <#else>
        <@pl.backLink href=url.loginRestartFlowUrl/>
      </#if>
      <@pl.heading title=msg("plKeyTitle") subtitle=msg("plKeySubtitle")/>
    </div>

    <div class="pl-key-panel" aria-live="polite">
      <span class="pl-key-badge"><@pl.icon "usb" "pl-i-lg"/></span>
      <p class="pl-key-title">${msg("plKeyNone")}</p>
      <p class="pl-key-text">${msg("plKeyBrowserConfirm")}</p>
    </div>

    <@pl.alert title=msg("plKeyNotRecognized") text=msg("plKeyNotRecognizedDesc")/>

    <form id="kc-error-credential-form" action="${url.loginAction}" method="post" data-pl-form>
      <input type="hidden" name="authenticationExecution" value="${execution!''}"/>
      <input type="hidden" name="isSetRetry" value="retry"/>
      <@pl.submit label=msg("plRetryKey") iconName="key-round" extraClass="" id="kc-try-again"/>
    </form>

    <#if otpExecId?has_content>
      <div class="pl-center-text">
        <@pl.executionLink execId=otpExecId formId="pl-use-code" label=msg("plEnterCodeInstead")/>
      </div>
    </#if>

    <#if isAppInitiatedAction??>
      <form action="${url.loginAction}" method="post">
        <@pl.submit label=msg("plCancel") variant="outline" name="cancel-aia" value="true" extraClass="" formnovalidate=true id="cancelWebAuthnAIA"/>
      </form>
    </#if>
  </div>
</#if>
</@layout.registrationLayout>
