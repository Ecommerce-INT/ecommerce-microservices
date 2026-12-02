-- Run with psql on PostgreSQL 18 after restoring the existing service databases.
-- Existing integer primary keys and API identifiers remain unchanged.
\set ON_ERROR_STOP on

\connect authservice
BEGIN;
ALTER TABLE users ADD COLUMN IF NOT EXISTS user_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect inventoryservice
BEGIN;
ALTER TABLE inventory ADD COLUMN IF NOT EXISTS inventory_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect mediaservice
BEGIN;
ALTER TABLE media ADD COLUMN IF NOT EXISTS file_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect notificationservice
BEGIN;
ALTER TABLE notifications ADD COLUMN IF NOT EXISTS notification_uuid UUID DEFAULT uuidv7();
ALTER TABLE payment_notifications ADD COLUMN IF NOT EXISTS notification_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect orderservice
BEGIN;
ALTER TABLE carts ADD COLUMN IF NOT EXISTS cart_uuid UUID DEFAULT uuidv7();
ALTER TABLE orders ADD COLUMN IF NOT EXISTS order_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect paymentservice
BEGIN;
ALTER TABLE payments ADD COLUMN IF NOT EXISTS payment_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect productservice
BEGIN;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS category_uuid UUID DEFAULT uuidv7();
ALTER TABLE products ADD COLUMN IF NOT EXISTS product_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect promotionservice
BEGIN;
ALTER TABLE promotion ADD COLUMN IF NOT EXISTS promotion_uuid UUID DEFAULT uuidv7();
ALTER TABLE tax_class ADD COLUMN IF NOT EXISTS tax_class_uuid UUID DEFAULT uuidv7();
ALTER TABLE tax_rate ADD COLUMN IF NOT EXISTS tax_rate_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect ratingservice
BEGIN;
ALTER TABLE rating ADD COLUMN IF NOT EXISTS review_uuid UUID DEFAULT uuidv7();
COMMIT;

\connect shippingservice
BEGIN;
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS item_uuid UUID DEFAULT uuidv7();
COMMIT;
