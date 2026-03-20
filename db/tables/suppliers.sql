CREATE TABLE suppliers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    global_reliability_score DECIMAL(3,2) NOT NULL DEFAULT 1.00 CHECK (
        global_reliability_score >= 0.00 AND global_reliability_score <= 1.00
    ), -- Puntaje de 0.00 a 1.00
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
