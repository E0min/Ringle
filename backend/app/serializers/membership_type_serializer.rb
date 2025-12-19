class MembershipTypeSerializer < Blueprinter::Base
  identifier :id
  fields :name, :price, :duration_days, :is_count_based, :initial_count

  field :permissions do |membership_type|
    membership_type.permissions.pluck(:action)
  end
end
