CREATE TABLE Routes
(
  source_city VARCHAR(32),
  destination_city VARCHAR(32),
  distance INTEGER NOT NULL,
    CONSTRAINT pk_Routes PRIMARY KEY (source_city, destination_city)
);