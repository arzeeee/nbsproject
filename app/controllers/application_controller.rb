class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  before_action :set_locale

  helper_method :logged_in?

  def set_locale
    locale = params[:locale] || session[:locale] || I18n.default_locale
    if params[:locale].present?
      session[:locale] = params[:locale]
      redirect_back(fallback_location: root_path) and return
    end
    I18n.locale = locale.to_sym rescue I18n.default_locale
  end

  def logged_in?
    session[:authenticated] == true
  end

  def require_login
    unless logged_in?
      redirect_to login_path, alert: t('sessions.login_required')
    end
  end
end
