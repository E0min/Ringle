class CreateMembershipTypes < ActiveRecord::Migration[7.2]
  def change
    create_table :membership_types do |t|
      t.string :name
      t.decimal :price
      t.integer :duration_days
      t.boolean :is_count_based
      t.integer :initial_count

      t.timestamps
    end
  end
end
