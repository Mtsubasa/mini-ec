-- =============================================================
-- Seed: 02_mock_data.sql (MySQL 8)
-- 開発・デモ用モックデータ
-- =============================================================

INSERT INTO products (id, name, description, price_yen, image_url, in_stock) VALUES
('p_001', 'Basic T-Shirt',    'Cotton 100%',                          1980,  'https://placehold.co/400x400?text=T-Shirt',    TRUE),
('p_002', 'Denim Jeans',      'Slim fit',                             5980,  'https://placehold.co/400x400?text=Jeans',      TRUE),
('p_003', 'Running Shoes',    'Lightweight',                          7980,  'https://placehold.co/400x400?text=Shoes',      TRUE),
('p_004', 'Hoodie',           'Warm and cozy pullover hoodie',        3980,  'https://placehold.co/400x400?text=Hoodie',     TRUE),
('p_005', 'Sneakers',         'Casual everyday sneakers',             6480,  'https://placehold.co/400x400?text=Sneakers',   TRUE),
('p_006', 'Cap',              'Adjustable baseball cap',              1480,  'https://placehold.co/400x400?text=Cap',        TRUE),
('p_007', 'Backpack',         '20L daypack with laptop sleeve',       8980,  'https://placehold.co/400x400?text=Backpack',   TRUE),
('p_008', 'Socks (3-pack)',   'Comfortable cotton socks',              780,  'https://placehold.co/400x400?text=Socks',      TRUE),
('p_009', 'Polo Shirt',       'Classic fit polo shirt',               2980,  'https://placehold.co/400x400?text=Polo',       TRUE),
('p_010', 'Chino Pants',      'Straight fit chino trousers',          4980,  'https://placehold.co/400x400?text=Chino',      FALSE),
('p_011', 'Leather Belt',     'Genuine leather, 110cm',               2480,  'https://placehold.co/400x400?text=Belt',       TRUE),
('p_012', 'Cardigan',         'Soft knit, unisex',                    4280,  'https://placehold.co/400x400?text=Cardigan',   TRUE),
('p_013', 'Down Jacket',      'Lightweight down, packable',          12980,  'https://placehold.co/400x400?text=Down',       TRUE),
('p_014', 'Dress Shirt',      'Wrinkle-resistant, regular fit',       3980,  'https://placehold.co/400x400?text=Shirt',      TRUE),
('p_015', 'Beanie',           'Warm rib knit beanie',                  980,  'https://placehold.co/400x400?text=Beanie',     TRUE),
('p_016', 'Sports Bottle',    '600ml, BPA-free',                      1280,  'https://placehold.co/400x400?text=Bottle',     TRUE),
('p_017', 'Yoga Mat',         'Non-slip, 6mm',                        2980,  'https://placehold.co/400x400?text=Yoga+Mat',   TRUE),
('p_018', 'Wireless Earbuds', 'Noise reduction, 20h battery',         8980,  'https://placehold.co/400x400?text=Earbuds',    TRUE),
('p_019', 'Sunglasses',       'UV400, polarized lenses',              3480,  'https://placehold.co/400x400?text=Sunglasses', TRUE),
('p_020', 'Wrist Watch',      'Minimal design, water-resistant',      7980,  'https://placehold.co/400x400?text=Watch',      TRUE),
('p_021', 'Laptop Sleeve',    '13-inch, padded',                      2580,  'https://placehold.co/400x400?text=Sleeve',     TRUE),
('p_022', 'Canvas Tote',      'A4 size, inner pocket',                1680,  'https://placehold.co/400x400?text=Tote',       TRUE),
('p_023', 'Training Shorts',  'Quick-dry, 2-in-1',                    2480,  'https://placehold.co/400x400?text=Shorts',     TRUE),
('p_024', 'Rain Jacket',      'Waterproof, breathable',               6980,  'https://placehold.co/400x400?text=Rain+Jacket', FALSE),
('p_025', 'Gift Card',        'Digital code, 3,000 yen',              3000,  'https://placehold.co/400x400?text=Gift+Card',  TRUE)
ON DUPLICATE KEY UPDATE id = id;

INSERT INTO carts (id) VALUES
('default'),
('cart_demo_1'),
('cart_demo_2'),
('cart_demo_3')
ON DUPLICATE KEY UPDATE id = id;

INSERT INTO cart_items (id, cart_id, product_id, qty) VALUES
('ci_1',  'default',     'p_001', 2),
('ci_2',  'default',     'p_003', 1),
('ci_3',  'cart_demo_1', 'p_004', 1),
('ci_4',  'cart_demo_1', 'p_007', 1),
('ci_5',  'cart_demo_1', 'p_008', 3),
('ci_6',  'cart_demo_2', 'p_012', 1),
('ci_7',  'cart_demo_2', 'p_015', 2),
('ci_8',  'cart_demo_2', 'p_021', 1),
('ci_9',  'cart_demo_3', 'p_018', 1),
('ci_10', 'cart_demo_3', 'p_016', 2),
('ci_11', 'cart_demo_3', 'p_006', 1)
ON DUPLICATE KEY UPDATE id = id;

INSERT INTO orders (
    id, customer_name, customer_email, shipping_address1,
    shipping_city, shipping_postal_code, total_yen, created_at
) VALUES
('o_0001', '山田 太郎', 'taro@example.com',                  '渋谷区桜丘町1-1',          '東京都', '150-0031', 11940, DATE_SUB(NOW(), INTERVAL 10 DAY)),
('o_0002', '鈴木 花子', 'hanako@example.com',               '中央区銀座2-5',            '東京都', '104-0061',  5980, DATE_SUB(NOW(), INTERVAL 3 DAY)),
('o_0003', '佐藤 健',   'ken@example.com',                  '大阪市北区梅田3-1',        '大阪府', '530-0001', 14440, DATE_SUB(NOW(), INTERVAL 1 DAY)),
('o_0004', '田中 一郎', 'ichiro.tanaka@example.com',        '横浜市西区みなとみらい1-1', '神奈川県', '220-0012', 10540, DATE_SUB(NOW(), INTERVAL 20 DAY)),
('o_0005', '高橋 美咲', 'misaki.takahashi@example.com',     '名古屋市中区栄3-3',        '愛知県', '460-0008',  7960, DATE_SUB(NOW(), INTERVAL 14 DAY)),
('o_0006', '伊藤 玲奈', 'reina.ito@example.com',            '札幌市中央区北1条西2-2',   '北海道', '060-0001',  6940, DATE_SUB(NOW(), INTERVAL 7 DAY)),
('o_0007', '小林 翔',   'sho.kobayashi@example.com',        '福岡市博多区博多駅前1-9',  '福岡県', '812-0011',  6760, DATE_SUB(NOW(), INTERVAL 5 DAY)),
('o_0008', '渡辺 彩',   'aya.watanabe@example.com',         '京都市下京区四条通2-8',    '京都府', '600-8001',  1760, DATE_SUB(NOW(), INTERVAL 2 DAY)),
('o_0009', '中村 拓海', 'takumi.nakamura@example.com',      '千葉市美浜区ひび野2-1',    '千葉県', '261-0021', 20940, DATE_SUB(NOW(), INTERVAL 18 HOUR)),
('o_0010', '加藤 奈々', 'nana.kato@example.com',            '渋谷区神南1-10',            '東京都', '150-0041', 14520, DATE_SUB(NOW(), INTERVAL 6 HOUR))
ON DUPLICATE KEY UPDATE id = id;

INSERT INTO order_items (order_id, product_id, product_name, price_yen, qty, subtotal_yen) VALUES
('o_0001', 'p_001', 'Basic T-Shirt',    1980, 2,  3960),
('o_0001', 'p_003', 'Running Shoes',    7980, 1,  7980),
('o_0002', 'p_002', 'Denim Jeans',      5980, 1,  5980),
('o_0003', 'p_004', 'Hoodie',           3980, 2,  7960),
('o_0003', 'p_005', 'Sneakers',         6480, 1,  6480),
('o_0004', 'p_007', 'Backpack',         8980, 1,  8980),
('o_0004', 'p_008', 'Socks (3-pack)',    780, 2,  1560),
('o_0005', 'p_009', 'Polo Shirt',       2980, 1,  2980),
('o_0005', 'p_010', 'Chino Pants',      4980, 1,  4980),
('o_0006', 'p_006', 'Cap',              1480, 2,  2960),
('o_0006', 'p_004', 'Hoodie',           3980, 1,  3980),
('o_0007', 'p_011', 'Leather Belt',     2480, 1,  2480),
('o_0007', 'p_012', 'Cardigan',         4280, 1,  4280),
('o_0008', 'p_015', 'Beanie',            980, 1,   980),
('o_0008', 'p_008', 'Socks (3-pack)',    780, 1,   780),
('o_0009', 'p_013', 'Down Jacket',     12980, 1, 12980),
('o_0009', 'p_005', 'Sneakers',         6480, 1,  6480),
('o_0009', 'p_006', 'Cap',              1480, 1,  1480),
('o_0010', 'p_018', 'Wireless Earbuds', 8980, 1,  8980),
('o_0010', 'p_021', 'Laptop Sleeve',    2580, 1,  2580),
('o_0010', 'p_016', 'Sports Bottle',    1280, 1,  1280),
('o_0010', 'p_022', 'Canvas Tote',      1680, 1,  1680);
