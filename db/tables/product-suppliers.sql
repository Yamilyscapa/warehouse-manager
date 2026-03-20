CREATE TABLE product_suppliers (
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    supplier_id UUID NOT NULL REFERENCES suppliers(id) ON DELETE CASCADE,
    current_unit_cost DECIMAL(19,4) NOT NULL CHECK (current_unit_cost >= 0),
    currency VARCHAR(3) NOT NULL DEFAULT 'MXN' CHECK (char_length(currency) = 3),
    lead_time_days INT NOT NULL CHECK (lead_time_days >= 0),
    moq INT NOT NULL DEFAULT 1 CHECK (moq > 0), -- Minimum Order Quantity
    is_preferred BOOLEAN NOT NULL DEFAULT false,
    PRIMARY KEY (product_id, supplier_id)
);

CREATE INDEX idx_prod_supp_cost ON product_suppliers(current_unit_cost);
