<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Action requise TERMS_AND_CONDITIONS (hors maquette). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  ${msg("termsTitle")}
<#elseif section = "form">
  <div class="pl-stack">
    <@pl.heading title=msg("termsTitle") subtitle=msg("termsIntro")/>
    <div id="kc-terms-text" class="pl-scroll" tabindex="0"><#if msg("termsTextHtml") != "termsTextHtml">${kcSanitize(msg("termsTextHtml"))?no_esc}<#else>${kcSanitize(msg("termsText"))?no_esc}</#if></div>
    <form action="${url.loginAction}" method="post" class="pl-actions" data-pl-form>
      <@pl.submit label=msg("doAccept") name="accept" id="kc-accept" extraClass=""/>
      <@pl.submit label=msg("plDeny") variant="outline" name="cancel" id="kc-decline" extraClass="" formnovalidate=true/>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
