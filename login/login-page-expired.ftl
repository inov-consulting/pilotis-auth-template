<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Cette page a expiré » (maquette : /authentification/page-expiree).
  Keycloak l'affiche quand une étape de connexion est restée ouverte trop longtemps
  ou a été rejouée (bouton retour du navigateur, double onglet…).
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Page expirée
<#elseif section = "form">
  <@pl.stateCard icon="hourglass" title="Cette page a expiré"
      description="Votre tentative de connexion est restée ouverte trop longtemps. Recommencez, cela ne prend qu'un instant.">
    <div class="pl-actions">
      <@pl.linkButton href=url.loginRestartFlowUrl label="Recommencer la connexion" id="loginRestartLink"/>
      <@pl.linkButton href=url.loginAction label="Reprendre là où j'en étais" variant="outline" id="loginContinueLink"/>
    </div>
  </@pl.stateCard>
</#if>
</@layout.registrationLayout>
