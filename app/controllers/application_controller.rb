class ApplicationController < ActionController::Base
  include Authentication
  include SeoHelper
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  # allow_browser versions: :modern

  before_action :set_locale
  before_action :require_authentication
  before_action :redirect_old_domain

  rescue_from ActionController::InvalidAuthenticityToken do
    flash[:alert] = "Ошибка безопасности. Обновите страницу и попробуйте снова."
    redirect_back(fallback_location: root_path)
  end

  private

  def redirect_old_domain
    if request.host.include?("excursionsdominicana.com") || request.host.include?("caribbeanfairytale.com")
      redirect_to "https://sunnydr.com#{request.fullpath}", status: :moved_permanently, allow_other_host: true
    end
  end

  def set_locale
    I18n.locale = params[:locale] || cookies[:locale] || browser_locale || I18n.default_locale
    cookies.permanent[:locale] = I18n.locale
  end

  def browser_locale
    accept_language = request.env["HTTP_ACCEPT_LANGUAGE"]
    return nil unless accept_language

    locale = accept_language.split(",").first&.split("-")&.first&.to_sym
    I18n.available_locales.include?(locale) ? locale : nil
  end

  def default_url_options
    { locale: I18n.locale }
  end
end
