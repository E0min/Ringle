require 'rails_helper'

RSpec.describe "Api::V1::Admin::UserMemberships", type: :request do
  let!(:user) { User.create!(email: 'victim@example.com', name: 'Victim') }
  let!(:membership_type) { MembershipType.create!(name: 'Pro', price: 200) }
  # Admin API might not require X-User-Id or specific auth for this MVP, but usually implies admin context
  let(:headers) { { 'Accept' => 'application/json' } }

  describe "POST /api/v1/admin/user_memberships" do
    it "force assigns a membership" do
      post "/api/v1/admin/user_memberships", params: { user_id: user.id, membership_type_id: membership_type.id }, headers: headers
      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['message']).to eq("Membership assigned successfully.")
      expect(user.user_memberships.count).to eq(1)
    end
  end

  describe "DELETE /api/v1/admin/user_memberships/:id" do
    let!(:user_membership) { UserMembership.create!(user: user, membership_type: membership_type, status: 'active', start_date: Time.current, expires_at: 30.days.from_now) }

    it "revokes (cancels) the membership" do
      delete "/api/v1/admin/user_memberships/#{user_membership.id}", headers: headers
      expect(response).to have_http_status(:ok)
      expect(user_membership.reload.status).to eq('cancelled')
    end
  end
end
