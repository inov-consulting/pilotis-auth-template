<#macro htmlEmailLayout accentColor="#122d60" category="GÉNÉRAL">
<#-- Les e-mails sont rédigés en français : dates et nombres formatés en français (« 10 décembre 2026 »). -->
<#setting locale="fr_FR">
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8" />
  <#-- Polices de l'authentification : Geist (texte) et Saira (titres), avec repli Arial.
       Keycloak sert ses ressources de thème sans en-tête CORS : une police hébergée
       par Keycloak serait refusée par les clients mail. Pour les charger (Apple Mail,
       iOS…), renseigner fontsCssUrl dans theme.properties avec une feuille servie en CORS,
       par ex. https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600&family=Saira:wght@600&display=swap
       Gmail et Outlook ignorent les polices web et affichent Arial dans tous les cas. -->
  <#if (properties.fontsCssUrl)?has_content>
  <link href="${properties.fontsCssUrl}" rel="stylesheet" type="text/css" />
  </#if>
</head>
<body style="margin:0;padding:0;background-color:#f5f6fb;font-family:Geist,Arial,Helvetica,sans-serif;-webkit-text-size-adjust:100%;mso-line-height-rule:exactly;">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#f5f6fb;">
  <tr>
    <td align="center" style="padding:32px 16px;">
      <table role="presentation" width="600" cellpadding="0" cellspacing="0" border="0" style="max-width:600px;width:100%;background-color:#ffffff;border:1px solid #dbdee6;border-radius:16px;overflow:hidden;box-shadow:0 2px 12px rgba(0,0,0,0.05);">

        <!-- Top accent stripe -->
        <tr>
          <td style="height:4px;background-color:${accentColor};font-size:0;line-height:0;">&nbsp;</td>
        </tr>

        <!-- Header: logo + category -->
        <tr>
          <td style="padding:20px 28px 16px;border-bottom:1px solid #eef0f6;">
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
                      <td style="vertical-align:middle;border-left:1px solid #dbdee6;padding-left:14px;">
                        <p style="margin:0;font-size:16px;line-height:1.2;font-weight:600;color:#122d60;letter-spacing:0.02em;font-family:Saira,Arial,Helvetica,sans-serif;">SGP</p>
                        <p style="margin:2px 0 0;font-size:9px;color:#5e636f;text-transform:uppercase;letter-spacing:0.1em;font-family:Geist,Arial,Helvetica,sans-serif;">${category}</p>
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
          <td style="background-color:#122d60;padding:22px 32px;text-align:center;">
            <p style="margin:0 0 3px;color:#ffffff;font-size:13px;font-weight:600;font-family:Saira,Arial,Helvetica,sans-serif;">Pilotis SGP</p>
            <p style="margin:0;color:rgba(255,255,255,0.55);font-size:11px;font-family:Geist,Arial,Helvetica,sans-serif;">Le pilotage réglementaire, sans zone d'ombre.</p>
            <#if (properties.privacyUrl)?has_content>
            <p style="margin:12px 0 0;font-size:11px;font-family:Geist,Arial,Helvetica,sans-serif;">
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
