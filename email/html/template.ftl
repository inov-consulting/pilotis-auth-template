<#macro htmlEmailLayout accentColor="#0c1b33" category="GÉNÉRAL">
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
</head>
<body style="margin:0;padding:0;background-color:#f1f5f9;font-family:Arial,Helvetica,sans-serif;-webkit-text-size-adjust:100%;mso-line-height-rule:exactly;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f1f5f9;">
  <tr>
    <td align="center" style="padding:32px 16px;">
      <table role="presentation" width="600" cellpadding="0" cellspacing="0" border="0" style="max-width:600px;width:100%;background-color:#ffffff;border-radius:12px;overflow:hidden;box-shadow:0 2px 12px rgba(0,0,0,0.07);">

        <!-- Top accent stripe -->
        <tr>
          <td style="height:4px;background-color:${accentColor};font-size:0;line-height:0;">&nbsp;</td>
        </tr>

        <!-- Header: logo + category -->
        <tr>
          <td style="padding:20px 28px 16px;border-bottom:1px solid #f1f5f9;">
            <table role="presentation" cellpadding="0" cellspacing="0" border="0" width="100%">
              <tr>
                <td style="vertical-align:middle;">
                  <table role="presentation" cellpadding="0" cellspacing="0" border="0">
                    <tr>
                      <td style="vertical-align:middle;padding-right:14px;">
                        <#-- Logo officiel (identique au parcours d'authentification), en PNG servi par URL :
                             les clients mail bloquent le SVG et les images data:. -->
                        <#assign logoSrc = (properties.logoUrl)!''>
                        <#if !logoSrc?has_content><#assign logoSrc = ((url.resourcesUrl)!'') + "/images/pilotis-logo.png"></#if>
                        <img src="${logoSrc}" alt="Pilotis" width="92" height="36" style="height:36px;width:92px;display:block;border:0;outline:none;text-decoration:none;" />
                      </td>
                      <td style="vertical-align:middle;border-left:1px solid #e5e7eb;padding-left:14px;">
                        <p style="margin:0;font-size:9px;color:#9ca3af;text-transform:uppercase;letter-spacing:0.1em;font-family:Arial,Helvetica,sans-serif;">${category}</p>
                      </td>
                    </tr>
                  </table>
                </td>
              </tr>
            </table>
          </td>
        </tr>

        <!-- Child template rows -->
        <#nested>

        <!-- Footer -->
        <tr>
          <td style="background-color:#0c1b33;padding:22px 32px;text-align:center;">
            <p style="margin:0 0 3px;color:#ffffff;font-size:13px;font-weight:700;font-family:Arial,Helvetica,sans-serif;">Pilotis</p>
            <p style="margin:0;color:rgba(255,255,255,0.55);font-size:11px;font-family:Arial,Helvetica,sans-serif;">Le pilotage réglementaire, sans zone d'ombre.</p>
            <#if (properties.privacyUrl)?has_content>
            <p style="margin:12px 0 0;font-size:11px;font-family:Arial,Helvetica,sans-serif;">
              <a href="${properties.privacyUrl}" style="color:rgba(255,255,255,0.55);text-decoration:underline;">Politique de confidentialité</a>
            </p>
            </#if>
          </td>
        </tr>

      </table>
    </td>
  </tr>
</table>
</body>
</html>
</#macro>
