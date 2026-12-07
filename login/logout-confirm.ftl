<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Voulez-vous vous déconnecter ? » (maquette : /authentification/deconnexion).
  Confirmation de déconnexion de Keycloak (endpoint end_session sans id_token_hint).
  Après confirmation, Keycloak redirige vers l'application ou affiche info.ftl
  avec successLogout → écran « Vous avez été déconnecté ».
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Déconnexion
<#elseif section = "form">
  <#assign stayHref = "">
  <#if client?? && client.baseUrl?has_content>
    <#assign stayHref = client.baseUrl>
  <#elseif properties.appUrl?has_content>
    <#assign stayHref = properties.appUrl>
  </#if>

  <@pl.stateCard icon="log-out" title="Voulez-vous vous déconnecter ?"
      description="Vous serez déconnecté de toutes les applications Pilotis ouvertes avec ce compte.">
    <form class="pl-actions" action="${url.logoutConfirmAction}" method="post" data-pl-form>
      <input type="hidden" name="session_code" value="${logoutConfirm.code}"/>
      <@pl.submit label="Se déconnecter" name="confirmLogout" value="doYes" id="kc-logout" extraClass=""/>
      <#if !logoutConfirm.skipLink && stayHref?has_content>
        <@pl.linkButton href=stayHref label="Rester connecté" variant="outline"/>
      </#if>
    </form>
  </@pl.stateCard>
</#if>
</@layout.registrationLayout>
