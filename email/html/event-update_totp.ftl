<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#cc272e" category=msg("plCatSecurity")>

  <!-- Success banner -->
  <tr>
    <td style="background-color:#e6f3ed;border-left:3px solid #00884b;padding:12px 24px;">
      <p style="margin:0;font-size:13px;color:#00884b;font-weight:600;font-family:Geist,Arial,Helvetica,sans-serif;">✓&nbsp; ${msg("plTotpEnabled")}</p>
    </td>
  </tr>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 32px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#0f172a;font-family:Saira,Arial,Helvetica,sans-serif;">${msg("plHello", user.firstName!'')}</p>
      <p style="margin:0 0 24px;font-size:14px;color:#465062;line-height:1.6;">${msg("plTotpEnabledIntro")}</p>

      <!-- Info table -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f1f5f9;border-radius:14px;margin:0 0 20px;overflow:hidden;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #e2e8f0;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#465062;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plEnabledOn")}</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#0f172a;font-family:Geist,Arial,Helvetica,sans-serif;"><#if event.date??>${event.date?datetime?string[msg("plDateTimePattern")]}</#if></td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td style="padding:12px 16px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#465062;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plIpAddress")}</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#0f172a;font-family:Geist,Arial,Helvetica,sans-serif;">${event.ipAddress!''}</td>
              </tr>
            </table>
          </td>
        </tr>
      </table>

      <!-- Orange warning: backup codes -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
        <tr>
          <td style="background-color:#fbf4e6;border-left:3px solid #d48e00;border-radius:0 6px 6px 0;padding:12px 16px;">
            <p style="margin:0 0 4px;font-size:13px;color:#2f1e02;font-weight:700;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plBackupCodes")}</p>
            <p style="margin:0;font-size:13px;color:#2f1e02;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plBackupCodesText")}</p>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 24px;font-size:12px;color:#465062;text-align:center;font-style:italic;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plTotpEnabledWarn1")}<br/>${msg("plTotpEnabledWarn2")}</p>

      <p style="margin:0 0 4px;font-size:13px;color:#465062;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plRegards")}</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#0f172a;font-family:Geist,Arial,Helvetica,sans-serif;">${msg("plTeam")}</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
