// OP1: insertMany() — insert all 3 documents
db.products.insertMany([
  {
    product_id: "E101",
    name: "Smartphone X",
    category: "Electronics",
    price: 45000,
    brand: "Samsung",
    specs: {
      warranty_years: 2,
      voltage: "220V",
      battery: "5000mAh"
    },
    features: ["5G", "AMOLED Display", "128GB Storage"]
  },
  {
    product_id: "C101",
    name: "Men's T-Shirt",
    category: "Clothing",
    price: 799,
    brand: "Nike",
    size_options: ["S", "M", "L", "XL"],
    material: "Cotton",
    colors: ["Black", "White", "Blue"]
  },
  {
    product_id: "G101",
    name: "Milk Pack",
    category: "Groceries",
    price: 60,
    brand: "Amul",
    expiry_date: new Date("2024-12-20"),
    nutrition: {
      calories: 150,
      fat: "8g",
      protein: "6g"
    },
    storage: "Keep Refrigerated"
  }
]);


// OP2: find() — Electronics with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});


// OP3: find() — Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: new Date("2025-01-01") }
});


// OP4: updateOne() — add discount_percent
db.products.updateOne(
  { product_id: "E101" },
  { $set: { discount_percent: 10 } }
);


// OP5: createIndex() — index on category
db.products.createIndex({ category: 1 });

// This index improves search performance when filtering by category