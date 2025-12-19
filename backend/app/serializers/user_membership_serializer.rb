class UserMembershipSerializer < Blueprinter::Base
  identifier :id
  fields :status, :start_date, :expires_at, :remaining_count

  association :membership_type, blueprint: MembershipTypeSerializer

  field :name do |user_membership|
    user_membership.membership_type.name
  end
    
  field :is_count_based do |user_membership|
    user_membership.membership_type.is_count_based
  end
end
