<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Action requise UPDATE_PROFILE (première connexion d'un invité quand l'admin
  l'a demandée, ou complétion de profil). Pas d'écran dédié dans la maquette :
  on reprend la carte d'identité et les champs de l'écran « Activez votre accès ».

  Compatible avec le profil utilisateur déclaratif (Keycloak 24+ : bean `profile`)
  et avec l'ancien bean `user`.
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Invitation
<#elseif section = "form">
  <#-- Valeurs pour la carte d'identité -->
  <#assign firstName = ""><#assign lastName = ""><#assign email = "">
  <#if profile?? && profile.attributes??>
    <#list profile.attributes as a>
      <#if a.name == "firstName"><#assign firstName = a.value!""></#if>
      <#if a.name == "lastName"><#assign lastName = a.value!""></#if>
      <#if a.name == "email"><#assign email = a.value!""></#if>
    </#list>
  <#elseif user??>
    <#assign firstName = user.firstName!""><#assign lastName = user.lastName!""><#assign email = user.email!"">
  </#if>
  <#assign displayName = (firstName + " " + lastName)?trim>
  <#assign initials = "">
  <#list (displayName?has_content?then(displayName, email))?split("[\\s._\\-@]+", "r") as part>
    <#if part?has_content && initials?length lt 2><#assign initials = initials + part[0]?upper_case></#if>
  </#list>

  <#if !isAppInitiatedAction??><script>Pilotis.flow.set('invitation');</script></#if>
  <div class="pl-stack">
    <@pl.heading title="Activez votre accès" subtitle="Vérifiez vos informations avant de définir votre mot de passe."/>

    <#if displayName?has_content || email?has_content>
      <div class="pl-identity">
        <span class="pl-avatar" aria-hidden="true">${initials}</span>
        <div class="pl-identity-text">
          <p class="pl-identity-name">${displayName?has_content?then(displayName, email)}</p>
          <#if displayName?has_content && email?has_content><p class="pl-identity-mail">${email}</p></#if>
        </div>
      </div>
    </#if>

    <@pl.globalMessage skipErrors=true ignore=[msg("updateProfileMessage")]/>

    <form id="kc-update-profile-form" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
      <div class="pl-fields">
        <#if profile?? && profile.attributes??>
          <#list profile.attributes as a>
            <#assign err = "">
            <#if messagesPerField.existsError(a.name)><#assign err = kcSanitize(messagesPerField.get(a.name))?no_esc></#if>
            <@pl.field id=a.name name=a.name label=advancedMsg(a.displayName!a.name)
                type=(a.name == "email")?then("email", "text") value=a.value!""
                autocomplete=(a.autocomplete)!"off" readonly=a.readOnly error=err
                validate=a.required?then((a.name == "email")?then("required email", "required"), (a.name == "email")?then("email", ""))/>
          </#list>
        <#elseif user??>
          <#list ["username", "email", "firstName", "lastName"] as f>
            <#if f != "username" || user.editUsernameAllowed>
              <#assign err = "">
              <#if messagesPerField.existsError(f)><#assign err = kcSanitize(messagesPerField.get(f))?no_esc></#if>
              <@pl.field id=f name=f label=msg(f) type=(f == "email")?then("email", "text") value=(user[f])!""
                  readonly=(f == "username" || f == "email") error=err
                  autocomplete=(f == "firstName")?then("given-name", (f == "lastName")?then("family-name", "off"))
                  validate=(f == "firstName" || f == "lastName")?then("required", "")/>
            </#if>
          </#list>
        </#if>
      </div>

      <@pl.submit label="Continuer" iconName="shield-check"/>
      <#if isAppInitiatedAction??>
        <@pl.submit label="Annuler" variant="outline" name="cancel-aia" value="true" extraClass="" formnovalidate=true/>
      </#if>
    </form>

    <@pl.note>En continuant, vous confirmez être bien la personne invitée par votre administrateur.</@pl.note>
  </div>
</#if>
</@layout.registrationLayout>
