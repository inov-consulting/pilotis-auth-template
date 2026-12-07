<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Page d'erreur générique de Keycloak (maquette : /authentification/erreur), qui
  reçoit aussi les erreurs des liens envoyés par e-mail. Variantes de la maquette :
    erreur                         → « Une erreur est survenue »
    erreur?etat=verrouille         → « Accès temporairement bloqué »
    connexion?etat=desactive       → « Votre accès a été désactivé »
    nouveau-mot-de-passe?etat=expire → « Ce lien n'est plus valide »
    invitation?etat=expire         → « Ce lien d'invitation a expiré »
    invitation?etat=utilise        → « Ce compte est déjà activé »
    invitation?etat=revoque        → « Cette invitation a été annulée »
    information?type=lien-demande  → « Demande transmise »

  Keycloak renvoie le même message pour un lien d'invitation expiré ou déjà utilisé :
  la variante côté serveur est un choix par défaut, affiné par pilotis.js qui lit
  le type et l'échéance du jeton présent dans l'URL du lien (Pilotis.resolveErrorVariant).
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Erreur
<#elseif section = "form">
  <#assign s = message?has_content?then(message.summary, "")>
  <#assign kind = "other">
  <#if s?has_content>
    <#if s == msg("expiredActionMessage") || s == msg("expiredActionTokenNoSessionMessage") || s == msg("expiredActionTokenSessionExistsMessage") || s == msg("expiredCodeMessage")>
      <#assign kind = "expired">
    <#elseif s == msg("invalidCodeMessage") || s == msg("staleCodeMessage") || s == msg("invalidTokenRequiredActions")>
      <#assign kind = "invalid">
    <#elseif s == msg("accountDisabledMessage")>
      <#assign kind = "disabled">
    <#elseif s == msg("invalidUserMessage")>
      <#assign kind = "invalid-user">
    <#elseif s == msg("accountTemporarilyDisabledMessage") || s == msg("accountPermanentlyDisabledMessage")>
      <#assign kind = "locked">
    </#if>
  </#if>
  <#assign initial = "erreur">
  <#if kind == "locked"><#assign initial = "verrouille">
  <#elseif kind == "disabled"><#assign initial = "desactive">
  <#elseif kind == "expired" || kind == "invalid"><#assign initial = "lien-expire">
  </#if>

  <#assign backHref = url.loginUrl>
  <#if client?? && client.baseUrl?has_content>
    <#assign backHref = client.baseUrl>
  <#elseif properties.appUrl?has_content>
    <#assign backHref = properties.appUrl>
  </#if>
  <#assign showBack = !skipLink??>

  <div data-pl-error data-kind="${kind}">
    <@pl.stateCard variant="erreur" hidden=(initial != "erreur") icon="triangle-alert" tone="critical" title="Une erreur est survenue"
        description="Nous n'avons pas pu terminer cette opération. Réessayez, et si le problème persiste, contactez votre administrateur."
        detail=(kind == "other" && s?has_content)?then(kcSanitize(s)?no_esc, "")>
      <#if showBack><@pl.linkButton href=backHref label="Retour à la connexion" id="backToApplication"/></#if>
    </@pl.stateCard>

    <@pl.stateCard variant="verrouille" hidden=(initial != "verrouille") icon="lock-keyhole" tone="critical" title="Accès temporairement bloqué"
        description="Trop de tentatives de connexion ont échoué. Par sécurité, l'accès à ce compte est suspendu. Réessayez plus tard ou contactez votre administrateur.">
      <#if showBack><@pl.linkButton href=backHref label="Retour à la connexion" variant="outline"/></#if>
    </@pl.stateCard>

    <@pl.stateCard variant="desactive" hidden=(initial != "desactive") icon="shield-off" tone="critical" title="Votre accès a été désactivé"
        description="Un administrateur a désactivé ce compte. Rapprochez-vous de votre super admin pour le réactiver.">
      <#if showBack><@pl.linkButton href=backHref label="Retour à la connexion" variant="outline"/></#if>
    </@pl.stateCard>

    <@pl.stateCard variant="lien-expire" hidden=(initial != "lien-expire") icon="triangle-alert" tone="critical" title="Ce lien n'est plus valide"
        description="Ce lien de réinitialisation a expiré ou a déjà été utilisé. Demandez-en un nouveau depuis l'écran de connexion."/>

    <@pl.stateCard variant="invitation-expire" hidden=true icon="clock" title="Ce lien d'invitation a expiré"
        description="Les liens d'invitation sont valables 72 heures. Demandez à votre administrateur de vous en envoyer un nouveau.">
      <#if properties.invitationRenewalUrl?has_content>
        <div class="pl-actions">
          <div data-pl-renew-error hidden><@pl.alert text="La demande n'a pas pu être transmise. Réessayez dans un instant ou contactez directement votre administrateur."/></div>
          <button type="button" class="pl-btn pl-btn-outline" data-pl-renew="${properties.invitationRenewalUrl}">
            <@pl.icon "loader-circle" "pl-i pl-spinner"/>Demander un nouveau lien
          </button>
        </div>
      </#if>
    </@pl.stateCard>

    <@pl.stateCard variant="invitation-utilise" hidden=true icon="user-check" title="Ce compte est déjà activé"
        description="Cette invitation a déjà été utilisée. Connectez-vous avec l'email et le mot de passe que vous avez définis.">
      <@pl.linkButton href=backHref label="Aller à la connexion"/>
    </@pl.stateCard>

    <@pl.stateCard variant="invitation-revoque" hidden=true icon="ban" tone="critical" title="Cette invitation a été annulée"
        description="Votre administrateur a révoqué cette invitation avant son activation. Rapprochez-vous de lui si c'est inattendu."/>

    <@pl.stateCard variant="lien-demande" hidden=true icon="send-horizontal" tone="ok" title="Demande transmise"
        description="Votre administrateur a été prévenu. Dès qu'il aura renvoyé votre invitation, vous recevrez un nouvel e-mail avec un lien valable 72 heures.">
      <@pl.linkButton href=backHref label="Retour à la connexion" variant="outline"/>
    </@pl.stateCard>
  </div>
  <script>Pilotis.resolveErrorVariant();</script>
</#if>
</@layout.registrationLayout>
