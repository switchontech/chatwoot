# Rejects email/password sign-in when DISABLE_PASSWORD_LOGIN is set.
# SSO token sign-in (Google OAuth) and MFA verification still go through.
module PasswordLoginGuard
  def create
    return super unless ChatwootApp.password_login_disabled?
    return super if params[:sso_auth_token].present? || params[:mfa_token].present?

    render_error(:unauthorized, I18n.t('messages.password_login_disabled'))
  end
end
