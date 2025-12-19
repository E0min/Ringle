class Api::V1::MembershipsController < ApplicationController
  before_action :authenticate_user! # Header check

  # GET /my/membership_status
  def my_membership_status
    active_memberships = current_user.active_memberships.includes(membership_type: :permissions)
    
    # Calculate global permissions
    permissions = active_memberships.map { |um| um.membership_type.permissions.pluck(:action) }.flatten.uniq
    can_talk = permissions.include?('talk')

    render json: {
      active_memberships: UserMembershipSerializer.render_as_hash(active_memberships),
      permissions: permissions,
      can_talk: can_talk
    }
  end

  # POST /memberships (Mock Purchase)
  def create
    membership_type = MembershipType.find(params[:membership_type_id])
    
    # Mock Success: Create UserMembership immediately
    user_membership = UserMembership.create!(
      user: current_user,
      membership_type: membership_type,
      status: 'active'
      # expires_at & remaining_count set by model callback
    )

    render json: {
      user_membership: UserMembershipSerializer.render_as_hash(user_membership)
    }, status: :created
  rescue ActiveRecord::RecordNotFound
    render json: { error: 'Membership Type not found' }, status: :not_found
  rescue => e
    render json: { error: e.message }, status: :unprocessable_entity
  end
end
