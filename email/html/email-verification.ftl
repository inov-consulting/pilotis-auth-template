<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#122d60" category=msg("plCatVerification")>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 28px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#0f172a;font-family:Saira,Arial,Helvetica,sans-serif;">${msg("plHello", user.firstName!'')}</p>
      <p style="margin:0 0 24px;font-size:14px;color:#465062;line-height:1.6;">${msg("plVerifyIntro")}</p>

      <!-- Verification code box -->
      <#if code??>
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#f1f5f9;border-radius:14px;padding:24px;text-align:center;border:1px solid #e2e8f0;">
            <p style="margin:0 0 10px;font-size:10px;color:#465062;text-transform:uppercase;letter-spacing:0.12em;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plVerifyCode")}</p>
            <p style="margin:0;font-size:38px;font-weight:700;color:#122d60;letter-spacing:0.3em;font-family:'Courier New',Courier,monospace;">${code}</p>
          </td>
        </tr>
      </table>
      </#if>

      <!-- Action button -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 16px;">
        <tr>
          <td align="center">
            <a href="${link}" style="display:inline-block;background-color:#1b45c4;color:#ffffff;text-decoration:none;font-size:14px;font-weight:600;padding:13px 32px;border-radius:14px;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plVerifyButton")}</a>
          </td>
        </tr>
      </table>

      <!-- Expiry warning -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#fbf4e6;border:1px solid #f2ddb2;border-radius:14px;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">⚠&nbsp; ${msg("plVerifyValidity", linkExpirationFormatter(linkExpiration))}</p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#465062;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plVerifyIgnore1")}<br/>${msg("plVerifyIgnore2")}</p>

      <p style="margin:0 0 4px;font-size:13px;color:#465062;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plRegards")}</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#0f172a;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plTeam")}</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
