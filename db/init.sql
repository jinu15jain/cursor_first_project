-- Create enum types aligned with proto concepts
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'unit') THEN
    CREATE TYPE unit AS ENUM (
      'UNIT_UNSPECIFIED',
      'UNIT_PIECE',
      'UNIT_GRAM',
      'UNIT_KILOGRAM',
      'UNIT_MILLILITER',
      'UNIT_LITER'
    );
  END IF;

  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'tax_type') THEN
    CREATE TYPE tax_type AS ENUM (
      'TAX_TYPE_UNSPECIFIED',
      'TAX_TYPE_VAT',
      'TAX_TYPE_GST',
      'TAX_TYPE_SALES_TAX'
    );
  END IF;
END$$;

-- For local/dev, ensure any old normalized tables are dropped so we can
-- store the entire order document in a single table.
DROP TABLE IF EXISTS order_item_taxes CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;

-- Orders table: one row per order, entire payload as document
CREATE TABLE IF NOT EXISTS orders (
  id          UUID PRIMARY KEY,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),

   -- Core scalar fields for querying/filtering
  user_id     TEXT NOT NULL,
  order_state TEXT NOT NULL,

  -- User/customer metadata (IDs, email, address, etc.)
  user_metadata JSONB NOT NULL,

  -- Full order data stored as JSONB (items, pricing, quantities, totals, etc.)
  order_payload JSONB NOT NULL
);

