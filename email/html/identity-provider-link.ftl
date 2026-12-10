<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#cc272e" category="SÉCURITÉ DU COMPTE">

  <!-- Success banner -->
  <tr>
    <td style="background-color:#e6f3ed;border-left:3px solid #00884b;padding:12px 24px;">
      <p style="margin:0;font-size:13px;color:#00884b;font-weight:600;font-family:Geist,Arial,Helvetica,sans-serif;">→&nbsp; Fournisseur d'identité lié avec succès</p>
    </td>
  </tr>

  <!-- Main content -->
  <tr>
    <td style="padding:32px 32px 28px;font-family:Geist,Arial,Helvetica,sans-serif;">

      <p style="margin:0 0 12px;font-size:22px;font-weight:600;letter-spacing:-0.02em;color:#101622;font-family:Saira,Arial,Helvetica,sans-serif;">Bonjour ${user.firstName!''},</p>
      <p style="margin:0 0 24px;font-size:14px;color:#5e636f;line-height:1.6;">Un fournisseur d'identité externe a été lié avec succès à votre compte Pilotis SGP. Vous pouvez désormais vous connecter en utilisant ce fournisseur.</p>

      <!-- Info table -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="background-color:#eef0f6;border-radius:14px;margin:0 0 20px;overflow:hidden;">
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Fournisseur</td>
                <td align="right">
                  <span style="display:inline-block;background-color:#fbf4e6;color:#d48e00;font-size:11px;font-weight:700;padding:3px 8px;border-radius:4px;text-transform:uppercase;font-family:Geist,Arial,Helvetica,sans-serif;letter-spacing:0.05em;">${identityProviderAlias!''}</span>
                </td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td style="padding:12px 16px;border-bottom:1px solid #dbdee6;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Compte lié</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${identityProviderContext.username!user.email!''}</td>
              </tr>
            </table>
          </td>
        </tr>
        <tr>
          <td style="padding:12px 16px;">
            <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0">
              <tr>
                <td style="font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Adresse email</td>
                <td align="right" style="font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">${user.email!''}</td>
              </tr>
            </table>
          </td>
        </tr>
      </table>

      <!-- Green info box -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 12px;">
        <tr>
          <td style="background-color:#e6f3ed;border-left:3px solid #00884b;border-radius:0 6px 6px 0;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#00884b;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">Vous pouvez vous connecter à Pilotis SGP avec votre compte ${identityProviderAlias!''} sans saisir votre mot de passe manuellement.</p>
          </td>
        </tr>
      </table>

      <!-- Red warning box -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 20px;">
        <tr>
          <td style="background-color:#fae9ea;border-left:3px solid #cc272e;border-radius:0 6px 6px 0;padding:12px 16px;">
            <p style="margin:0;font-size:13px;color:#cc272e;line-height:1.5;font-family:Geist,Arial,Helvetica,sans-serif;">Vous n'êtes pas à l'origine de cette liaison ? Dissociez immédiatement ce fournisseur depuis vos paramètres de sécurité.</p>
          </td>
        </tr>
      </table>

      <!-- Action button -->
      <table role="presentation" width="100%" cellpadding="0" cellspacing="0" border="0" style="margin:0 0 28px;">
        <tr>
          <td align="center">
            <a href="${link}" style="display:inline-block;background-color:#464dbb;color:#ffffff;text-decoration:none;font-size:14px;font-weight:600;padding:13px 32px;border-radius:14px;font-family:Geist,Arial,Helvetica,sans-serif;">Gérer mes fournisseurs d'identité</a>
          </td>
        </tr>
      </table>

      <p style="margin:0 0 4px;font-size:13px;color:#5e636f;font-family:Geist,Arial,Helvetica,sans-serif;">Cordialement,</p>
      <p style="margin:0;font-size:13px;font-weight:700;color:#101622;font-family:Geist,Arial,Helvetica,sans-serif;">L'équipe Pilotis SGP</p>
    </td>
  </tr>

</@layout.htmlEmailLayout>
