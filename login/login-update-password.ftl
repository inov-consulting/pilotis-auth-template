<#import "template.ftl" as layout>
<#import "components/pilotis.ftl" as pl>
<#--
  Action requise UPDATE_PASSWORD de Keycloak, qui sert deux écrans de la maquette :
    • « Choisissez un nouveau mot de passe » (/authentification/nouveau-mot-de-passe)
      → après un lien « Mot de passe oublié » ;
    • « Activez votre accès » (/authentification/invitation)
      → première connexion d'un compte invité (e-mail « execute actions » envoyé par l'admin).

  Keycloak ne dit pas au template d'où vient l'utilisateur : l'écran de confirmation
  de l'invitation (info.ftl, affiché sur le lien d'action) mémorise le parcours dans
  sessionStorage, et resources/js/pilotis.js choisit la variante. Sans ce marqueur
  (JavaScript désactivé, autre onglet…) la variante « réinitialisation » est affichée :
  le formulaire envoyé à Keycloak est strictement le même dans les deux cas.
-->
<@layout.registrationLayout displayMessage=false; section>
<#if section = "title">
  Nouveau mot de passe
<#elseif section = "form">
  <#assign pwError = "">
  <#if messagesPerField.existsError('password')><#assign pwError = kcSanitize(messagesPerField.get('password'))?no_esc></#if>
  <#assign confirmError = "">
  <#if messagesPerField.existsError('password-confirm')><#assign confirmError = kcSanitize(messagesPerField.get('password-confirm'))?no_esc></#if>
  <#assign who = (username!'')?trim>
  <#assign initials = "">
  <#assign localPart = who?contains("@")?then(who?keep_before("@"), who)>
  <#list localPart?split("[._\\-\\s]+", "r") as part>
    <#if part?has_content && initials?length lt 2><#assign initials = initials + part[0]?upper_case></#if>
  </#list>

  <div class="pl-stack" data-pl-password>
    <div data-variant="reinitialisation" data-title="Nouveau mot de passe">
      <@pl.heading title="Choisissez un nouveau mot de passe" subtitle="Il remplacera immédiatement l'ancien pour tous vos accès Pilotis."/>
    </div>
    <div data-variant="invitation" data-title="Invitation" hidden>
      <@pl.heading title="Activez votre accès" subtitle="Votre administrateur vous a invité·e sur Pilotis. Définissez un mot de passe pour finaliser votre compte."/>
    </div>

    <#if who?has_content>
      <div class="pl-identity" data-only="invitation" hidden>
        <span class="pl-avatar" aria-hidden="true">${initials}</span>
        <div class="pl-identity-text">
          <p class="pl-identity-name">${who}</p>
        </div>
      </div>
    </#if>

    <@pl.globalMessage skipErrors=(pwError?has_content || confirmError?has_content) ignore=[msg("updatePasswordMessage"), msg("resetPasswordMessage")]/>

    <form id="kc-passwd-update-form" class="pl-stack" action="${url.loginAction}" method="post" data-pl-form>
      <#-- Champ caché lu par les gestionnaires de mots de passe pour associer le nouveau mot de passe au bon compte -->
      <input type="text" id="username" name="username" value="${who}" autocomplete="username" readonly hidden/>
      <#-- « Il remplacera immédiatement l'ancien pour tous vos accès » : les autres sessions sont fermées -->
      <input type="hidden" name="logout-sessions" value="on"/>

      <div class="pl-fields">
        <#assign newLabel><span data-only="reinitialisation">Nouveau mot de passe</span><span data-only="invitation" hidden>Mot de passe</span></#assign>
        <@pl.password id="password-new" name="password-new" label=newLabel autocomplete="new-password" autofocus=true
            error=pwError hint="8 caractères minimum, au moins une majuscule et un chiffre."
            validate="required policy" messages={"required": "Choisissez un mot de passe."}/>
        <@pl.password id="password-confirm" name="password-confirm" label="Confirmer le mot de passe" autocomplete="new-password"
            error=confirmError validate="required match:password-new"
            messages={"required": "Confirmez votre mot de passe.", "match": "Les mots de passe ne correspondent pas."}/>
      </div>

      <button type="submit" class="pl-btn pl-btn-primary pl-btn-submit" data-pl-submit id="kc-submit">
        <@pl.icon "loader-circle" "pl-i pl-spinner"/>
        <span class="pl-btn-ico" data-only="reinitialisation"><@pl.icon "key-round"/></span>
        <span class="pl-btn-ico" data-only="invitation" hidden><@pl.icon "shield-check"/></span>
        <span data-only="reinitialisation">Réinitialiser le mot de passe</span>
        <span data-only="invitation" hidden>Activer mon compte</span>
      </button>

      <#if isAppInitiatedAction??>
        <@pl.submit label="Annuler" variant="outline" name="cancel-aia" value="true" extraClass="" formnovalidate=true/>
      </#if>
    </form>

    <div data-only="invitation" hidden>
      <@pl.note>En activant votre compte, vous confirmez être bien la personne invitée par votre administrateur.</@pl.note>
    </div>
  </div>
  <script>Pilotis.resolvePasswordVariant();</script>
</#if>
</@layout.registrationLayout>
