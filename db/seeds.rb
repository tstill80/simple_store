# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: 'Star Wars' }, { name: 'Lord of the Rings' }])
#   Character.create(name: 'Luke', movie: movies.first)

require "csv"

# Clear existing data
Product.destroy_all
Category.destroy_all

# Load data from CSV
csv_file = Rails.root.join('db/products.csv')
csv_data = File.read(csv_file)

products = CSV.parse(csv_data, headers: true)

products.each do |product|
  # Create or find category
  category = Category.find_or_create_by(name: product['category'])
  
  # Create product with category association
  Product.create!(
    title: product['name'],
    description: product['description'],
    price: product['price'].to_f,
    stock_quantity: product['stock quantity'].to_i,
    category: category
  )
end

puts "Created #{Category.count} categories"
puts "Created #{Product.count} products"
