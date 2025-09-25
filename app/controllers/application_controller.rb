include Pundit
class ApplicationController < ActionController::Base
  before_action :set_user
  helper_method :current_user

  rescue_from Pundit::NotAuthorizedError, with: :user_not_authorized

  private
  def set_user
    @user = defined?(current_user) ? current_user : nil
  end

  def user_not_authorized
    render file: Rails.root.join('public', '403.html'), status: :forbidden, layout: false
  end

  include Authentication
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
end
