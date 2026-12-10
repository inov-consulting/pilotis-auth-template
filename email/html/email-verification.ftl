<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#122d60" category="VÉRIFICATION DU COMPTE">

  <!-- Main content -->
  <tr>
    <td style="padding:32px 28px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">Pour finaliser votre inscription sur Pilotis SGP, nous devons vérifier que cette adresse email vous appartient.</p>

      <!-- Verification code box -->
      <#if code??>
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#eef0f6;border-radius:14px;padding:24px;text-align:center;border:1px solid #dbdee6;">
            <p style="margin:0 0 10px;font-size:10px;color:#5e636f;text-transform:uppercase;letter-spacing:0.12em;font-family:Geist,Arial,Helvetica,sans-serif;">CODE DE VÉRIFICATION</p>
            <p style="margin:0;font-size:38px;font-weight:700;color:#122d60;letter-spacing:0.3em;font-family:'Courier New',Courier,monospace;">${code}</p>
          </td>
        </tr>
      </table>
      </#if>

      <!-- Action button -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 16px;">
        <tr>
          <td align="center">
            <a href="${link}" style="display:inline-block;background-color:#464dbb;color:#ffffff;text-decoration:none;font-size:14px;font-weight:600;padding:13px 32px;border-radius:14px;font-family:Geist,Arial,Helvetica,sans-serif;">Vérifier mon adresse email</a>
          </td>
        </tr>
      </table>

      <!-- Expiry warning -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#fbf4e6;border:1px solid #f2ddb2;border-radius:14px;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">⚠&nbsp; Ce lien est valable 15 minutes. Passé ce délai, une nouvelle vérification sera nécessaire.</p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#5e636f;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">Vous n'avez pas créé de compte sur Pilotis SGP ?<br/>Ignorez cet email. Aucune action n'est requise.</p>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
