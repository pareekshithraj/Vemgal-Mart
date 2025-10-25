-- Sample data for VemgalMart database

-- Insert sample categories
INSERT INTO categories (name, description) VALUES 
('Groceries', 'Fresh vegetables, fruits, dairy products, and daily essentials'),
('Stationery', 'School supplies, office materials, and writing instruments'),
('Electronics', 'Mobile phones, accessories, and electronic gadgets'),
('Clothing', 'Men, women, and children clothing and accessories'),
('Home & Garden', 'Home improvement items, gardening tools, and household goods'),
('Books & Media', 'Books, magazines, CDs, and educational materials');

-- Insert sample products
INSERT INTO products (name, description, price, stock_quantity, category_id, image_url) VALUES 
-- Groceries
('Fresh Tomatoes', 'Fresh red tomatoes, perfect for cooking and salads', 45.00, 50, 1, 'https://images.unsplash.com/photo-1546470427-5b1b0b0b0b0b?w=300'),
('Organic Bananas', 'Sweet and nutritious organic bananas', 60.00, 30, 1, 'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=300'),
('Fresh Milk 1L', 'Pure cow milk, fresh from local dairy', 55.00, 25, 1, 'https://images.unsplash.com/photo-1550583724-b2696b80b3b8?w=300'),
('Basmati Rice 5kg', 'Premium quality basmati rice', 350.00, 20, 1, 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=300'),
('Cooking Oil 1L', 'Refined sunflower oil for cooking', 120.00, 40, 1, 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=300'),

-- Stationery
('Blue Ink Pen', 'Smooth writing blue ink pen', 15.00, 100, 2, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=300'),
('A4 Notebook', '200 pages ruled notebook for school and office', 80.00, 50, 2, 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300'),
('Pencil Set', 'Set of 12 colored pencils', 120.00, 30, 2, 'https://images.unsplash.com/photo-1513475382585-d06e58bcb0e0?w=300'),
('Eraser', 'High quality white eraser', 10.00, 80, 2, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=300'),
('Geometry Box', 'Complete geometry set with compass and ruler', 150.00, 25, 2, 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=300'),

-- Electronics
('Mobile Charger', 'Fast charging USB cable for mobile phones', 200.00, 15, 3, 'https://images.unsplash.com/photo-1583394838336-acd977736f90?w=300'),
('Bluetooth Headphones', 'Wireless bluetooth headphones with noise cancellation', 1200.00, 10, 3, 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=300'),
('Power Bank 10000mAh', 'Portable power bank for mobile devices', 800.00, 12, 3, 'https://images.unsplash.com/photo-1609592807900-0a1b0b0b0b0b?w=300'),
('USB Flash Drive 32GB', 'High speed USB 3.0 flash drive', 300.00, 20, 3, 'https://images.unsplash.com/photo-1597872200969-2b65d56bd16b?w=300'),
('Phone Case', 'Protective case for smartphones', 150.00, 30, 3, 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=300'),

-- Clothing
('Cotton T-Shirt', 'Comfortable cotton t-shirt for men', 250.00, 40, 4, 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=300'),
('Denim Jeans', 'Classic blue denim jeans', 800.00, 25, 4, 'https://images.unsplash.com/photo-1541099649105-f69ad21f3246?w=300'),
('Summer Dress', 'Light and comfortable summer dress for women', 600.00, 20, 4, 'https://images.unsplash.com/photo-1595777457583-95e059d581b8?w=300'),
('Kids Shirt', 'Colorful shirt for children', 180.00, 35, 4, 'https://images.unsplash.com/photo-1519241047957-be509d202f82?w=300'),
('Winter Jacket', 'Warm winter jacket for cold weather', 1200.00, 15, 4, 'https://images.unsplash.com/photo-1551028719-00167b16eac5?w=300'),

-- Home & Garden
('Garden Hose', 'Flexible garden hose for watering plants', 400.00, 8, 5, 'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=300'),
('Plant Pots Set', 'Set of 5 ceramic plant pots', 300.00, 12, 5, 'https://images.unsplash.com/photo-1485955900006-10f4d324d411?w=300'),
('Cleaning Supplies', 'All-purpose cleaning kit', 250.00, 20, 5, 'https://images.unsplash.com/photo-1581578731548-c6a0c3f2f2f2?w=300'),
('Kitchen Knife Set', 'Professional kitchen knife set', 500.00, 10, 5, 'https://images.unsplash.com/photo-1556909114-f6e7ad7d3136?w=300'),
('Storage Boxes', 'Plastic storage boxes for organization', 200.00, 25, 5, 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=300'),

-- Books & Media
('Programming Book', 'Learn Java programming from basics', 450.00, 15, 6, 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300'),
('Children Story Book', 'Illustrated story book for kids', 120.00, 30, 6, 'https://images.unsplash.com/photo-1544716278-ca5e3f4abd8c?w=300'),
('Educational DVD', 'Science and nature educational DVD', 200.00, 18, 6, 'https://images.unsplash.com/photo-1574375927938-d5a98e8ffe85?w=300'),
('Magazine Subscription', 'Monthly magazine subscription', 100.00, 50, 6, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300'),
('Dictionary', 'English to Hindi dictionary', 180.00, 12, 6, 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=300');

-- Insert sample admin user
INSERT INTO users (username, email, password, full_name, phone_number, role) VALUES 
('admin', 'admin@vemgalmart.com', 'admin123', 'VemgalMart Admin', '9876543210', 'ADMIN'),
('customer1', 'customer1@email.com', 'customer123', 'John Doe', '9876543211', 'CUSTOMER'),
('customer2', 'customer2@email.com', 'customer123', 'Jane Smith', '9876543212', 'CUSTOMER');
