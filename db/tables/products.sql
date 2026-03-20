CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT, -- Crucial para el contexto semántico de la IA
    category VARCHAR(100),
    segment VARCHAR(100),
    tier VARCHAR(20) CHECK (tier IN ('Economy', 'Mid', 'Premium')),
    reorder_point INT NOT NULL DEFAULT 0 CHECK (reorder_point >= 0),
    optimal_stock INT NOT NULL DEFAULT 0 CHECK (optimal_stock >= 0),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_sku ON products(sku);
