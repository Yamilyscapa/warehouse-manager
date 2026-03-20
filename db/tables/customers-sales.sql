CREATE TABLE customers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    company_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50), -- RFC/NIT/CIF
    credit_limit DECIMAL(19,4) NOT NULL DEFAULT 0 CHECK (credit_limit >= 0),
    customer_tier VARCHAR(20) NOT NULL DEFAULT 'STANDARD' CHECK (
        customer_tier IN ('STANDARD', 'VIP', 'WHOLESALE', 'RETAIL')
    ), -- VIP, WHOLESALE, RETAIL
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales_orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(id),
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' CHECK (
        status IN ('PENDING', 'RESERVED', 'SHIPPED', 'PAID')
    ), -- PENDING, RESERVED, SHIPPED, PAID
    total_amount DECIMAL(19,4) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    location_id VARCHAR(50) NOT NULL REFERENCES locations(id),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
