-- Create table for customer care emails

CREATE TABLE IF NOT EXISTS public.customer_care_emails (
    email_id VARCHAR(255) PRIMARY KEY NOT NULL,
    customer_id VARCHAR(255) NOT NULL,
    email_subject VARCHAR(500),
    email_body TEXT,
    sender_email VARCHAR(255) NOT NULL,
    received_date TIMESTAMP NOT NULL,
    processed_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'received',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_status CHECK (status IN ('received', 'processed', 'archived'))
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_customer_id ON public.customer_care_emails(customer_id);
CREATE INDEX IF NOT EXISTS idx_received_date ON public.customer_care_emails(received_date);
CREATE INDEX IF NOT EXISTS idx_status ON public.customer_care_emails(status);

-- Create table audit log
CREATE TABLE IF NOT EXISTS public.customer_care_emails_audit (
    audit_id SERIAL PRIMARY KEY,
    email_id VARCHAR(255),
    operation VARCHAR(10),
    old_status VARCHAR(50),
    new_status VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(255) DEFAULT 'system'
);

-- Sequence for audit tracking
CREATE SEQUENCE IF NOT EXISTS customer_care_emails_audit_seq;
