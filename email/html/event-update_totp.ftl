<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#cc272e" category="SÉCURITÉ DU COMPTE">

  <!-- Success banner -->
  <tr>
    <td style="background-color:#e6f3ed;border-left:3px solid #00884b;padding:12px 24px;">
      <p style="margin:0;font-size:13px;color:#00884b;font-weight:600;font-family:Geist,Arial,Helvetica,sans-serif;">✓&nbsp; Authentification à deux facteurs activée</p>
    </td>
  </tr>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 32px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">L'authentification à deux facteurs (2FA) a été activée avec succès sur votre compte Pilotis SGP. Votre compte bénéficie désormais d'une protection renforcée.</p>

      <!-- Info table -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#eef0f6;border-radius:14px;margin:0 0 20px;overflow:hidden;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Activée le</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${event.date!''}</td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td style="padding:12px 16px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Adresse IP</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${event.ipAddress!''}</td>
              </tr>
            </table>
          </td>
        </tr>
      </table>

      <!-- Orange warning: backup codes -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
        <tr>
          <td style="background-color:#fbf4e6;border-left:3px solid #d48e00;border-radius:0 6px 6px 0;padding:12px 16px;">
            <p style="margin:0 0 4px;font-size:13px;color:#2f1e02;font-weight:700;font-family:Geist,Arial,Helvetica,sans-serif;">Conservez vos codes de secours</p>
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">Si vous perdez accès à votre application d'authentification, ces codes vous permettront de récupérer votre compte. Ils ne seront affichés qu'une seule fois.</p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#5e636f;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">Vous n'êtes pas à l'origine de cette activation ?<br/>Contactez immédiatement votre administrateur.</p>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
