class Admin::SessionsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

  def new
  end

  def create
    recaptcha_token = params.dig("g-recaptcha-response-data", "admin_login")

    unless verify_recaptcha(
      action: "admin_login",
      minimum_score: 0.1,
      secret_key: Rails.application.credentials.dig(:recaptcha, :secret_key),
      response: recaptcha_token
    )
      redirect_to new_admin_session_path, alert: "Security verification failed. Please try again."
      return
    end

    if user = User.authenticate_by(params.permit(:email_address, :password))
      start_new_session_for user
      redirect_to admin_path
    else
      redirect_to new_admin_session_path, alert: "Try another email address or password."
    end
  end

  def destroy
    terminate_session
    redirect_to root_path, notice: "Successfully signed out."
  end
end
