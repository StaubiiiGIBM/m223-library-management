class CreateActivityLogs < ActiveRecord::Migration[7.0]
  def change
    create_table :activity_logs do |t|
      t.string :action
      t.string :record_type
      t.integer :record_id
      t.text :description
      t.references :user, foreign_key: true
      t.timestamps
    end
  end
end
