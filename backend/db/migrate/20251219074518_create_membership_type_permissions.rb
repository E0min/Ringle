class CreateMembershipTypePermissions < ActiveRecord::Migration[7.2]
  def change
    create_table :membership_type_permissions do |t|
      t.references :membership_type, null: false, foreign_key: true
      t.references :permission, null: false, foreign_key: true

      t.timestamps
    end
  end
end
