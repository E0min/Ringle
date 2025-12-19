class UserMembership < ApplicationRecord
  belongs_to :user
  belongs_to :membership_type

  enum status: { active: 'active', expired: 'expired', cancelled: 'cancelled' }

  scope :active, -> { where(status: 'active') }

  before_create :set_expiration_and_count

  # Check if this specific membership instance is valid for usage
  def valid_usage?
    return false unless active?
    return false if expires_at < Time.current
    return false if membership_type.is_count_based? && remaining_count <= 0
    true
  end

  private

  def set_expiration_and_count
    self.start_date ||= Time.current
    
    # Duration logic (if 0, treated as infinite or handled elsewhere?)
    # Assuming duration_days > 0 for valid memberships based on PRD
    if membership_type.duration_days.present? && membership_type.duration_days > 0
      self.expires_at = start_date + membership_type.duration_days.days
    end

    # Count logic
    if membership_type.is_count_based?
      self.remaining_count = membership_type.initial_count
    end
  end
end
