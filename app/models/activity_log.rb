class ActivityLog < ApplicationRecord
  validates :action, :record_type, :record_id, :description, :user_email, presence: true
end
