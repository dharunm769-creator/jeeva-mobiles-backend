CREATE TABLE IF NOT EXISTS products (
 id SERIAL PRIMARY KEY, name VARCHAR(160) NOT NULL, brand VARCHAR(80) NOT NULL,
 description TEXT NOT NULL DEFAULT '', price_paise INTEGER NOT NULL CHECK(price_paise>=0),
 image_url TEXT NOT NULL DEFAULT '', stock INTEGER NOT NULL DEFAULT 0 CHECK(stock>=0),
 featured BOOLEAN NOT NULL DEFAULT FALSE, active BOOLEAN NOT NULL DEFAULT TRUE,
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS orders (
 id BIGSERIAL PRIMARY KEY, order_number VARCHAR(32) UNIQUE NOT NULL,
 customer_name VARCHAR(120) NOT NULL, phone VARCHAR(20) NOT NULL, email VARCHAR(254),
 address TEXT NOT NULL, city VARCHAR(100) NOT NULL, postal_code VARCHAR(12) NOT NULL,
 notes TEXT NOT NULL DEFAULT '', subtotal_paise INTEGER NOT NULL CHECK(subtotal_paise>=0),
 status VARCHAR(24) NOT NULL DEFAULT 'placed' CHECK(status IN ('placed','confirmed','packed','shipped','delivered','cancelled')),
 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
CREATE TABLE IF NOT EXISTS order_items (
 id BIGSERIAL PRIMARY KEY, order_id BIGINT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
 product_id INTEGER REFERENCES products(id) ON DELETE SET NULL, product_name VARCHAR(160) NOT NULL,
 unit_price_paise INTEGER NOT NULL, quantity INTEGER NOT NULL CHECK(quantity>0), line_total_paise INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_orders_created ON orders(created_at DESC);
