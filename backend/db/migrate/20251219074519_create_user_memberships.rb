class CreateUserMemberships < ActiveRecord::Migration[7.2]
  def change
    create_table :user_memberships do |t|
      t.references :user, null: false, foreign_key: true
      t.references :membership_type, null: false, foreign_key: true
      t.datetime :start_date
      t.datetime :expires_at
      t.integer :remaining_count
      t.string :status

      t.timestamps
    end
    add_index :user_memberships, :expires_at
  end
end
