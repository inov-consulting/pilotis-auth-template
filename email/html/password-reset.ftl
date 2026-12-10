<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#122d60" category="SÉCURITÉ DU COMPTE">

  <!-- Main content -->
  <tr>
    <td style="padding:32px 28px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">Nous avons reçu une demande de réinitialisation du mot de passe de votre compte Pilotis SGP. Cliquez sur le bouton ci-dessous pour choisir un nouveau mot de passe.</p>

      <!-- Action button -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 16px;">
        <tr>
          <td align="center">
            <a href="${link}" style="display:inline-block;background-color:#464dbb;color:#ffffff;text-decoration:none;font-size:14px;font-weight:600;padding:13px 32px;border-radius:14px;font-family:Geist,Arial,Helvetica,sans-serif;">Réinitialiser mon mot de passe</a>
          </td>
        </tr>
      </table>

      <!-- Expiry warning -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#fbf4e6;border:1px solid #f2ddb2;border-radius:14px;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">⚠&nbsp; Ce lien est valable ${linkExpirationFormatter(linkExpiration)!'1 heure'}. Passé ce délai, vous devrez effectuer une nouvelle demande.</p>
          </td>
        </tr>
      </table>

      <!-- Request details -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#eef0f6;border-radius:14px;margin:0 0 20px;overflow:hidden;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Demandé le</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${.now?string["dd MMMM yyyy 'à' HH'h'mm"]}</td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td style="padding:12px 16px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Compte</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${user.email!''}</td>
              </tr>
            </table>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#5e636f;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">Vous n'êtes pas à l'origine de cette demande ?<br/>Ignorez cet email. Votre mot de passe actuel reste inchangé.</p>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
