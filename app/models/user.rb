class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, presence: true
  validates :password, presence: true, on: :create
  validates :first_name, presence: true
  validates :last_name, presence: true
  def admin?
    self.admin
  end
end
