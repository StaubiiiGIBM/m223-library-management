class Admin::ActivityLogsController < ApplicationController
  include Pundit
  before_action :require_authentication

  def index
    authorize ActivityLog
    @activity_logs = ActivityLog.order(created_at: :desc).limit(100)
  end
end
