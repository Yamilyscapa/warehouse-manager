CREATE TYPE po_status AS ENUM ('DRAFT', 'SENT', 'PARTIAL', 'RECEIVED', 'CANCELLED');

CREATE TABLE purchase_orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    supplier_id UUID NOT NULL REFERENCES suppliers(id),
    status po_status NOT NULL DEFAULT 'DRAFT',
    total_amount DECIMAL(19,4) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    expected_delivery_date DATE,
    actual_delivery_date DATE, -- Aquí calcularemos el 'Lead Time' real vs prometido
    created_by UUID, -- v1: nullable until an application user table exists
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE purchase_order_items (
    po_id UUID NOT NULL REFERENCES purchase_orders(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id),
    quantity_ordered INT NOT NULL CHECK (quantity_ordered > 0),
    quantity_received INT NOT NULL DEFAULT 0 CHECK (
        quantity_received >= 0 AND quantity_received <= quantity_ordered
    ),
    unit_cost_at_order DECIMAL(19,4) NOT NULL CHECK (unit_cost_at_order >= 0),
    PRIMARY KEY (po_id, product_id)
);
