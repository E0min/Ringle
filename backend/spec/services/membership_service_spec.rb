require 'rails_helper'

RSpec.describe MembershipService, type: :service do
  let(:talk_permission) { Permission.create!(action: 'talk', description: 'Talk Access') }
  
  # Membership Types
  let(:pro_type) do 
    m = MembershipType.create!(name: 'Pro', price: 100, is_count_based: false)
    m.permissions << talk_permission
    m
  end
  
  let(:oneday_type) do 
    m = MembershipType.create!(name: 'OneDay', price: 10, is_count_based: true, initial_count: 5)
    m.permissions << talk_permission
    m
  end

  let(:basic_type) do
    # No talk permission
    MembershipType.create!(name: 'Basic', price: 50, is_count_based: false)
  end

  let(:user) { User.create!(email: 'test@test.com', name: 'Tester') }
  let(:service) { MembershipService.new(user) }

  describe '#deduct_count_for_talk!' do
    context 'when user has Unlimited (Pro) and Count-based (OneDay)' do
      before do
        # Create active Pro membership
        UserMembership.create!(user: user, membership_type: pro_type, status: 'active', start_date: Time.current, expires_at: 10.days.from_now)
        # Create active OneDay membership
        UserMembership.create!(user: user, membership_type: oneday_type, status: 'active', remaining_count: 5, start_date: Time.current, expires_at: 10.days.from_now)
      end

      it 'does NOT deduct count (Priority Logic)' do
        expect(service.deduct_count_for_talk!).to be true
        
        oneday_membership = user.user_memberships.find_by(membership_type: oneday_type)
        expect(oneday_membership.reload.remaining_count).to eq(5) # Unchanged
      end
    end

    context 'when user has ONLY Count-based (OneDay)' do
      before do
        UserMembership.create!(user: user, membership_type: oneday_type, status: 'active', remaining_count: 5, start_date: Time.current, expires_at: 10.days.from_now)
      end

      it 'deducts count by 1' do
        expect(service.deduct_count_for_talk!).to be true
        
        oneday_membership = user.user_memberships.find_by(membership_type: oneday_type)
        expect(oneday_membership.reload.remaining_count).to eq(4) # Decreased
      end

      it 'raises error when count is 0' do
        m = user.user_memberships.first
        m.update!(remaining_count: 0)
        
        expect { service.deduct_count_for_talk! }.to raise_error(MembershipService::InsufficientPermissionError)
      end
    end

    context 'when user has NO Valid Talk membership' do
      before do
         # Basic has no talk permission
         UserMembership.create!(user: user, membership_type: basic_type, status: 'active', start_date: Time.current, expires_at: 10.days.from_now)
      end

      it 'raises InsufficientPermissionError' do
        expect { service.deduct_count_for_talk! }.to raise_error(MembershipService::InsufficientPermissionError)
      end
    end
  end
end
