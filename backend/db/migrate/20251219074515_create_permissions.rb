class CreatePermissions < ActiveRecord::Migration[7.2]
  def change
    create_table :permissions do |t|
      t.string :action
      t.string :description

      t.timestamps
    end
    add_index :permissions, :action, unique: true
  end
end
