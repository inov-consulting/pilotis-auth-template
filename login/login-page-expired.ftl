<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Cette page a expiré » (maquette : /authentification/page-expiree).
  Keycloak l'affiche quand une étape de connexion est restée ouverte trop longtemps
  ou a été rejouée (bouton retour du navigateur, double onglet…).
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  ${msg("plPageExpired")}
<#elseif section = "form">
  <@pl.stateCard icon="hourglass" title=msg("plPageExpiredTitle")
      description=msg("plPageExpiredDesc")>
    <div class="pl-actions">
      <@pl.linkButton href=url.loginRestartFlowUrl label=msg("plRestartLogin") id="loginRestartLink"/>
      <@pl.linkButton href=url.loginAction label=msg("plResumeLogin") variant="outline" id="loginContinueLink"/>
    </div>
  </@pl.stateCard>
</#if>
</@layout.registrationLayout>
