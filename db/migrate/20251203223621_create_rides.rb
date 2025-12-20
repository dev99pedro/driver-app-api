class CreateRides < ActiveRecord::Migration[8.1]
  def change
    create_table :rides do |t|
      t.timestamps
      t.float :price
      t.integer :duration
      t.references :client, foreign_key: {to_table: :users}
      t.references :driver, foreign_key: {to_table: :users}
      t.string :status


    end
  end
end
