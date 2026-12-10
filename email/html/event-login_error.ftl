<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#cc272e" category="SÉCURITÉ DU COMPTE">

  <!-- Alert banner -->
  <tr>
    <td style="background-color:#fae9ea;border-left:3px solid #cc272e;padding:12px 24px;">
      <p style="margin:0;font-size:13px;color:#cc272e;font-weight:600;font-family:Geist,Arial,Helvetica,sans-serif;">✕&nbsp; [ALERTE] Activité suspecte détectée sur votre compte</p>
    </td>
  </tr>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 28px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">Nous avons détecté plusieurs tentatives de connexion échouées sur votre compte Pilotis SGP. Si vous êtes à l'origine de ces tentatives, vous pouvez ignorer cet email.</p>

      <!-- Info table -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#eef0f6;border-radius:14px;margin:0 0 20px;overflow:hidden;border:1px solid #dbdee6;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Dernière tentative</td>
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

      <!-- Red warning box -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
        <tr>
          <td style="background-color:#fae9ea;border-left:3px solid #cc272e;border-radius:0 8px 8px 0;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#cc272e;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">Si vous ne reconnaissez pas cette activité, votre compte est peut-être ciblé. <strong>Modifiez votre mot de passe immédiatement.</strong></p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#5e636f;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">Si vous pensez que votre compte a été compromis, contactez immédiatement votre administrateur Pilotis SGP.</p>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
