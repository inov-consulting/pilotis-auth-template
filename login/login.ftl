<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Connexion » (maquette : /authentification/connexion) et ses états :
    • ?etat=desactive      → compte désactivé par un administrateur (accountDisabledMessage)
    • /erreur?etat=verrouille → trop d'échecs, protection anti-force brute (accountTemporarilyDisabledMessage…)
    • ?etat=reinitialise   → bandeau « Mot de passe mis à jour » (message de succès Keycloak)
    • information?type=email-envoye → après « Mot de passe oublié », Keycloak revient
      sur cet écran avec le message emailSentMessage : on affiche la carte dédiée.
-->
<#assign summary = message?has_content?then(message.summary, "")>
<#assign isError = message?has_content && message.type == "error">
<#assign isSuccess = message?has_content && message.type == "success">
<#assign isDisabled = isError && summary == msg("accountDisabledMessage")>
<#assign isLocked = isError && (summary == msg("accountTemporarilyDisabledMessage") || summary == msg("accountPermanentlyDisabledMessage") || summary == msg("accountTemporarilyDisabledMessageTotp") || summary == msg("accountPermanentlyDisabledMessageTotp"))>
<#assign isEmailSent = isSuccess && summary == msg("emailSentMessage")>
<#assign isPasswordUpdated = isSuccess && (summary == msg("accountPasswordUpdatedMessage") || summary == msg("accountUpdatedMessage"))>
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  <#if isDisabled>${msg("plAccountDisabled")}<#elseif isLocked>${msg("plAccountLocked")}<#elseif isEmailSent>${msg("plEmailSent")}<#else>${msg("plLoginTitle")}</#if>
<#elseif section = "form">
  <#assign usernameLocked = usernameEditDisabled?? || usernameHidden??>
  <#assign hasFieldError = messagesPerField.existsError('username','password')>
  <#assign credentialsError = "">
  <#if hasFieldError><#assign credentialsError = kcSanitize(messagesPerField.getFirstError('username','password'))?no_esc></#if>

  <script>Pilotis.flow.clear();</script>

  <#if isDisabled>
    <@pl.stateCard icon="shield-off" tone="critical" title=msg("plDisabledTitle")
        description=msg("plDisabledDesc")>
      <@pl.linkButton href=url.loginUrl label=msg("plBackToLogin") variant="outline"/>
    </@pl.stateCard>

  <#elseif isLocked>
    <@pl.stateCard icon="lock-keyhole" tone="critical" title=msg("plLockedTitle")
        description=msg("plLockedDesc")>
      <@pl.linkButton href=url.loginUrl label=msg("plBackToLogin") variant="outline"/>
    </@pl.stateCard>

  <#elseif isEmailSent>
    <@pl.stateCard icon="mail-check" tone="ok" title=msg("plEmailSentTitle")
        description=msg("plEmailSentDesc")>
      <@pl.linkButton href=url.loginUrl label=msg("plBackToLogin") variant="outline"/>
    </@pl.stateCard>

  <#else>
    <div class="pl-stack">
      <@pl.heading title=msg("plLoginTitle") subtitle=msg("plLoginSubtitle")/>

      <#if isPasswordUpdated>
        <@pl.notice tone="ok" iconName="circle-check">${msg("plPasswordUpdatedBanner")}</@pl.notice>
      <#elseif isSuccess>
        <@pl.notice tone="ok" iconName="circle-check">${kcSanitize(summary)?no_esc}</@pl.notice>
      </#if>
      <@pl.globalMessage skipErrors=hasFieldError/>

      <form id="kc-form-login" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
        <input type="hidden" id="id-hidden-input" name="credentialId" <#if auth?? && auth.selectedCredential?has_content>value="${auth.selectedCredential}"</#if>/>
        <div class="pl-fields">
          <#if realm.loginWithEmailAllowed>
            <@pl.field id="username" name="username" label=msg("plEmail")
                type=realm.registrationEmailAsUsername?then("email", "text")
                value=(login.username)!'' iconName="mail" placeholder="prenom.nom@structure.cm"
                autocomplete=realm.registrationEmailAsUsername?then("email", "username")
                autofocus=!hasFieldError && !(login.username)?has_content readonly=usernameLocked
                validate=realm.registrationEmailAsUsername?then("required email", "required")
                messages={"required": msg("plEmailRequired"), "email": msg("plEmailInvalid")}
                invalid=hasFieldError/>
          <#else>
            <@pl.field id="username" name="username" label=msg("plUsername")
                value=(login.username)!'' autocomplete="username"
                autofocus=!hasFieldError && !(login.username)?has_content readonly=usernameLocked
                validate="required" messages={"required": msg("plUsernameRequired")}
                invalid=hasFieldError/>
          </#if>

          <@pl.password id="password" name="password" label=msg("plPassword") autocomplete="current-password"
              autofocus=hasFieldError || (login.username)?has_content
              error=credentialsError
              messages={"required": msg("plPasswordRequired")}>
            <#if realm.resetPasswordAllowed>
              <a href="${url.loginResetCredentialsUrl}" class="pl-label-action">${msg("plForgotPassword")}</a>
            </#if>
          </@pl.password>
        </div>

        <#if realm.rememberMe && !usernameLocked>
          <label class="pl-check">
            <input type="checkbox" id="rememberMe" name="rememberMe" <#if (login.rememberMe)??>checked</#if>>
            <span class="pl-check-box" aria-hidden="true"><@pl.icon "check"/></span>
            <span class="pl-check-label">${msg("plRememberMe")}</span>
          </label>
        </#if>

        <@pl.submit label=msg("plSignIn") iconName="lock" name="login" id="kc-login"/>
      </form>

      <#if realm.password && social?? && social.providers?? && social.providers?has_content>
        <div class="pl-divider">
          <span class="pl-hint">${msg("plOr")}</span>
          <div class="pl-actions">
            <#list social.providers as p>
              <a id="social-${p.alias}" href="${p.loginUrl}" class="pl-btn pl-btn-outline">${p.displayName!p.alias}</a>
            </#list>
          </div>
        </div>
      </#if>

      <#if realm.password && realm.registrationAllowed && !registrationDisabled?? && !usernameLocked>
        <@pl.note>${msg("plNoAccount")} <a href="${url.registrationUrl}">${msg("plCreateAccount")}</a></@pl.note>
      <#else>
        <@pl.note>${msg("plInviteOnly")}</@pl.note>
      </#if>
    </div>
  </#if>
</#if>
</@layout.registrationLayout>
