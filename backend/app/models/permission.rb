class Permission < ApplicationRecord
  has_many :membership_type_permissions
  has_many :membership_types, through: :membership_type_permissions

  validates :action, presence: true, uniqueness: true
end
