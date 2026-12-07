<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Consentement OAuth (hors maquette). -->
<@layout.registrationLayout bodyClass="oauth" displayMessage=false; section>
<#if section = "title">
  Autorisation
<#elseif section = "form">
  <div class="pl-stack">
    <@pl.heading title="Autoriser l'accès" subtitle="« " + client.name?has_content?then(advancedMsg(client.name), client.clientId) + " » souhaite accéder aux informations suivantes."/>
    <ul class="pl-state-list" style="max-width:none;margin:0">
      <#if oauth.clientScopesRequested??>
        <#list oauth.clientScopesRequested as scope>
          <li><@pl.icon "circle-check"/>${advancedMsg(scope.consentScreenText)}<#if scope.dynamicScopeParameter??> : ${scope.dynamicScopeParameter}</#if></li>
        </#list>
      </#if>
    </ul>
    <form action="${url.oauthAction}" method="post" class="pl-actions" data-pl-form>
      <input type="hidden" name="code" value="${oauth.code}">
      <@pl.submit label="Autoriser" name="accept" id="kc-login" extraClass=""/>
      <@pl.submit label="Refuser" variant="outline" name="cancel" id="kc-cancel" extraClass="" formnovalidate=true/>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
