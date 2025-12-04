class SessionsController < ApplicationController
  def omniauth
    auth = request.env['omniauth.auth']

    @user = User.find_or_create_from_omniauth(auth)

    if @user.persisted?
      session[:user_id] = @user.id
      redirect_to dashboard_path, notice: "Zalogowano i uzyskano dostęp do Kalendarza Google!"
    else
      redirect_to root_path, alert: "Wystąpił błąd autoryzacji."
    end
  end
end
