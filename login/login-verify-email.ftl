<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#-- Action requise VERIFY_EMAIL (hors maquette, mêmes composants que les écrans d'information). -->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Vérification de l'e-mail
<#elseif section = "form">
  <#assign target = (user.email)!"">
  <@pl.stateCard icon="mail-check" tone="ok" title="Vérifiez votre boîte mail"
      description=target?has_content?then("Un lien de confirmation a été envoyé à " + target + ". Ouvrez-le pour activer votre compte.", "Un lien de confirmation vient de vous être envoyé. Ouvrez-le pour activer votre compte.")>
    <div class="pl-actions">
      <form action="${url.loginAction}" method="post" data-pl-form>
        <@pl.submit label="Renvoyer l'e-mail" iconName="send-horizontal" variant="outline" extraClass=""/>
      </form>
      <@pl.linkButton href=url.loginRestartFlowUrl label="Retour à la connexion" variant="outline"/>
    </div>
  </@pl.stateCard>
  <#if message?has_content && message.type != "success"><div style="margin-top:1.25rem"><@pl.globalMessage/></div></#if>
</#if>
</@layout.registrationLayout>
