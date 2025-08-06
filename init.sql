-- Create database schema
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- Shoes table
CREATE TABLE IF NOT EXISTS shoes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    type VARCHAR(50) NOT NULL CHECK (type IN ('sandalia', 'sapato', 'bota', 'tenis')),
    original_price DECIMAL(10,2) NOT NULL,
    sale_price DECIMAL(10,2) NOT NULL,
    image_url TEXT,
    available_sizes TEXT[] NOT NULL DEFAULT '{}',
    color VARCHAR(100) NOT NULL,
    collection VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create index for better performance
CREATE INDEX IF NOT EXISTS idx_shoes_type ON shoes(type);
CREATE INDEX IF NOT EXISTS idx_shoes_price ON shoes(sale_price);
CREATE INDEX IF NOT EXISTS idx_shoes_created_at ON shoes(created_at DESC);

-- Insert sample data
INSERT INTO shoes (name, type, original_price, sale_price, image_url, available_sizes, color, collection) VALUES
('Melissa Towny + Steal The Look', 'sandalia', 199.90, 139.93, 'https://picsum.photos/400/400?random=1', ARRAY['35', '36', '37', '38', '39'], 'Preto', 'Towny'),
('Melissa Possession + Steal The Look', 'sapato', 249.90, 149.94, 'https://picsum.photos/400/400?random=2', ARRAY['34', '35', '36', '37', '38', '39'], 'Branco', 'Possession'),
('Melissa Mix II', 'sandalia', 179.90, 107.94, 'https://picsum.photos/400/400?random=3', ARRAY['35', '36', '37', '38', '39', '40'], 'Transparente', 'Mix II'),
('Melissa Classic', 'sapato', 229.90, 137.94, 'https://picsum.photos/400/400?random=4', ARRAY['34', '35', '36', '37', '38'], 'Rosa', 'Classic'),
('Melissa Cosmic', 'bota', 299.90, 179.94, 'https://picsum.photos/400/400?random=5', ARRAY['35', '36', '37', '38', '39'], 'Azul', 'Cosmic'),
('Melissa Flox', 'tenis', 189.90, 113.94, 'https://picsum.photos/400/400?random=6', ARRAY['34', '35', '36', '37', '38', '39', '40'], 'Vermelho', 'Flox'),
('Melissa Campana', 'sandalia', 159.90, 95.94, 'https://picsum.photos/400/400?random=7', ARRAY['35', '36', '37', '38'], 'Dourado', 'Campana'),
('Melissa Solar', 'sapato', 219.90, 131.94, 'https://picsum.photos/400/400?random=8', ARRAY['34', '35', '36', '37', '38', '39'], 'Prata', 'Solar'),
('Melissa Mule', 'sandalia', 169.90, 101.94, 'https://picsum.photos/400/400?random=9', ARRAY['35', '36', '37', '38', '39'], 'Preto', 'Mule'),
('Melissa Classy', 'sapato', 239.90, 143.94, 'https://picsum.photos/400/400?random=10', ARRAY['34', '35', '36', '37', '38'], 'Branco', 'Classy');

-- Generate more sample data (90 more records)
DO $$
DECLARE
    i INTEGER;
    shoe_types TEXT[] := ARRAY['sandalia', 'sapato', 'bota', 'tenis'];
    colors TEXT[] := ARRAY['Preto', 'Branco', 'Transparente', 'Rosa', 'Azul', 'Vermelho', 'Dourado', 'Prata'];
    collections TEXT[] := ARRAY['Towny', 'Possession', 'Mix II', 'Classic', 'Cosmic', 'Flox', 'Campana', 'Solar', 'Mule', 'Classy'];
    sizes TEXT[] := ARRAY['34', '35', '36', '37', '38', '39', '40'];
BEGIN
    FOR i IN 11..100 LOOP
        INSERT INTO shoes (name, type, original_price, sale_price, image_url, available_sizes, color, collection)
        VALUES (
            'Melissa ' || collections[((i-1) % array_length(collections, 1)) + 1] || ' ' || colors[((i-1) % array_length(colors, 1)) + 1],
            shoe_types[((i-1) % array_length(shoe_types, 1)) + 1],
            (150 + (i % 150))::DECIMAL(10,2),
            ((150 + (i % 150)) * 0.6)::DECIMAL(10,2),
            'https://picsum.photos/400/400?random=' || i,
            sizes[1:(3 + (i % 4))],
            colors[((i-1) % array_length(colors, 1)) + 1],
            collections[((i-1) % array_length(collections, 1)) + 1]
        );
    END LOOP;
END $$;

-- Update trigger for updated_at
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = CURRENT_TIMESTAMP;
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_shoes_updated_at BEFORE UPDATE ON shoes
    FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
