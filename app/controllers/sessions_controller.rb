class SessionsController < ApplicationController
  def omniauth
    auth = request.env["omniauth.auth"]

    @user = User.find_or_create_from_omniauth(auth)

    if @user.persisted?
      session[:user_id] = @user.id
      redirect_to root_path, notice: t("controllers.sessions.notice.correct_login")
    else
      redirect_to root_path, alert: t("controllers.sessions.alerts.authenticate_error")
    end
  end

  def destroy
    session.delete(:user_id)

    redirect_to root_path, notice: t("controllers.sessions.notice.correct_logout")
  end
end
