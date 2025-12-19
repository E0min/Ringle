class MembershipTypePermission < ApplicationRecord
  belongs_to :membership_type
  belongs_to :permission
end
