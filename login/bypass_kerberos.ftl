<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Kerberos non configuré (hors maquette). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Kerberos non configuré
<#elseif section = "form">
  <@pl.stateCard icon="info" title="Kerberos n'est pas configuré" description=msg("bypassKerberosDetail")>
    <form class="pl-actions" action="${url.loginAction}" method="post" data-pl-form>
      <@pl.submit label="Continuer" name="continue" id="kc-login" extraClass=""/>
      <#if client?? && client.baseUrl?has_content>
        <@pl.linkButton href=client.baseUrl label="Retour à l'application" variant="outline"/>
      </#if>
    </form>
  </@pl.stateCard>
</#if>
</@layout.registrationLayout>
