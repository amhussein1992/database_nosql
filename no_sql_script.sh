# Pull MongoDB image
docker pull mongo:latest

# Create and run MongoDB container
docker run -d --name mongodb-shopeasy -p 27017:27017 -e MONGO_INITDB_ROOT_USERNAME=admin -e MONGO_INITDB_ROOT_PASSWORD=admin mongo

# Connect to MongoDB container
docker exec -it mongodb-shopeasy mongosh -u admin -p admin --authenticationDatabase admin

// Task 1: Create Database
use shopEasyDB

// Task 2: Create Collections (automatically created when inserting documents)
// Collections will be created automatically when we insert data

// Task 3: Insert Documents

// Insert 4 customers
db.customers.insertMany([
  {
    name: "Ahmed Mohamed",
    email: "ahmed@example.com",
    country: "Egypt",
    age: 28
  },
  {
    name: "Sarah Johnson",
    email: "sarah@example.com", 
    country: "USA",
    age: 32
  },
  {
    name: "Mohamed Ali",
    email: "mohamed@example.com",
    country: "Egypt",
    age: 25
  },
  {
    name: "Layla Hassan",
    email: "layla@example.com",
    country: "Egypt",
    age: 19
  }
])

// Insert 5 orders
db.orders.insertMany([
  {
    orderId: "ORD001",
    customerEmail: "ahmed@example.com",
    items: ["Laptop", "Mouse", "Keyboard"],
    totalAmount: 1200
  },
  {
    orderId: "ORD002", 
    customerEmail: "sarah@example.com",
    items: ["Smartphone", "Case"],
    totalAmount: 800
  },
  {
    orderId: "ORD003",
    customerEmail: "mohamed@example.com", 
    items: ["Tablet", "Stylus"],
    totalAmount: 450
  },
  {
    orderId: "ORD004",
    customerEmail: "ahmed@example.com",
    items: ["Headphones", "Charger"],
    totalAmount: 150
  },
  {
    orderId: "ORD005",
    customerEmail: "sarah@example.com",
    items: ["Monitor", "HDMI Cable"],
    totalAmount: 600
  }
])

// Task 4: Queries

// 1. Retrieve all customers from "Egypt"
db.customers.find({ country: "Egypt" })

// 2. Find all orders with totalAmount > 500
db.orders.find({ totalAmount: { $gt: 500 } })

// 3. Update one customer's country to "UAE"
db.customers.updateOne(
  { email: "sarah@example.com" },
  { $set: { country: "UAE" } }
)

// 4. Delete any customer younger than 20
db.customers.deleteMany({ age: { $lt: 20 } })

// Task 5: Indexing - Create an index on email field in customers collection
db.customers.createIndex({ email: 1 })

// Task 6: Aggregation - Average totalAmount per customerEmail
db.orders.aggregate([
  {
    $group: {
      _id: "$customerEmail",
      averageTotalAmount: { $avg: "$totalAmount" }
    }
  }
])

// Additional: Verify the index was created
db.customers.getIndexes()

// Show all collections
show collections

// Count documents in each collection
db.customers.countDocuments()
db.orders.countDocuments()
