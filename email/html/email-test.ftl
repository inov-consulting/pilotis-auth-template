<#import "template.ftl" as layout>
<@layout.htmlEmailLayout accentColor="#00884b" category=msg("plCatTest")>
  <!-- Content -->
  <tr>
    <td style="padding:32px 24px;color:#465062;font-size:14px;line-height:1.6;font-family:Geist,Arial,Helvetica,sans-serif;">
      <p style="margin:0 0 16px;">${msg("plSmtpOk")}</p>
      <p style="margin:0;">${msg("plSmtpConfigured")}</p>
    </td>
  </tr>
</@layout.htmlEmailLayout>
