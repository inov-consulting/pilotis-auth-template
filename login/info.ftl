<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Page d'information générique de Keycloak, déclinée selon le message reçu :
    • confirmation d'un lien d'invitation (execute actions)  → « Activez votre accès » (étape d'entrée de l'invitation)
    • emailSentMessage                                        → information?type=email-envoye
    • accountPasswordUpdatedMessage / accountUpdatedMessage   → information?type=mot-de-passe-mis-a-jour
    • successLogout                                           → deconnexion?etat=termine
    • tout autre message                                      → carte d'information neutre
-->
<@layout.registrationLayout displayMessage=false; section>
<#assign s = message?has_content?then(message.summary, "")>
<#assign isInvitationConfirm = actionUri?? && requiredActions??>
<#assign isEmailSent = s?has_content && (s == msg("emailSentMessage") || s == msg("emailSendPasswordResetMessage"))>
<#assign isPasswordUpdated = s?has_content && (s == msg("accountPasswordUpdatedMessage") || s == msg("accountUpdatedMessage"))>
<#assign isLoggedOut = s?has_content && s == msg("successLogout")>
<#assign isSuccess = message?has_content && message.type == "success">

<#-- Destination « retour » : redirection prévue par Keycloak, sinon application, sinon écran de connexion -->
<#assign backHref = url.loginUrl>
<#if pageRedirectUri?has_content>
  <#assign backHref = pageRedirectUri>
<#elseif client?? && client.baseUrl?has_content>
  <#assign backHref = client.baseUrl>
<#elseif properties.appUrl?has_content>
  <#assign backHref = properties.appUrl>
</#if>

<#if section = "title">
  <#if isInvitationConfirm>${msg("plInvitation")}<#elseif isEmailSent>${msg("plEmailSent")}<#elseif isPasswordUpdated>${msg("plPasswordUpdated")}<#elseif isLoggedOut>${msg("plSignOutTitle")}<#else>${msg("plInformation")}</#if>
<#elseif section = "form">

  <#if isInvitationConfirm>
    <#-- Mémorise le parcours pour que l'écran « mot de passe » suivant s'affiche en mode invitation -->
    <script>(function(){var t=Pilotis.actionToken();if(!t||t.type==='execute-actions')Pilotis.flow.set('invitation');})();</script>
    <div class="pl-stack">
      <@pl.heading title=msg("plActivateTitle") subtitle=msg("plInviteIntroSubtitle")/>
      <ul class="pl-state-list" style="max-width:none;margin:0">
        <#list requiredActions as a>
          <li><@pl.icon "circle-check"/>
            <#switch a>
              <#case "UPDATE_PASSWORD">${msg("plRaUpdatePassword")}<#break>
              <#case "CONFIGURE_TOTP">${msg("plRaConfigureTotp")}<#break>
              <#case "UPDATE_PROFILE">${msg("plRaUpdateProfile")}<#break>
              <#case "VERIFY_EMAIL">${msg("plRaVerifyEmail")}<#break>
              <#case "TERMS_AND_CONDITIONS">${msg("plRaTerms")}<#break>
              <#case "webauthn-register">${msg("plRaWebauthn")}<#break>
              <#default>${msg("requiredAction.${a}")}
            </#switch>
          </li>
        </#list>
      </ul>
      <@pl.linkButton href=actionUri label=msg("plGetStarted") iconName="shield-check" id="kc-proceed"/>
      <@pl.note>${msg("plContinueNote")}</@pl.note>
    </div>

  <#elseif isEmailSent>
    <@pl.stateCard icon="mail-check" tone="ok" title=msg("plEmailSentTitle")
        description=msg("plEmailSentDesc")>
      <#if !skipLink??><@pl.linkButton href=url.loginUrl label=msg("plBackToLogin") variant="outline"/></#if>
    </@pl.stateCard>

  <#elseif isPasswordUpdated>
    <div data-pl-info>
      <@pl.stateCard icon="circle-check" tone="ok" title=msg("plPasswordUpdated") variant="mot-de-passe"
          description=msg("plPasswordUpdatedDesc")>
        <#if !skipLink??><@pl.linkButton href=backHref label=msg("plBackToLogin") variant="outline"/></#if>
      </@pl.stateCard>
      <@pl.stateCard icon="circle-check" tone="ok" title=msg("plAccessActivated") variant="invitation" hidden=true
          description=msg("plAccessActivatedDesc")>
        <#if !skipLink??><@pl.linkButton href=backHref label=msg("plGoToLogin")/></#if>
      </@pl.stateCard>
    </div>
    <script>(function(){if(Pilotis.flow.get()==='invitation'){Pilotis.showVariant(document.querySelector('[data-pl-info]'),'invitation');}Pilotis.flow.clear();})();</script>

  <#elseif isLoggedOut>
    <@pl.stateCard icon="shield-check" tone="ok" title=msg("plSignedOut")
        description=msg("plSignedOutDesc")>
      <@pl.linkButton href=backHref label=msg("plSignInAgain")/>
    </@pl.stateCard>

  <#else>
    <#assign title = "Information">
    <#if messageHeader?has_content><#assign title = messageHeader></#if>
    <@pl.stateCard icon=isSuccess?then("circle-check", "info") tone=isSuccess?then("ok", "neutral") title=title
        description=kcSanitize(s)?no_esc>
      <#if !skipLink??>
        <#if pageRedirectUri?has_content>
          <@pl.linkButton href=pageRedirectUri label=msg("plBackToApp") variant="outline"/>
        <#elseif actionUri?has_content>
          <@pl.linkButton href=actionUri label=msg("plContinue")/>
        <#elseif client?? && client.baseUrl?has_content>
          <@pl.linkButton href=client.baseUrl label=msg("plBackToApp") variant="outline"/>
        <#else>
          <@pl.linkButton href=url.loginUrl label=msg("plBackToLogin") variant="outline"/>
        </#if>
      </#if>
    </@pl.stateCard>
  </#if>
</#if>
</@layout.registrationLayout>
