class CreateUsers < ActiveRecord::Migration[8.0]
  def change
    create_table :users do |t|
      t.string :email
      t.string :name
      t.string :uid
      t.text :google_access_token
      t.text :google_refresh_token
      t.datetime :token_expires_at
      t.string :phone_number

      t.timestamps
    end
    add_index :users, :email, unique: true
    add_index :users, :uid, unique: true
  end
end
