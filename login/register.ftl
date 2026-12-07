<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Inscription libre : seulement atteignable si le realm l'autorise (l'accès Pilotis
  se fait normalement sur invitation). Hors maquette, mêmes composants que l'invitation.
  Compatible profil utilisateur déclaratif (Keycloak 24+) et ancien bean `register`.
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Créer un compte
<#elseif section = "form">
  <div class="pl-stack">
    <div>
      <@pl.backLink href=url.loginUrl/>
      <@pl.heading title="Créez votre compte" subtitle="Renseignez vos informations pour accéder à Pilotis."/>
    </div>
    <@pl.globalMessage skipErrors=true/>

    <form id="kc-register-form" class="pl-stack" action="${url.registrationAction}" method="post" data-pl-form>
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
        <#else>
          <#list ["firstName", "lastName", "email"] + realm.registrationEmailAsUsername?then([], ["username"]) as f>
            <#assign err = "">
            <#if messagesPerField.existsError(f)><#assign err = kcSanitize(messagesPerField.get(f))?no_esc></#if>
            <@pl.field id=f name=f label=msg(f) type=(f == "email")?then("email", "text") value=(register.formData[f])!""
                error=err validate=(f == "email")?then("required email", "required")/>
          </#list>
        </#if>

        <#assign needPassword = false>
        <#if passwordRequired??>
          <#if passwordRequired?is_boolean><#assign needPassword = passwordRequired><#else><#assign needPassword = true></#if>
        </#if>
        <#if needPassword>
          <#assign pwError = ""><#if messagesPerField.existsError('password')><#assign pwError = kcSanitize(messagesPerField.get('password'))?no_esc></#if>
          <#assign cfError = ""><#if messagesPerField.existsError('password-confirm')><#assign cfError = kcSanitize(messagesPerField.get('password-confirm'))?no_esc></#if>
          <@pl.password id="password" name="password" label="Mot de passe" autocomplete="new-password" error=pwError
              hint="8 caractères minimum, au moins une majuscule et un chiffre." validate="required policy"/>
          <@pl.password id="password-confirm" name="password-confirm" label="Confirmer le mot de passe" autocomplete="new-password"
              error=cfError validate="required match:password"/>
        </#if>
      </div>

      <#if recaptchaRequired?? && (recaptchaVisible!true)>
        <div class="g-recaptcha" data-size="compact" data-sitekey="${recaptchaSiteKey}" data-action="${recaptchaAction!''}"></div>
      </#if>

      <@pl.submit label="Créer mon compte" iconName="shield-check"/>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
