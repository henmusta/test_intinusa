/*
 Navicat Premium Dump SQL

 Source Server         : mysql_xamp
 Source Server Type    : MySQL
 Source Server Version : 100427 (10.4.27-MariaDB)
 Source Host           : localhost:3306
 Source Schema         : ci3_test

 Target Server Type    : MySQL
 Target Server Version : 100427 (10.4.27-MariaDB)
 File Encoding         : 65001

 Date: 07/02/2026 19:46:15
*/

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

-- ----------------------------
-- Table structure for customers
-- ----------------------------
DROP TABLE IF EXISTS `customers`;
CREATE TABLE `customers`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_customers_code`(`code` ASC) USING BTREE,
  UNIQUE INDEX `uq_customers_phone`(`phone` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of customers
-- ----------------------------
INSERT INTO `customers` VALUES (1, 'CUST-001', 'Hendri Mustakim', '088888888', 'jakarta', '2026-02-07 13:41:08', NULL);
INSERT INTO `customers` VALUES (2, 'CUST-002', 'Mustakim Naim', '099999999', 'Tanggerang', '2026-02-07 13:41:30', NULL);

-- ----------------------------
-- Table structure for journal_lines
-- ----------------------------
DROP TABLE IF EXISTS `journal_lines`;
CREATE TABLE `journal_lines`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `journal_id` bigint UNSIGNED NOT NULL,
  `account_code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `debit` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `credit` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `line_memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_journal_lines_journal`(`journal_id` ASC) USING BTREE,
  CONSTRAINT `fk_journal_lines_journal` FOREIGN KEY (`journal_id`) REFERENCES `journals` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 13 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of journal_lines
-- ----------------------------
INSERT INTO `journal_lines` VALUES (1, 1, '0001', 'Persediaan Barang Dagang', 100000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (2, 1, '0002', 'Ekuitas Saldo Awal', 0.00, 100000.00, '');
INSERT INTO `journal_lines` VALUES (3, 2, '0001', 'Persediaan Barang Dagang', 400000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (4, 2, '0002', 'Ekuitas Saldo Awal', 0.00, 400000.00, '');
INSERT INTO `journal_lines` VALUES (5, 3, '0003', 'Kas/Bank', 50000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (6, 3, '0004', 'Pendapatan Penjualan', 0.00, 50000.00, '');
INSERT INTO `journal_lines` VALUES (7, 4, '0003', 'Kas/Bank', 10000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (8, 4, '0004', 'Pendapatan Penjualan', 0.00, 10000.00, '');
INSERT INTO `journal_lines` VALUES (9, 5, '0003', 'Kas/Bank', 0.00, 10000.00, '');
INSERT INTO `journal_lines` VALUES (10, 5, '0004', 'Pendapatan Penjualan', 10000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (11, 6, '0003', 'Kas/Bank', 20000.00, 0.00, '');
INSERT INTO `journal_lines` VALUES (12, 6, '0004', 'Pendapatan Penjualan', 0.00, 20000.00, '');

-- ----------------------------
-- Table structure for journals
-- ----------------------------
DROP TABLE IF EXISTS `journals`;
CREATE TABLE `journals`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `journal_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `journal_date` date NOT NULL,
  `ref_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ref_id` bigint UNSIGNED NOT NULL,
  `memo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_journals_no`(`journal_no` ASC) USING BTREE,
  INDEX `idx_journals_ref`(`ref_type` ASC, `ref_id` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 7 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of journals
-- ----------------------------
INSERT INTO `journals` VALUES (1, 'JV-INVENTORY-20260207134029', '2026-02-07', 'PRODUCT', 1, 'produk: Saldo awal stok produk: Dummy 1', '2026-02-07 13:40:29');
INSERT INTO `journals` VALUES (2, 'JV-INVENTORY-20260207134044', '2026-02-07', 'PRODUCT', 2, 'produk: Saldo awal stok produk: Dummy 2', '2026-02-07 13:40:44');
INSERT INTO `journals` VALUES (3, 'J-SALES-20260207134243', '2026-02-07', 'SALES', 1, 'Sales: SALE-001', '2026-02-07 13:42:43');
INSERT INTO `journals` VALUES (4, 'J-SALES-20260207134315', '2026-02-07', 'SALES', 2, 'Sales: SALE-002', '2026-02-07 13:43:15');
INSERT INTO `journals` VALUES (5, 'J-SALES_CANCEL-20260207134322', '2026-02-07', 'SALES_CANCEL', 2, 'Sales: SALE-002', '2026-02-07 13:43:22');
INSERT INTO `journals` VALUES (6, 'J-SALES-20260207134343', '2026-02-07', 'SALES', 3, 'Sales: SALE-003', '2026-02-07 13:43:43');

-- ----------------------------
-- Table structure for products
-- ----------------------------
DROP TABLE IF EXISTS `products`;
CREATE TABLE `products`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `stock` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_products_code`(`code` ASC) USING BTREE
) ENGINE = InnoDB AUTO_INCREMENT = 3 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of products
-- ----------------------------
INSERT INTO `products` VALUES (1, 'PRD-001', 'Dummy 1', 10000.00, 9.00, 1, '2026-02-07 13:40:29', '2026-02-07 19:43:22');
INSERT INTO `products` VALUES (2, 'PRD-002', 'Dummy 2', 20000.00, 17.00, 1, '2026-02-07 13:40:44', '2026-02-07 19:43:43');

-- ----------------------------
-- Table structure for sales
-- ----------------------------
DROP TABLE IF EXISTS `sales`;
CREATE TABLE `sales`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sales_no` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sales_date` date NOT NULL,
  `customer_id` bigint UNSIGNED NOT NULL,
  `status` enum('OPEN','POSTED','CANCELED') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'OPEN',
  `total` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NULL DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP,
  `canceled_at` datetime NULL DEFAULT NULL,
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE INDEX `uq_sales_salesno`(`sales_no` ASC) USING BTREE,
  INDEX `idx_sales_customer`(`customer_id` ASC) USING BTREE,
  CONSTRAINT `fk_sales_customer` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 4 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sales
-- ----------------------------
INSERT INTO `sales` VALUES (1, 'SALE-001', '2026-02-07', 1, 'POSTED', 50000.00, 'Sales', '2026-02-07 13:42:43', '2026-02-07 13:42:43', NULL);
INSERT INTO `sales` VALUES (2, 'SALE-002', '2026-02-07', 1, 'CANCELED', 10000.00, 'Sales', '2026-02-07 13:43:15', '2026-02-07 13:43:22', NULL);
INSERT INTO `sales` VALUES (3, 'SALE-003', '2026-02-07', 2, 'POSTED', 20000.00, 'Sales', '2026-02-07 13:43:43', '2026-02-07 13:43:43', NULL);

-- ----------------------------
-- Table structure for sales_items
-- ----------------------------
DROP TABLE IF EXISTS `sales_items`;
CREATE TABLE `sales_items`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `sales_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `price` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `qty` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `subtotal` decimal(18, 2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_sales_items_sales`(`sales_id` ASC) USING BTREE,
  INDEX `idx_sales_items_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_sales_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_sales_items_sales` FOREIGN KEY (`sales_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 5 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of sales_items
-- ----------------------------
INSERT INTO `sales_items` VALUES (1, 1, 1, 10000.00, 1.00, 10000.00);
INSERT INTO `sales_items` VALUES (2, 1, 2, 20000.00, 2.00, 40000.00);
INSERT INTO `sales_items` VALUES (3, 2, 1, 10000.00, 1.00, 10000.00);
INSERT INTO `sales_items` VALUES (4, 3, 2, 20000.00, 1.00, 20000.00);

-- ----------------------------
-- Table structure for stock_movements
-- ----------------------------
DROP TABLE IF EXISTS `stock_movements`;
CREATE TABLE `stock_movements`  (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `movement_date` datetime NOT NULL DEFAULT current_timestamp(),
  `ref_type` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ref_id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `movement_type` enum('IN','OUT') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `qty` decimal(18, 2) NOT NULL DEFAULT 0.00,
  `note` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NULL DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`) USING BTREE,
  INDEX `idx_stock_ref`(`ref_type` ASC, `ref_id` ASC) USING BTREE,
  INDEX `idx_stock_product`(`product_id` ASC) USING BTREE,
  CONSTRAINT `fk_stock_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE = InnoDB AUTO_INCREMENT = 8 CHARACTER SET = utf8mb4 COLLATE = utf8mb4_unicode_ci ROW_FORMAT = Dynamic;

-- ----------------------------
-- Records of stock_movements
-- ----------------------------
INSERT INTO `stock_movements` VALUES (1, '2026-02-07 13:40:29', 'PRODUK', 0, 1, 'IN', 10.00, 'add produk', '2026-02-07 13:40:29');
INSERT INTO `stock_movements` VALUES (2, '2026-02-07 13:40:44', 'PRODUK', 0, 2, 'IN', 20.00, 'add produk', '2026-02-07 13:40:44');
INSERT INTO `stock_movements` VALUES (3, '2026-02-07 13:42:43', 'SALES', 0, 1, 'OUT', -1.00, 'Sales Produk', '2026-02-07 13:42:43');
INSERT INTO `stock_movements` VALUES (4, '2026-02-07 13:42:43', 'SALES', 0, 2, 'OUT', -2.00, 'Sales Produk', '2026-02-07 13:42:43');
INSERT INTO `stock_movements` VALUES (5, '2026-02-07 13:43:15', 'SALES', 0, 1, 'OUT', -1.00, 'Sales Produk', '2026-02-07 13:43:15');
INSERT INTO `stock_movements` VALUES (6, '2026-02-07 13:43:22', 'SALES_CANCEL', 0, 1, 'IN', 1.00, 'Sales Cancel Produk', '2026-02-07 13:43:22');
INSERT INTO `stock_movements` VALUES (7, '2026-02-07 13:43:43', 'SALES', 0, 2, 'OUT', -1.00, 'Sales Produk', '2026-02-07 13:43:43');

SET FOREIGN_KEY_CHECKS = 1;
