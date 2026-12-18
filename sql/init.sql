CREATE TABLE IF NOT EXISTS hourly_weather_air_quality (
    city_name VARCHAR(100) NOT NULL,
    latitude NUMERIC(8, 4) NOT NULL,
    longitude NUMERIC(8, 4) NOT NULL,
    forecast_timestamp_utc TIMESTAMPTZ NOT NULL,
    temperature_c NUMERIC(5, 2),
    relative_humidity_pct INTEGER,
    wind_speed_ms NUMERIC(6, 2),
    pm2_5_ugm3 NUMERIC(7, 2),
    pm10_ugm3 NUMERIC(7, 2),
    european_aqi INTEGER,
    is_sensor_valid BOOLEAN NOT NULL DEFAULT TRUE,
    ingested_at_utc TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (city_name, forecast_timestamp_utc)
);

CREATE INDEX IF NOT EXISTS idx_weather_timestamp 
    ON hourly_weather_air_quality (forecast_timestamp_utc);