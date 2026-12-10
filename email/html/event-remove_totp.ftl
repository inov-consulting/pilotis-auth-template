<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#d48e00" category="SÉCURITÉ DU COMPTE">

  <!-- Warning banner -->
  <tr>
    <td style="background-color:#fbf4e6;border-left:3px solid #d48e00;padding:12px 24px;">
      <p style="margin:0;font-size:13px;color:#2f1e02;font-weight:600;font-family:Geist,Arial,Helvetica,sans-serif;">⚠&nbsp; [ATTENTION] Niveau de sécurité réduit — 2FA désactivée</p>
    </td>
  </tr>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 32px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">L'authentification à deux facteurs a été désactivée sur votre compte Pilotis SGP. Votre compte est désormais protégé uniquement par votre mot de passe.</p>

      <!-- Info table -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#eef0f6;border-radius:14px;margin:0 0 20px;overflow:hidden;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Désactivée le</td>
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

      <!-- Orange info box -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
        <tr>
          <td style="background-color:#fbf4e6;border-left:3px solid #d48e00;border-radius:0 6px 6px 0;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">Sans la double authentification, votre compte est plus vulnérable aux accès non autorisés. Nous vous recommandons de la réactiver dès que possible.</p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
