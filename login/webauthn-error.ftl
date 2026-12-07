<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  État « Clé non reconnue » (maquette : /authentification/cle-de-securite?etat=echec).
  Keycloak rend ce template quand la vérification WebAuthn échoue ; « Réessayer »
  relance la même exécution (isSetRetry=retry), exactement comme le thème de base.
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
      <span class="pl-key-badge"><@pl.icon "usb" "pl-i-lg"/></span>
      <p class="pl-key-title">Aucune clé détectée pour l'instant</p>
      <p class="pl-key-text">Votre navigateur vous demandera de confirmer.</p>
    </div>

    <@pl.alert title="Clé non reconnue" text="Cette clé n'est pas associée à votre compte. Essayez-en une autre ou saisissez un code."/>

    <form id="kc-error-credential-form" action="${url.loginAction}" method="post" data-pl-form>
      <input type="hidden" name="authenticationExecution" value="${execution!''}"/>
      <input type="hidden" name="isSetRetry" value="retry"/>
      <@pl.submit label="Réessayer avec ma clé" iconName="key-round" extraClass="" id="kc-try-again"/>
    </form>

    <#if otpExecId?has_content>
      <div class="pl-center-text">
        <@pl.executionLink execId=otpExecId formId="pl-use-code" label="Saisir un code à la place"/>
      </div>
    </#if>

    <#if isAppInitiatedAction??>
      <form action="${url.loginAction}" method="post">
        <@pl.submit label="Annuler" variant="outline" name="cancel-aia" value="true" extraClass="" formnovalidate=true id="cancelWebAuthnAIA"/>
      </form>
    </#if>
  </div>
</#if>
</@layout.registrationLayout>
