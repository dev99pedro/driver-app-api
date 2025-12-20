class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :name
      t.string :email
      t.string :password_digest
      t.string :phone
      t.string :rating_passager_note
      t.string :float
      t.string :rating_passager_ride

      t.timestamps
    end
  end
end
