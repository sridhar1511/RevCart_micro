-- Delete old products
DELETE FROM products;

-- Insert all products with proper images
INSERT INTO products (name, description, price, category, image_url, stock, unit, active, brand, created_at, updated_at) VALUES
-- FRUITS
('Fresh Apples', 'Fresh red apples', 120.00, 'fruits', 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Bananas', 'Ripe yellow bananas', 60.00, 'fruits', 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Oranges', 'Juicy oranges', 100.00, 'fruits', 'https://images.unsplash.com/photo-1547514701-42782101795e?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Grapes', 'Sweet grapes', 150.00, 'fruits', 'https://images.unsplash.com/photo-1537640538966-79f369143f8f?w=300&h=200&fit=crop', 100, '500g', true, 'Fresh', NOW(), NOW()),
('Strawberries', 'Fresh strawberries', 200.00, 'fruits', 'https://images.unsplash.com/photo-1518635017498-87f514b751ba?w=300&h=200&fit=crop', 100, '250g', true, 'Fresh', NOW(), NOW()),
('Mangoes', 'Sweet mangoes', 180.00, 'fruits', 'https://www.metropolisindia.com/upgrade/blog/upload/25/05/benefits-of-mangoes1747828357.webp', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Pineapple', 'Fresh pineapple', 80.00, 'fruits', 'https://images.unsplash.com/photo-1589820296156-2454bb8a6ad1?w=300&h=200&fit=crop', 100, '1pc', true, 'Fresh', NOW(), NOW()),
('Watermelon', 'Juicy watermelon', 40.00, 'fruits', 'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),

-- VEGETABLES
('Carrots', 'Fresh orange carrots', 40.00, 'vegetables', 'https://images.unsplash.com/photo-1445282768818-728615cc910a?w=300&h=200&fit=crop', 100, '500g', true, 'Fresh', NOW(), NOW()),
('Tomatoes', 'Fresh red tomatoes', 80.00, 'vegetables', 'https://images.unsplash.com/photo-1592924357228-91a4daadcfea?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Onions', 'Fresh onions', 30.00, 'vegetables', 'https://images.unsplash.com/photo-1508747703725-719777637510?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Potatoes', 'Fresh potatoes', 25.00, 'vegetables', 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=300&h=200&fit=crop', 100, '1kg', true, 'Fresh', NOW(), NOW()),
('Broccoli', 'Fresh broccoli', 60.00, 'vegetables', 'https://images.unsplash.com/photo-1628773822503-930a7eaecf80?w=300&h=200&fit=crop', 100, '500g', true, 'Fresh', NOW(), NOW()),
('Spinach', 'Fresh spinach leaves', 35.00, 'vegetables', 'https://images.unsplash.com/photo-1576045057995-568f588f82fb?w=300&h=200&fit=crop', 100, '250g', true, 'Fresh', NOW(), NOW()),
('Bell Peppers', 'Colorful bell peppers', 70.00, 'vegetables', 'https://images.unsplash.com/photo-1563565375-f3fdfdbefa83?w=300&h=200&fit=crop', 100, '500g', true, 'Fresh', NOW(), NOW()),
('Cauliflower', 'Fresh cauliflower', 45.00, 'vegetables', 'https://images.unsplash.com/photo-1594282486552-05b4d80fbb9f?w=300&h=200&fit=crop', 100, '1pc', true, 'Fresh', NOW(), NOW()),

-- DAIRY
('Milk', 'Fresh cow milk', 55.00, 'dairy', 'https://nutritionsource.hsph.harvard.edu/wp-content/uploads/2024/11/AdobeStock_354060824-1024x683.jpeg', 100, '1L', true, 'Dairy', NOW(), NOW()),
('Cheese', 'Fresh cheese', 200.00, 'dairy', 'https://images.unsplash.com/photo-1486297678162-eb2a19b0a32d?w=300&h=200&fit=crop', 100, '250g', true, 'Dairy', NOW(), NOW()),
('Yogurt', 'Greek yogurt', 45.00, 'dairy', 'https://img.freepik.com/free-vector/realistic-vector-icon-illustration-strawberry-yoghurt-jar-with-spoon-full-yogurt-isolated_134830-2521.jpg', 100, '500g', true, 'Dairy', NOW(), NOW()),
('Butter', 'Fresh butter', 120.00, 'dairy', 'https://images.unsplash.com/photo-1589985270826-4b7bb135bc9d?w=300&h=200&fit=crop', 100, '200g', true, 'Dairy', NOW(), NOW()),
('Cream', 'Heavy cream', 80.00, 'dairy', 'https://www.realsimple.com/thmb/WIQw_c6ePyPKkXAGrFVB5hvMN_A=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/make-sour-cream-2000-513d49b3aaba4708a67b19380cc32de6.jpg', 100, '200ml', true, 'Dairy', NOW(), NOW()),
('Ice Cream', 'Vanilla ice cream', 150.00, 'dairy', 'https://images.unsplash.com/photo-1567206563064-6f60f40a2b57?w=300&h=200&fit=crop', 100, '500ml', true, 'Dairy', NOW(), NOW()),
('Paneer', 'Fresh paneer', 180.00, 'dairy', 'https://chennaionlineshopping.in/image/cache/catalog/Products/panner/amul%20panner-800x800.jpg', 100, '250g', true, 'Amul', NOW(), NOW()),
('Ghee', 'Pure cow ghee', 300.00, 'dairy', 'https://ueirorganic.com/cdn/shop/files/purecowghee.jpg?v=1689066451', 100, '500ml', true, 'Pure', NOW(), NOW()),

-- BAKERY
('Bread', 'Whole wheat bread', 35.00, 'bakery', 'https://assets.bonappetit.com/photos/5c62e4a3e81bbf522a9579ce/1:1/pass/milk-bread.jpg', 100, '1loaf', true, 'Bakery', NOW(), NOW()),
('Croissant', 'Buttery croissant', 25.00, 'bakery', 'https://sugargeekshow.com/wp-content/uploads/2022/11/croissants_featured.jpg', 100, '1pc', true, 'Bakery', NOW(), NOW()),
('Muffins', 'Blueberry muffins', 80.00, 'bakery', 'https://images.unsplash.com/photo-1607958996333-41aef7caefaa?w=300&h=200&fit=crop', 100, '4pcs', true, 'Bakery', NOW(), NOW()),
('Cookies', 'Chocolate cookies', 60.00, 'bakery', 'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?w=300&h=200&fit=crop', 100, '6pcs', true, 'Bakery', NOW(), NOW()),
('Donuts', 'Glazed donuts', 120.00, 'bakery', 'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=300&h=200&fit=crop', 100, '6pcs', true, 'Bakery', NOW(), NOW()),
('Cake', 'Chocolate cake', 400.00, 'bakery', 'https://images.unsplash.com/photo-1578985545062-69928b1d9587?w=300&h=200&fit=crop', 100, '1pc', true, 'Bakery', NOW(), NOW()),
('Bagels', 'Fresh bagels', 90.00, 'bakery', 'https://www.tasteofhome.com/wp-content/uploads/2025/01/Homemade-Bagels_EXPS_TOHD25_15702_ChristineMa_9.jpg', 100, '4pcs', true, 'Bakery', NOW(), NOW()),
('Pastry', 'Fruit pastry', 50.00, 'bakery', 'https://krbakes.com/cdn/shop/articles/Top_10_Trending_Pastry_Cakes_You_Need_to_Try.webp', 100, '1pc', true, 'Bakery', NOW(), NOW()),

-- ELECTRONICS
('Smartphone', 'Latest smartphone', 15000.00, 'electronics', 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=300&h=200&fit=crop', 100, '1pc', true, 'Samsung', NOW(), NOW()),
('Headphones', 'Wireless headphones', 2500.00, 'electronics', 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300&h=200&fit=crop', 100, '1pc', true, 'Sony', NOW(), NOW()),
('Laptop', 'Gaming laptop', 45000.00, 'electronics', 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=300&h=200&fit=crop', 100, '1pc', true, 'Dell', NOW(), NOW()),
('Smart Watch', 'Fitness smart watch', 8000.00, 'electronics', 'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=300&h=200&fit=crop', 100, '1pc', true, 'Apple', NOW(), NOW()),
('Tablet', '10-inch tablet', 20000.00, 'electronics', 'https://images.unsplash.com/photo-1544244015-0df4b3ffc6b0?w=300&h=200&fit=crop', 100, '1pc', true, 'iPad', NOW(), NOW()),
('Power Bank', '10000mAh power bank', 1500.00, 'electronics', 'https://i03.appmifile.com/333_item_in/08/07/2025/9047b35e12fa25cb45fc93a824a29e87.jpg', 100, '1pc', true, 'Mi', NOW(), NOW()),
('Bluetooth Speaker', 'Portable speaker', 3000.00, 'electronics', 'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=300&h=200&fit=crop', 100, '1pc', true, 'JBL', NOW(), NOW()),
('Wireless Mouse', 'Ergonomic wireless mouse', 800.00, 'electronics', 'https://m.media-amazon.com/images/I/51vMo-pHZ5L.jpg', 100, '1pc', true, 'Logitech', NOW(), NOW()),

-- SPORTS
('Football', 'Professional football', 800.00, 'sports', 'https://images.unsplash.com/photo-1486286701208-1d58e9338013?w=300&h=200&fit=crop', 100, '1pc', true, 'Nike', NOW(), NOW()),
('Cricket Bat', 'Professional cricket bat', 1200.00, 'sports', 'https://dkpcricketonline.com/cdn/shop/collections/image_419d887e-bcd5-4469-9925-776dc84db52b.heic', 100, '1pc', true, 'MRF', NOW(), NOW()),
('Cricket Ball', 'Leather cricket ball', 300.00, 'sports', 'https://nwscdn.com/media/catalog/product/cache/h400xw400/c/r/cricket-club-ball-family_1.jpg', 100, '1pc', true, 'SG', NOW(), NOW()),
('Tennis Racket', 'Professional tennis racket', 1500.00, 'sports', 'https://us.yonex.com/cdn/shop/files/CLP_Tennis_Ezone_D.jpg', 100, '1pc', true, 'Yonex', NOW(), NOW()),
('Basketball', 'Professional basketball', 900.00, 'sports', 'https://static.nbastore.in/resized/900X900/1180/wilson-nba-mens-drv-pro-basketball-brown-brown-68dc39e5a64de.jpg', 100, '1pc', true, 'Wilson', NOW(), NOW()),
('Badminton Racket', 'Lightweight badminton racket', 800.00, 'sports', 'https://cdn.firstcry.com/education/2022/07/25185734/Essay-On-My-Favourite-Game-Badminton-10-Lines-Short-and-Long-Essay-For-Kids.jpg', 100, '1pc', true, 'Yonex', NOW(), NOW()),
('Table Tennis Paddle', 'Professional table tennis paddle', 400.00, 'sports', 'https://m.media-amazon.com/images/I/81OnewcSyTL.jpg', 100, '1pc', true, 'Stiga', NOW(), NOW()),
('Volleyball', 'Professional volleyball', 600.00, 'sports', 'https://m.media-amazon.com/images/I/61pFab9tNeL.jpg', 100, '1pc', true, 'Mikasa', NOW(), NOW()),
('Yoga Mat', 'Premium yoga mat', 600.00, 'sports', 'https://images.unsplash.com/photo-1544367567-0f2fcb009e0b?w=300&h=200&fit=crop', 100, '1pc', true, 'Yoga', NOW(), NOW()),
('Dumbbells', 'Adjustable dumbbells', 2000.00, 'sports', 'https://www.vinexshop.com/Product-Images/Large/2150-Dumbbells-Iron.jpg', 100, '1pair', true, 'Fitness', NOW(), NOW()),
('Swimming Goggles', 'Anti-fog swimming goggles', 350.00, 'sports', 'https://rukminim2.flixcart.com/image/356/352/xif0q/goggle/r/i/s/-original-imahe3kahqp5zyfy.jpeg', 100, '1pc', true, 'Speedo', NOW(), NOW()),
('Boxing Gloves', 'Professional boxing gloves', 1800.00, 'sports', 'https://m.media-amazon.com/images/I/81MThv+hgeS.jpg', 100, '1pair', true, 'Everlast', NOW(), NOW()),

-- KIDS
('Teddy Bear', 'Soft teddy bear', 500.00, 'kids', 'https://tse1.mm.bing.net/th/id/OIP.IQUsCBaKM8Ox51lI1XH5BAHaFR?pid=Api&P=0&h=180', 100, '1pc', true, 'Toys', NOW(), NOW()),
('Building Blocks', 'Colorful building blocks', 800.00, 'kids', 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=200&fit=crop', 100, '1set', true, 'Lego', NOW(), NOW()),
('Puzzle', '1000 piece puzzle', 300.00, 'kids', 'https://images.unsplash.com/photo-1606092195730-5d7b9af1efc5?w=300&h=200&fit=crop', 100, '1pc', true, 'Ravensburger', NOW(), NOW()),
('Toy Car', 'Remote control car', 1200.00, 'kids', 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=200&fit=crop', 100, '1pc', true, 'Hot Wheels', NOW(), NOW()),
('Doll', 'Fashion doll', 600.00, 'kids', 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=200&fit=crop', 100, '1pc', true, 'Barbie', NOW(), NOW());