class ChangeValueOfNotes < ActiveRecord::Migration[8.1]
  def change
    change_column :users, :rating_passager_note, :float
    change_column :users, :rating_passager_ride, :float
 
  end
end
