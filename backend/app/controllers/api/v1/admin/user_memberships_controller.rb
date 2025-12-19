module Api
  module V1
    module Admin
      class UserMembershipsController < ApplicationController
        # No strict admin auth middleware for this MVP, but usually would have ensure_admin!

        # POST /admin/user_memberships
        def create
          user = User.find(params[:user_id])
          membership_type = MembershipType.find(params[:membership_type_id])
          
          user_membership = UserMembership.create!(
            user: user,
            membership_type: membership_type,
            status: 'active'
          )
          
          render json: { message: "Membership assigned successfully.", user_membership: UserMembershipSerializer.render_as_hash(user_membership) }, status: :created
        rescue ActiveRecord::RecordNotFound => e
          render json: { error: e.message }, status: :not_found
        end

        # DELETE /admin/user_memberships/:id
        def destroy
          user_membership = UserMembership.find(params[:id])
          user_membership.update!(status: 'cancelled') # Soft delete / Revoke
          
          render json: { message: "Membership revoked (cancelled) successfully." }
        rescue ActiveRecord::RecordNotFound
          render json: { error: "UserMembership not found" }, status: :not_found
        end
      end
    end
  end
end
