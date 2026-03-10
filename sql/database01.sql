-- CI3 Programmer Test DB Schema
-- Database: ci3_test
-- Engine: InnoDB, charset utf8mb4

CREATE DATABASE IF NOT EXISTS ci3_test CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ci3_test;

-- Customers
CREATE TABLE IF NOT EXISTS customers (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(50) NOT NULL,
  name VARCHAR(150) NOT NULL,
  phone VARCHAR(30) NOT NULL,
  address VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_customers_code (code),
  UNIQUE KEY uq_customers_phone (phone)
) ENGINE=InnoDB;

-- Products
CREATE TABLE IF NOT EXISTS products (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  code VARCHAR(50) NOT NULL,
  name VARCHAR(150) NOT NULL,
  price DECIMAL(18,2) NOT NULL DEFAULT 0,
  stock DECIMAL(18,2) NOT NULL DEFAULT 0,
  is_active TINYINT(1) NOT NULL DEFAULT 1,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_products_code (code)
) ENGINE=InnoDB;

-- Sales header
CREATE TABLE IF NOT EXISTS sales (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sales_no VARCHAR(50) NOT NULL,
  sales_date DATE NOT NULL,
  customer_id BIGINT UNSIGNED NOT NULL,
  status ENUM('OPEN','POSTED','CANCELED') NOT NULL DEFAULT 'OPEN',
  total DECIMAL(18,2) NOT NULL DEFAULT 0,
  notes VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  canceled_at DATETIME NULL,
  PRIMARY KEY (id),
  UNIQUE KEY uq_sales_salesno (sales_no),
  KEY idx_sales_customer (customer_id),
  CONSTRAINT fk_sales_customer FOREIGN KEY (customer_id) REFERENCES customers(id)
) ENGINE=InnoDB;

-- Sales items
CREATE TABLE IF NOT EXISTS sales_items (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  sales_id BIGINT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  price DECIMAL(18,2) NOT NULL DEFAULT 0,
  qty DECIMAL(18,2) NOT NULL DEFAULT 0,
  subtotal DECIMAL(18,2) NOT NULL DEFAULT 0,
  PRIMARY KEY (id),
  KEY idx_sales_items_sales (sales_id),
  KEY idx_sales_items_product (product_id),
  CONSTRAINT fk_sales_items_sales FOREIGN KEY (sales_id) REFERENCES sales(id) ON DELETE CASCADE,
  CONSTRAINT fk_sales_items_product FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;

-- Stock movements
CREATE TABLE IF NOT EXISTS stock_movements (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  movement_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ref_type VARCHAR(30) NOT NULL, -- e.g. 'SALES', 'SALES_CANCEL'
  ref_id BIGINT UNSIGNED NOT NULL,
  product_id BIGINT UNSIGNED NOT NULL,
  movement_type ENUM('IN','OUT') NOT NULL,
  qty DECIMAL(18,2) NOT NULL DEFAULT 0,
  note VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  KEY idx_stock_ref (ref_type, ref_id),
  KEY idx_stock_product (product_id),
  CONSTRAINT fk_stock_product FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB;

-- Journal header
CREATE TABLE IF NOT EXISTS journals (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  journal_no VARCHAR(50) NOT NULL,
  journal_date DATE NOT NULL,
  ref_type VARCHAR(30) NOT NULL, -- e.g. 'SALES', 'SALES_CANCEL'
  ref_id BIGINT UNSIGNED NOT NULL,
  memo VARCHAR(255) NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY uq_journals_no (journal_no),
  KEY idx_journals_ref (ref_type, ref_id)
) ENGINE=InnoDB;

-- Journal lines
CREATE TABLE IF NOT EXISTS journal_lines (
  id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  journal_id BIGINT UNSIGNED NOT NULL,
  account_code VARCHAR(30) NOT NULL, -- bebas sesuai mapping kandidat
  account_name VARCHAR(100) NULL,
  debit DECIMAL(18,2) NOT NULL DEFAULT 0,
  credit DECIMAL(18,2) NOT NULL DEFAULT 0,
  line_memo VARCHAR(255) NULL,
  PRIMARY KEY (id),
  KEY idx_journal_lines_journal (journal_id),
  CONSTRAINT fk_journal_lines_journal FOREIGN KEY (journal_id) REFERENCES journals(id) ON DELETE CASCADE
) ENGINE=InnoDB;

