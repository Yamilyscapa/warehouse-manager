CREATE TABLE ai_insights (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(id),
    insight_type VARCHAR(50) NOT NULL, -- 'STOCK_OUT_WARNING', 'CASH_FLOW_ADVICE', 'SUPPLIER_RECO'
    message TEXT NOT NULL,
    data_snapshot JSONB, -- Guardamos los números exactos en los que se basó la IA
    is_actioned BOOLEAN NOT NULL DEFAULT false, -- ¿El usuario siguió el consejo?
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);
