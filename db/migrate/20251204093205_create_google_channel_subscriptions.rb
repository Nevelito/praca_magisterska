class CreateGoogleChannelSubscriptions < ActiveRecord::Migration[8.0]
  def change
    create_table :google_channel_subscriptions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :channel_id
      t.string :resource_id
      t.string :calendar_id
      t.datetime :expiration_time

      t.timestamps
    end
    add_index :google_channel_subscriptions, :channel_id, unique: true
    add_index :google_channel_subscriptions, :resource_id, unique: true
  end
end
