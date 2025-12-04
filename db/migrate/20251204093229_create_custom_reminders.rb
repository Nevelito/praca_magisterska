class CreateCustomReminders < ActiveRecord::Migration[8.0]
  def change
    create_table :custom_reminders do |t|
      t.references :user, null: false, foreign_key: true
      t.string :event_google_id
      t.integer :reminder_time_offset
      t.boolean :send_sms
      t.boolean :send_email
      t.string :latest_sidekiq_jid

      t.timestamps
    end
  end
end
