// OP1: insertMany() — insert all 3 documents from "sample_documents.json"
db.products.insertMany([
  {
    "product_id": "E1001",
    "name": "Sony Playstation 5 Pro",
    "category": "Electronics",
    "brand": "Sony",
    "price": 84999,
    "specifications": {
      "type": "Gaming Console",
      "resolution": ["4K", "8K"],
      "frame_rate": "Up to 120Hz",
      "storage": "2TB SSD"
    },
    "warranty": {
      "period": "1 year",
      "type": "Manufacturer"
    },
    "included_items": [
      "DualSense Wireless Controller",
      "HDMI Cable",
      "Power Cable",
      "Console Stand"
    ]
  },
  {
    "product_id": "C2001",
    "name": "Men's Manchester United Football Jersey",
    "category": "Clothing",
    "brand": "Adidas",
    "price": 4999,
    "sizes_available": ["XS","S","M","L","XL","XXL"],
    "material": "100% Polyester",
    "color_options": ["Home", "Away", "Third Kit"],
    "care_instructions": {
      "wash": "Machine wash",
      "dry": "Tumble dry low"
    },
    "ratings": {
      "average": 4.8,
      "reviews": 420
    }
  },
  {
    "product_id": "G3001",
    "name": "Organic Milk 1L",
    "category": "Groceries",
    "brand": "Amul",
    "price": 60,
    "expiry_date": ISODate("2026-04-01"),
    "nutritional_info": {
      "calories": "42 kcal per 100ml",
      "fat": "3.5g",
      "protein": "3.4g"
    },
    "storage_instructions": "Keep refrigerated",
    "packaging": {
      "type": "Tetrapack",
      "volume": "1L"
    },
    "ratings": {
      "average": 4.7,
      "reviews": 890
    }
  }
]);

// OP2: find() — retrieve all Electronics products with price > 20000
db.products.find({
  category: "Electronics",
  price: { $gt: 20000 }
});

// OP3: find() — retrieve all Groceries expiring before 2025-01-01
db.products.find({
  category: "Groceries",
  expiry_date: { $lt: ISODate("2025-01-01") }
});

// OP4: updateOne() — add a "discount_percent" field to a specific product
db.products.updateOne(
  { product_id: "E1001" },
  { $set: { discount_percent: 17 } }
);

// OP5: createIndex() — create an index on category field and explain why
db.products.createIndex({ category: 1 });

// sThis index helps make queries faster when searching by category.
// For example, if we want to find all Electronics or Groceries items, MongoDB doesn’t have to check every document one by one.
// Instead, it can directly use the index to find matching results quickly.