require 'rails_helper'

RSpec.describe "Api::V1::Memberships", type: :request do
  let!(:user) { User.create!(email: 'test@example.com', name: 'Tester') }
  let!(:membership_type) { MembershipType.create!(name: 'Basic', price: 100, duration_days: 30) }
  let(:headers) { { 'X-User-Id' => user.id.to_s, 'Accept' => 'application/json' } }

  describe "GET /api/v1/membership_types" do
    it "returns list of membership types" do
      get "/api/v1/membership_types", headers: headers
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['membership_types'].size).to be >= 1
    end
  end

  describe "POST /api/v1/memberships" do
    it "creates a user membership (Mock Purchase)" do
      post "/api/v1/memberships", params: { membership_type_id: membership_type.id }, headers: headers
      expect(response).to have_http_status(:created)
      json = JSON.parse(response.body)
      expect(json['user_membership']['status']).to eq('active')
    end
  end

  describe "GET /api/v1/memberships/my_membership_status" do
    before do
       # Assign a membership first
       UserMembership.create!(user: user, membership_type: membership_type, status: 'active', start_date: Time.current, expires_at: 30.days.from_now)
    end

    it "returns active memberships and permissions" do
      get "/api/v1/memberships/my_membership_status", headers: headers
      expect(response).to have_http_status(:ok)
      json = JSON.parse(response.body)
      expect(json['active_memberships'].size).to eq(1)
      expect(json).to have_key('permissions')
      expect(json).to have_key('can_talk')
    end
  end
end
