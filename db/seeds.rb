# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rake db:seed (or created alongside the db with db:setup).

# Create some default types
types = ['Standard', 'Rush', 'Custom', 'Repair']
types.each do |type_name|
  Type.find_or_create_by(name: type_name)
end

puts "Created #{Type.count} types"

# Create a sample business if none exist
if Business.count == 0
  business = Business.create!(
    name: 'Sample Business',
    address: '123 Main Street'
  )

  contact = business.contacts.create!(
    name: 'John Doe',
    tel: '555-1234'
  )

  contact.orders.create!(
    type: Type.first,
    urgent: false,
    due: 1.week.from_now
  )

  puts "Created sample business with contact and order"
end
