<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Mot de passe oublié ? » (maquette : /authentification/mot-de-passe-oublie).
  Après envoi, Keycloak revient sur login.ftl avec le message emailSentMessage,
  rendu comme l'écran « Vérifiez votre boîte mail » de la maquette.
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Mot de passe oublié
<#elseif section = "form">
  <#assign emailError = "">
  <#if messagesPerField.existsError('username')>
    <#assign emailError = kcSanitize(messagesPerField.get('username'))?no_esc>
  <#elseif messagesPerField.existsError('email')>
    <#assign emailError = kcSanitize(messagesPerField.get('email'))?no_esc>
  </#if>
  <#assign emailOnly = realm.loginWithEmailAllowed && realm.registrationEmailAsUsername>

  <script>Pilotis.flow.clear();</script>

  <div class="pl-stack">
    <div>
      <@pl.backLink href=url.loginUrl/>
      <@pl.heading title="Mot de passe oublié ?" subtitle="Indiquez votre email professionnel, nous vous envoyons un lien pour en choisir un nouveau."/>
    </div>

    <@pl.globalMessage skipErrors=emailError?has_content/>

    <form id="kc-reset-password-form" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
      <#if realm.loginWithEmailAllowed>
        <@pl.field id="username" name="username" label="E-mail" type=emailOnly?then("email", "text")
            value=(auth.attemptedUsername)!'' iconName="mail" placeholder="prenom.nom@structure.cm"
            autocomplete=emailOnly?then("email", "username") autofocus=true error=emailError
            validate=emailOnly?then("required email", "required")
            messages={"required": "Saisissez votre adresse e-mail.", "email": "Saisissez une adresse e-mail valide (prenom.nom@structure.cm)."}/>
      <#else>
        <@pl.field id="username" name="username" label="Nom d'utilisateur" value=(auth.attemptedUsername)!''
            autocomplete="username" autofocus=true error=emailError
            validate="required" messages={"required": "Saisissez votre nom d'utilisateur."}/>
      </#if>

      <@pl.submit label="Envoyer le lien" iconName="send-horizontal"/>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
