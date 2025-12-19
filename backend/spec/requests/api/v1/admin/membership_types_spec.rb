require 'rails_helper'

RSpec.describe "Api::V1::Admin::MembershipTypes", type: :request do
  let(:headers) { { 'Accept' => 'application/json' } }
  let!(:study_permission) { Permission.create!(action: 'study') }

  describe "POST /api/v1/admin/membership_types" do
    let(:valid_params) do
      {
        membership_type: {
          name: "New Plan",
          price: 500,
          duration_days: 10,
          is_count_based: false
        },
        permissions: ['study']
      }
    end

    it "creates a new membership type with permissions" do
      expect {
        post "/api/v1/admin/membership_types", params: valid_params, headers: headers
      }.to change(MembershipType, :count).by(1)

      expect(response).to have_http_status(:created)
      new_type = MembershipType.last
      expect(new_type.permissions.pluck(:action)).to include('study')
    end
  end

  describe "DELETE /api/v1/admin/membership_types/:id" do
    let!(:type) { MembershipType.create!(name: "Delete Me", price: 0) }

    it "deletes the membership type" do
      expect {
        delete "/api/v1/admin/membership_types/#{type.id}", headers: headers
      }.to change(MembershipType, :count).by(-1)
      
      expect(response).to have_http_status(:ok)
    end
  end
end
