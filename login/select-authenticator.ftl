<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Choix d'une autre méthode d'authentification (« Essayer une autre méthode »).
  Hors maquette : reprend les briques de l'écran de vérification.
-->
<@layout.registrationLayout displayMessage=false showAnotherWayIfPresent=false; section>
<#if section = "title">
  ${msg("plVerification")}
<#elseif section = "form">
  <div class="pl-stack">
    <div>
      <@pl.backLink href=url.loginRestartFlowUrl/>
      <@pl.heading title=msg("plChooseMethod") subtitle=msg("plChooseMethodSubtitle")/>
    </div>
    <@pl.globalMessage/>
    <form id="kc-select-credential-form" action="${url.loginAction}" method="post" class="pl-choices">
      <#list auth.authenticationSelections as s>
        <button type="submit" name="authenticationExecution" value="${s.authExecId}" class="pl-choice">
          <span class="pl-choice-icon">
            <#if s.displayName?contains("webauthn")><@pl.icon "usb"/><#elseif s.displayName?contains("otp")><@pl.icon "smartphone"/><#elseif s.displayName?contains("password")><@pl.icon "lock"/><#else><@pl.icon "key-round"/></#if>
          </span>
          <span>
            <span class="pl-choice-title">
              <#switch s.displayName>
                <#case "otp-display-name">${msg("plAuthenticatorApp")}<#break>
                <#case "webauthn-display-name">${msg("plSecurityKey")}<#break>
                <#case "webauthn-passwordless-display-name">${msg("plPasskey")}<#break>
                <#case "password-display-name">${msg("plPassword")}<#break>
                <#default>${msg(s.displayName)}
              </#switch>
            </span>
            <span class="pl-choice-text">${msg(s.helpText)}</span>
          </span>
        </button>
      </#list>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
