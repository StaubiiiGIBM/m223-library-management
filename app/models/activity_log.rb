class ActivityLog < ApplicationRecord
  belongs_to :user, optional: true
  validates :action, :record_type, :record_id, :description, presence: true
end
