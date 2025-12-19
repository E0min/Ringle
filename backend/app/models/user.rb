class User < ApplicationRecord
  has_many :user_memberships
  has_many :membership_types, through: :user_memberships

  # Valid (Active) Memberships
  def active_memberships
    user_memberships.active.where('expires_at > ?', Time.current)
  end

  # Check if user has a specific permission (e.g., 'talk')
  def has_permission?(action)
    Permission.joins(membership_type_permissions: { membership_type: :user_memberships })
              .where(user_memberships: { user_id: id, status: 'active' })
              .where('user_memberships.expires_at > ?', Time.current)
              .where(permissions: { action: action })
              .exists?
  end
end
