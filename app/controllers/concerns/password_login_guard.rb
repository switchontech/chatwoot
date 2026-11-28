# Rejects email/password sign-in when DISABLE_PASSWORD_LOGIN is set.
# Only a validated SSO token (Google OAuth) gets through: process_sso_auth_token sets
# @resource solely for a valid token, so a bogus sso_auth_token cannot reach the password path.
module PasswordLoginGuard
  def create
    return super unless ChatwootApp.password_login_disabled?
    return super if sso_authentication_request?

    render_error(:unauthorized, I18n.t('messages.password_login_disabled'))
  end
end
