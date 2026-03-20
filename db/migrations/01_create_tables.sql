-- =============================================================
-- Migration: 01_create_tables.sql (MySQL 8)
-- ECサイトの基本テーブル定義
-- =============================================================

CREATE TABLE IF NOT EXISTS products (
    id          VARCHAR(50) PRIMARY KEY,
    name        VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    price_yen   INT NOT NULL,
    image_url   VARCHAR(512) NOT NULL DEFAULT '',
    in_stock    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CHECK (price_yen >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS carts (
    id         VARCHAR(50) PRIMARY KEY,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS cart_items (
    id         VARCHAR(50) PRIMARY KEY,
    cart_id    VARCHAR(50) NOT NULL,
    product_id VARCHAR(50) NOT NULL,
    qty        INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_cart_items_cart
        FOREIGN KEY (cart_id) REFERENCES carts(id) ON DELETE CASCADE,
    CONSTRAINT fk_cart_items_product
        FOREIGN KEY (product_id) REFERENCES products(id),
    CHECK (qty BETWEEN 1 AND 99)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS orders (
    id                   VARCHAR(50) PRIMARY KEY,
    customer_name        VARCHAR(255) NOT NULL,
    customer_email       VARCHAR(255) NOT NULL,
    shipping_address1    VARCHAR(255) NOT NULL,
    shipping_city        VARCHAR(100) NOT NULL DEFAULT '',
    shipping_postal_code VARCHAR(20) NOT NULL DEFAULT '',
    total_yen            INT NOT NULL,
    created_at           DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (total_yen >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS order_items (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    order_id     VARCHAR(50) NOT NULL,
    product_id   VARCHAR(50) NULL,
    product_name VARCHAR(255) NOT NULL,
    price_yen    INT NOT NULL,
    qty          INT NOT NULL,
    subtotal_yen INT NOT NULL,
    CONSTRAINT fk_order_items_order
        FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_product
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
    CHECK (price_yen >= 0),
    CHECK (qty >= 1),
    CHECK (subtotal_yen >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
