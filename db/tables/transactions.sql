CREATE TYPE transaction_type AS ENUM ('SALE', 'RESTOCK', 'RETURN', 'DAMAGE_ADJUSTMENT', 'RESERVATION');

-- ledger_transactions stores the immutable stock movement history.
CREATE TABLE ledger_transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(id),
    type transaction_type NOT NULL,
    quantity INT NOT NULL CHECK (quantity <> 0), -- Positivo para entradas, negativo para salidas
    unit_price DECIMAL(19,4) CHECK (unit_price IS NULL OR unit_price >= 0), -- Precio al momento de la transacción
    total_value DECIMAL(19,4) GENERATED ALWAYS AS (quantity * unit_price) STORED,
    location_id VARCHAR(50) NOT NULL REFERENCES locations(id),
    reference_id VARCHAR(100), -- ID de factura, ticket o pedido
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_ledger_product_date ON ledger_transactions(product_id, created_at);
