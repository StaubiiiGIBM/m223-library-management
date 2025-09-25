class RegistrationsController < ApplicationController
  skip_before_action :require_authentication

  def new
    @user = User.new
  end

  def create
    password = params[:user][:password] if params[:user]
    if password.nil? || password.length < 12
      flash.now[:alert] = "Password must be at least 12 characters long."
      @user = User.new(user_params)
      render :new, status: :unprocessable_entity
      return
    end
    @user = User.new(user_params)
    if @user.save
      ActivityLog.create!(user_email: @user.email_address, action: "create", record_type: "User", record_id: @user.id, description: "User with email:'#{@user.email_address}' signed up as: '#{@user.first_name} #{@user.last_name}'.")
      redirect_to new_session_path, notice: "Registration successful. Please log in."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def user_params
    params.require(:user).permit(:email_address, :password, :first_name, :last_name)
  end
end
