class Api::V1::MembershipTypesController < ApplicationController
  def index
    membership_types = MembershipType.includes(:permissions).all
    render json: { membership_types: MembershipTypeSerializer.render_as_hash(membership_types) }
  end
end
