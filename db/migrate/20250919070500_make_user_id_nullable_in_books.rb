class MakeUserIdNullableInBooks < ActiveRecord::Migration[8.0]
  def change
    change_column_null :books, :user_id, true
  end
end
