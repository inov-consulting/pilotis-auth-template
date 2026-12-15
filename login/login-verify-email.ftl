<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Action requise VERIFY_EMAIL (hors maquette, mêmes composants que les écrans d'information). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  ${msg("plEmailVerification")}
<#elseif section = "form">
  <#assign target = (user.email)!"">
  <@pl.stateCard icon="mail-check" tone="ok" title=msg("plEmailSentTitle")
      description=target?has_content?then(msg("plVerifyDesc", target), msg("plVerifyDescNoMail"))>
    <div class="pl-actions">
      <form action="${url.loginAction}" method="post" data-pl-form>
        <@pl.submit label=msg("plResendEmail") iconName="send-horizontal" variant="outline" extraClass=""/>
      </form>
      <@pl.linkButton href=url.loginRestartFlowUrl label=msg("plBackToLogin") variant="outline"/>
    </div>
  </@pl.stateCard>
  <#if message?has_content && message.type != "success"><div style="margin-top:1.25rem"><@pl.globalMessage/></div></#if>
</#if>
</@layout.registrationLayout>
