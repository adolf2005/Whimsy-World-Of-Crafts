-- ============================================================
-- WHIMSY WORLD OF CRAFTS — DATABASE
-- ============================================================
CREATE DATABASE IF NOT EXISTS whimsy_world
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE whimsy_world;

-- ---------- PRODUCTS ----------
CREATE TABLE products (
  id            INT AUTO_INCREMENT PRIMARY KEY,
  sku           VARCHAR(20)  NOT NULL UNIQUE,
  name          VARCHAR(150) NOT NULL,
  category      ENUM('diary','crochet','accessory') NOT NULL,
  audience      ENUM('boys','girls','unisex') NOT NULL DEFAULT 'unisex',
  description   TEXT,
  sizes         VARCHAR(255) NOT NULL,
  price         DECIMAL(10,2) NOT NULL,
  image_url     VARCHAR(500) NOT NULL,
  stock         INT DEFAULT 50,
  is_custom     TINYINT(1) DEFAULT 1,
  created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  INDEX idx_category (category),
  INDEX idx_audience (audience)
);

-- ---------- ORDERS ----------
CREATE TABLE orders (
  id              INT AUTO_INCREMENT PRIMARY KEY,
  order_ref       VARCHAR(30) NOT NULL UNIQUE,
  customer_name   VARCHAR(120),
  customer_phone  VARCHAR(30),
  customer_email  VARCHAR(150),
  total_amount    DECIMAL(10,2) NOT NULL,
  status          ENUM('pending','confirmed','made','delivered','cancelled')
                  DEFAULT 'pending',
  channel         ENUM('whatsapp','website') DEFAULT 'whatsapp',
  notes           TEXT,
  created_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ---------- ORDER ITEMS ----------
CREATE TABLE order_items (
  id          INT AUTO_INCREMENT PRIMARY KEY,
  order_id    INT NOT NULL,
  product_id  INT NOT NULL,
  quantity    INT NOT NULL DEFAULT 1,
  unit_price  DECIMAL(10,2) NOT NULL,
  size_chosen VARCHAR(60),
  custom_name VARCHAR(100),
  FOREIGN KEY (order_id)   REFERENCES orders(id)   ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT
);

-- ============================================================
-- SEED DATA — REAL PRODUCTS
-- ============================================================
INSERT INTO products
(sku, name, category, audience, description, sizes, price, image_url) VALUES
-- Diaries
('DIA-01','Adventure Cover Diary','diary','boys',
 'Hardcover diary with a rugged adventure print — custom name on the front.',
 'A5 · A6', 180.00,
 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdwtZbS7njEsD52iIqH4lPSey7URTzGUjEPVa9jWRG1g&s=10'),

('DIA-02','Unicorn Dream Diary','diary','girls',
 'Soft pastel cover with a unicorn design, personalised for your little one.',
 'A5 · A6 · B6', 180.00,
 'https://images.unsplash.com/photo-1544947950-fa07a98d237f?auto=format&fit=crop&w=800&q=80'),

('DIA-03','Dino Sketch Diary','diary','boys',
 'Dinosaur-themed diary with blank sketch pages — great for boys.',
 'A5', 200.00,
 'https://images.unsplash.com/photo-1519682337058-a94d519337bc?auto=format&fit=crop&w=800&q=80'),

('DIA-04','Floral Secret Diary','diary','girls',
 'Fabric-bound floral diary with a lock clasp and name embossing.',
 'A6 · B6', 190.00,
 'https://images.unsplash.com/photo-1512820790803-83ca734da794?auto=format&fit=crop&w=800&q=80'),

('DIA-05','Space Explorer Diary','diary','unisex',
 'Galaxy cover diary with glow stars and a custom name plate.',
 'A5 · A6', 195.00,
 'https://images.unsplash.com/photo-1495446815901-a7297e633e8d?auto=format&fit=crop&w=800&q=80'),

-- Crochet clothes
('CRO-01','Boys Crochet Hoodie','crochet','boys',
 'Chunky handmade hoodie in your choice of colour. Warm and hard-wearing.',
 '2–3Y · 4–5Y · 6–7Y · 8–9Y', 450.00,
 'https://images.unsplash.com/photo-1519235106638-30cc49b5dbc5?auto=format&fit=crop&w=800&q=80'),

('CRO-02','Girls Crochet Cardigan','crochet','girls',
 'Soft open-knit cardigan with wooden buttons — made to order.',
 '2–3Y · 4–5Y · 6–7Y · 8–9Y', 420.00,
 'https://images.unsplash.com/photo-1622290291468-a28f7a7dc6a8?auto=format&fit=crop&w=800&q=80'),

('CRO-03','Crochet Bucket Hat','crochet','unisex',
 'Breathable sun hat for boys and girls, in any colour you like.',
 'S · M · L', 150.00,
 'https://images.unsplash.com/photo-1533055640609-24b498dfd74c?auto=format&fit=crop&w=800&q=80'),

('CRO-04','Baby Crochet Booties','crochet','unisex',
 'Soft newborn booties — a favourite for baby showers and gifts.',
 '0–3M · 3–6M · 6–12M', 120.00,
 'https://images.unsplash.com/photo-1591195853828-11db59a44f6b?auto=format&fit=crop&w=800&q=80'),

-- Accessories
('ACC-01','Crochet Scrunchie Set','accessory','girls',
 'Set of three handmade scrunchies in coordinating colours.',
 'One Size', 80.00,
 'https://images.unsplash.com/photo-1606760227091-3dd870d97f1d?auto=format&fit=crop&w=800&q=80'),

('ACC-02','Crochet Headband','accessory','girls',
 'Stretchy crochet headband for girls — ear-warming and cute.',
 'Child · Teen · Adult', 95.00,
 'https://images.unsplash.com/photo-1520903920243-00d872a2d1c9?auto=format&fit=crop&w=800&q=80'),

('ACC-03','Crochet Beanie','accessory','boys',
 'Warm ribbed beanie for boys — choose your colour.',
 'Child · Teen · Adult', 130.00,
 'https://images.unsplash.com/photo-1576871337622-98d48d1cf531?auto=format&fit=crop&w=800&q=80');
