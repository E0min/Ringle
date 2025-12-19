module Api
  module V1
    module Admin
      class MembershipTypesController < ApplicationController
        # POST /admin/membership_types
        def create
          membership_type = MembershipType.new(membership_type_params)
          
          if params[:permissions].present?
            perms = Permission.where(action: params[:permissions])
            membership_type.permissions = perms
          end

          if membership_type.save
            render json: { membership_type: MembershipTypeSerializer.render_as_hash(membership_type) }, status: :created
          else
            render json: { error: membership_type.errors.full_messages }, status: :unprocessable_entity
          end
        end

        # DELETE /admin/membership_types/:id
        def destroy
          membership_type = MembershipType.find(params[:id])
          membership_type.destroy!
          render json: { message: "Membership Type deleted successfully." }
        rescue ActiveRecord::RecordNotFound
          render json: { error: "Membership Type not found" }, status: :not_found
        end

        private

        def membership_type_params
          params.require(:membership_type).permit(:name, :price, :duration_days, :is_count_based, :initial_count)
        end
      end
    end
  end
end
