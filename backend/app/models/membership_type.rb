class MembershipType < ApplicationRecord
  has_many :membership_type_permissions
  has_many :permissions, through: :membership_type_permissions
  has_many :user_memberships

  validates :name, presence: true
  validates :price, presence: true
end
