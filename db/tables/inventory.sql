-- inventory_levels stores the current stock snapshot by product and location.
CREATE TABLE inventory_levels (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    location_id VARCHAR(50) NOT NULL REFERENCES locations(id), -- Ej: 'TOL-01', 'ALM-CENTRAL'
    physical_qty INT NOT NULL DEFAULT 0 CHECK (physical_qty >= 0), -- Stock real en estante
    reserved_qty INT NOT NULL DEFAULT 0 CHECK (reserved_qty >= 0), -- Apartado para pedidos mayoristas/e-commerce
    damaged_qty INT NOT NULL DEFAULT 0 CHECK (damaged_qty >= 0),  -- Merma o producto defectuoso
    shelf_location VARCHAR(50), -- Coordenadas físicas (Pasillo-Rack-Nivel)
    last_audit_date TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, location_id)
);

CREATE INDEX idx_inventory_product_location ON inventory_levels(product_id, location_id);
