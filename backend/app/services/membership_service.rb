class MembershipService
  class InsufficientPermissionError < StandardError; end

  def initialize(user)
    @user = user
  end

  # Check if user can talk without consuming a count (Unlimited Plan)
  def can_talk_without_deduction?
    @user.active_memberships
         .joins(membership_type: :permissions)
         .where(membership_types: { is_count_based: false })
         .where(permissions: { action: 'talk' })
         .exists?
  end

  # Main Logic: Deduct count if necessary
  def deduct_count_for_talk!
    # 1. Priority: If unlimited exists, skip deduction
    return true if can_talk_without_deduction?

    # 2. Fallback: Find Count-based Membership
    target_membership = @user.active_memberships
                             .joins(membership_type: :permissions)
                             .where(membership_types: { is_count_based: true })
                             .where(permissions: { action: 'talk' })
                             .where('user_memberships.remaining_count > 0')
                             .order('user_memberships.expires_at ASC')
                             .first

    raise InsufficientPermissionError, 'No valid conversation membership.' unless target_membership

    # 3. Deduct with Lock
    target_membership.with_lock do
      if target_membership.remaining_count > 0
        target_membership.decrement!(:remaining_count)
      else
        raise InsufficientPermissionError, 'Remaining count is zero.'
      end
    end

    true
  end
end
