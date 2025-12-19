
# 1. Permissions
puts "Seeding Permissions..."
study = Permission.find_or_create_by!(action: 'study') { |p| p.description = 'Access to Study Materials' }
talk = Permission.find_or_create_by!(action: 'talk') { |p| p.description = 'Access to AI Voice Chat' }
analyze = Permission.find_or_create_by!(action: 'analyze') { |p| p.description = 'Access to AI Analysis Report' }

# 2. Membership Types
puts "Seeding Membership Types..."

# Basic: Study Only
basic = MembershipType.find_or_create_by!(name: 'Basic (Study)') do |m|
  m.price = 19900
  m.duration_days = 30
  m.is_count_based = false
end
basic.permissions = [study]

# Pro: Study + Talk
pro = MembershipType.find_or_create_by!(name: 'Pro (Study+Talk)') do |m|
  m.price = 29900
  m.duration_days = 30
  m.is_count_based = false
end
pro.permissions = [study, talk]

# Premium: All
premium = MembershipType.find_or_create_by!(name: 'Premium (All)') do |m|
  m.price = 49900
  m.duration_days = 60
  m.is_count_based = false
end
premium.permissions = [study, talk, analyze]

# One-Day Pass (Count-based Example)
oneday = MembershipType.find_or_create_by!(name: '1-Day Pass (Count)') do |m|
  m.price = 5000
  m.duration_days = 1
  m.is_count_based = true
  m.initial_count = 5 # 5 conversations allowed
end
oneday.permissions = [study, talk]

# 3. Test User
puts "Seeding Test User..."
test_user = User.find_or_create_by!(email: 'test@example.com') do |u|
  u.name = 'Test User'
end

puts "Seed Finished!"
