<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Liaison d'un compte existant à un fournisseur d'identité externe (hors maquette). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Liaison du compte
<#elseif section = "form">
  <@pl.stateCard icon="link" title="Ce compte existe déjà"
      description="Un compte Pilotis utilise déjà cette adresse. Vous pouvez le lier à " + idpDisplayName + " ou revoir vos informations.">
    <form class="pl-actions" action="${url.loginAction}" method="post" data-pl-form>
      <@pl.submit label="Lier mon compte" iconName="link" name="submitAction" value="linkAccount" id="linkAccount" extraClass=""/>
      <@pl.submit label="Revoir mes informations" variant="outline" name="submitAction" value="updateProfile" id="updateProfile" extraClass=""/>
    </form>
  </@pl.stateCard>
  <#if message?has_content><div style="margin-top:1.25rem"><@pl.globalMessage/></div></#if>
</#if>
</@layout.registrationLayout>
