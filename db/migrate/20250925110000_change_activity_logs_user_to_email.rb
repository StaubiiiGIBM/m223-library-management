class ChangeActivityLogsUserToEmail < ActiveRecord::Migration[7.0]
  def change
    remove_reference :activity_logs, :user, foreign_key: true
    add_column :activity_logs, :user_email, :string
  end
end
