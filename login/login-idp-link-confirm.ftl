<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Liaison d'un compte existant à un fournisseur d'identité externe (hors maquette). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  ${msg("plIdpLinkTitle")}
<#elseif section = "form">
  <@pl.stateCard icon="link" title=msg("plIdpExists")
      description=msg("plIdpDesc", idpDisplayName)>
    <form class="pl-actions" action="${url.loginAction}" method="post" data-pl-form>
      <@pl.submit label=msg("plLinkAccount") iconName="link" name="submitAction" value="linkAccount" id="linkAccount" extraClass=""/>
      <@pl.submit label=msg("plReviewDetails") variant="outline" name="submitAction" value="updateProfile" id="updateProfile" extraClass=""/>
    </form>
  </@pl.stateCard>
  <#if message?has_content><div style="margin-top:1.25rem"><@pl.globalMessage/></div></#if>
</#if>
</@layout.registrationLayout>
