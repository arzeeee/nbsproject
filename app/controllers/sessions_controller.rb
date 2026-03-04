class SessionsController < ApplicationController
  DASHBOARD_PASSWORD = "scene2024"

  def new
    redirect_to root_path if logged_in?
  end

  def create
    if params[:password] == DASHBOARD_PASSWORD
      session[:authenticated] = true
      session[:remember] = params[:remember_me] == "1"
      redirect_to root_path, notice: t('sessions.login_success')
    else
      flash.now[:alert] = t('sessions.invalid_password')
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    session[:authenticated] = nil
    redirect_to root_path, notice: t('sessions.logout_success')
  end
end
