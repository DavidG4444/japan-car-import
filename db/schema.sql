-- Raw listings: exactly as scraped, no cleaning applied yet
CREATE TABLE IF NOT EXISTS raw_listings (
    id              SERIAL PRIMARY KEY,
    source_platform VARCHAR(50)  NOT NULL,
    make            VARCHAR(100),
    model           VARCHAR(100),
    year            INTEGER,
    price_jpy       NUMERIC(12,2),
    mileage_km      INTEGER,
    engine_cc       INTEGER,
    fuel_type       VARCHAR(50),
    transmission    VARCHAR(50),
    body_type       VARCHAR(50),
    colour          VARCHAR(50),
    listing_url     TEXT UNIQUE,
    image_url       TEXT,
    raw_json        JSONB,
    scraped_at      TIMESTAMP DEFAULT NOW()
);

-- Cleaned listings: after pipeline/cleaner.py runs
CREATE TABLE IF NOT EXISTS cleaned_listings (
    id              SERIAL PRIMARY KEY,
    raw_id          INTEGER REFERENCES raw_listings(id),
    source_platform VARCHAR(50)  NOT NULL,
    make            VARCHAR(100) NOT NULL,
    model           VARCHAR(100) NOT NULL,
    year            INTEGER      NOT NULL,
    price_jpy       NUMERIC(12,2),
    price_usd       NUMERIC(10,2),
    price_kes       NUMERIC(14,2),
    mileage_km      INTEGER,
    engine_cc       INTEGER,
    fuel_type       VARCHAR(50),
    transmission    VARCHAR(50),
    body_type       VARCHAR(50),
    listing_url     TEXT,
    image_url       TEXT,
    cleaned_at      TIMESTAMP DEFAULT NOW()
);
