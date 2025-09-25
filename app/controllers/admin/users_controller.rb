class Admin::UsersController < ApplicationController
  include Pundit
  before_action :require_authentication
  before_action :set_managed_user, only: [:edit, :update, :destroy]

  def index
    authorize User
    @users = User.all
  end

  def edit
    authorize User
  end

  def update
    authorize User
    if @managed_user.update(user_params)
      redirect_to admin_users_path, notice: "User updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    authorize User
    begin
      @managed_user.destroy
      redirect_to admin_users_path, notice: "User deleted."
    rescue ActiveRecord::InvalidForeignKey
      redirect_to admin_users_path, alert: "Cannot delete user: user still has books rented."
    end
  end

  private

  def set_managed_user
    @managed_user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:email_address, :first_name, :last_name, :admin)
  end

  def require_admin
    redirect_to root_path, alert: "Not authorized" unless current_user&.admin?
  end
end
