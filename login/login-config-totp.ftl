<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Écran « Configurez votre second facteur » (maquette : /authentification/configuration-totp).
  Action requise CONFIGURE_TOTP de Keycloak : le QR code et la clé sont ceux
  générés par le serveur (totp.totpSecretQrCode / totp.totpSecretEncoded).
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Activation de la double authentification
<#elseif section = "form">
  <#assign digits = 6>
  <#if totp.policy?? && totp.policy.digits??><#assign digits = totp.policy.digits></#if>
  <#assign totpError = "">
  <#if messagesPerField.existsError('totp')><#assign totpError = kcSanitize(messagesPerField.get('totp'))?no_esc></#if>
  <#assign labelError = "">
  <#if messagesPerField.existsError('userLabel')><#assign labelError = kcSanitize(messagesPerField.get('userLabel'))?no_esc></#if>

  <div class="pl-stack">
    <@pl.heading title="Configurez votre second facteur" subtitle="Pour protéger votre compte, un code à usage unique est demandé à chaque connexion."/>
    <@pl.globalMessage skipErrors=(totpError?has_content || labelError?has_content) ignore=[msg("configureTotpMessage")]/>

    <form id="kc-totp-settings-form" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
      <ol class="pl-steps">
        <li class="pl-step pl-step-qr">
          <p class="pl-step-title"><span>1. </span>Installez une application d'authentification sur votre téléphone, puis scannez ce code.</p>
          <div class="pl-qr">
            <img id="kc-totp-secret-qr-code" src="data:image/png;base64, ${totp.totpSecretQrCode}" alt="QR code à scanner avec votre application d'authentification" width="160" height="160">
          </div>
        </li>
        <li class="pl-step">
          <p class="pl-step-title"><span>2. </span>Vous ne pouvez pas scanner ? Saisissez cette clé à la main.</p>
          <div class="pl-secret">
            <code id="kc-totp-secret-key">${totp.totpSecretEncoded}</code>
            <button type="button" class="pl-btn pl-btn-outline pl-btn-sm" data-pl-copy="${totp.totpSecretEncoded}"><@pl.icon "copy"/>Copier</button>
          </div>
        </li>
        <li class="pl-step">
          <p class="pl-step-title"><span>3. </span>Saisissez le code à ${digits} chiffres affiché pour confirmer.</p>
          <@pl.otp id="totp" name="totp" length=digits label="" error=totpError/>
        </li>
      </ol>

      <#if labelError?has_content>
        <@pl.field id="userLabel" name="userLabel" label="Nom de l'appareil" value=(totp.userLabel)!'' placeholder="Téléphone professionnel"
            error=labelError validate="required" messages={"required": "Donnez un nom à cet appareil."}/>
      </#if>

      <input type="hidden" id="totpSecret" name="totpSecret" value="${totp.totpSecret}"/>
      <#if mode??><input type="hidden" id="mode" name="mode" value="${mode}"/></#if>

      <@pl.submit label="Terminer l'activation" id="saveTOTPBtn"/>
      <#if isAppInitiatedAction??>
        <@pl.submit label="Annuler" variant="outline" name="cancel-aia" value="true" extraClass="" formnovalidate=true id="cancelTOTPBtn"/>
      </#if>
    </form>
  </div>
</#if>
</@layout.registrationLayout>
