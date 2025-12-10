class UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user
  def show
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to user_path(@user.id), notice: t("controllers.users.notice.correct_update")
    else
      flash.now[:alert] = t("controllers.users.alerts.update_profile_error")
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = current_user
  end

  def user_params
    params.require(:user).permit(
      :name,
      :phone_number,
      :default_reminder_time
    )
  end
end
