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
  <#if isInvitationConfirm>Invitation<#elseif isEmailSent>E-mail envoyé<#elseif isPasswordUpdated>Mot de passe mis à jour<#elseif isLoggedOut>Déconnexion<#else>Information</#if>
<#elseif section = "form">

  <#if isInvitationConfirm>
    <#-- Mémorise le parcours pour que l'écran « mot de passe » suivant s'affiche en mode invitation -->
    <script>(function(){var t=Pilotis.actionToken();if(!t||t.type==='execute-actions')Pilotis.flow.set('invitation');})();</script>
    <div class="pl-stack">
      <@pl.heading title="Activez votre accès" subtitle="Votre administrateur vous a invité·e sur Pilotis. Quelques étapes suffisent pour finaliser votre compte."/>
      <ul class="pl-state-list" style="max-width:none;margin:0">
        <#list requiredActions as a>
          <li><@pl.icon "circle-check"/>
            <#switch a>
              <#case "UPDATE_PASSWORD">Définir votre mot de passe<#break>
              <#case "CONFIGURE_TOTP">Activer la double authentification<#break>
              <#case "UPDATE_PROFILE">Vérifier vos informations<#break>
              <#case "VERIFY_EMAIL">Confirmer votre adresse e-mail<#break>
              <#case "TERMS_AND_CONDITIONS">Accepter les conditions d'utilisation<#break>
              <#case "webauthn-register">Enregistrer une clé de sécurité<#break>
              <#default>${msg("requiredAction.${a}")}
            </#switch>
          </li>
        </#list>
      </ul>
      <@pl.linkButton href=actionUri label="Commencer" iconName="shield-check" id="kc-proceed"/>
      <@pl.note>En continuant, vous confirmez être bien la personne invitée par votre administrateur.</@pl.note>
    </div>

  <#elseif isEmailSent>
    <@pl.stateCard icon="mail-check" tone="ok" title="Vérifiez votre boîte mail"
        description="Si un compte Pilotis existe pour cette adresse, un lien vient d'y être envoyé.">
      <#if !skipLink??><@pl.linkButton href=url.loginUrl label="Retour à la connexion" variant="outline"/></#if>
    </@pl.stateCard>

  <#elseif isPasswordUpdated>
    <div data-pl-info>
      <@pl.stateCard icon="circle-check" tone="ok" title="Mot de passe mis à jour" variant="mot-de-passe"
          description="Vous pouvez maintenant vous connecter avec votre nouveau mot de passe.">
        <#if !skipLink??><@pl.linkButton href=backHref label="Retour à la connexion" variant="outline"/></#if>
      </@pl.stateCard>
      <@pl.stateCard icon="circle-check" tone="ok" title="Votre accès est activé" variant="invitation" hidden=true
          description="Votre compte Pilotis est prêt. Vous pouvez maintenant vous connecter avec votre email et votre mot de passe.">
        <#if !skipLink??><@pl.linkButton href=backHref label="Aller à la connexion"/></#if>
      </@pl.stateCard>
    </div>
    <script>(function(){if(Pilotis.flow.get()==='invitation'){Pilotis.showVariant(document.querySelector('[data-pl-info]'),'invitation');}Pilotis.flow.clear();})();</script>

  <#elseif isLoggedOut>
    <@pl.stateCard icon="shield-check" tone="ok" title="Vous avez été déconnecté"
        description="Votre session est fermée. Vous pouvez quitter cette page ou vous reconnecter.">
      <@pl.linkButton href=backHref label="Se reconnecter"/>
    </@pl.stateCard>

  <#else>
    <#assign title = "Information">
    <#if messageHeader?has_content><#assign title = messageHeader></#if>
    <@pl.stateCard icon=isSuccess?then("circle-check", "info") tone=isSuccess?then("ok", "neutral") title=title
        description=kcSanitize(s)?no_esc>
      <#if !skipLink??>
        <#if pageRedirectUri?has_content>
          <@pl.linkButton href=pageRedirectUri label="Retour à l'application" variant="outline"/>
        <#elseif actionUri?has_content>
          <@pl.linkButton href=actionUri label="Continuer"/>
        <#elseif client?? && client.baseUrl?has_content>
          <@pl.linkButton href=client.baseUrl label="Retour à l'application" variant="outline"/>
        <#else>
          <@pl.linkButton href=url.loginUrl label="Retour à la connexion" variant="outline"/>
        </#if>
      </#if>
    </@pl.stateCard>
  </#if>
</#if>
</@layout.registrationLayout>
