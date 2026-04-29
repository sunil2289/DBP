 -- Ingest to Bronze
-- sales 
CREATE STREAMING TABLE
    dev.bronze.sales
AS SELECT
   *,
   current_timestamp() as ingestion_date,
   _metadata.file_name as path
FROM STREAM READ_FILES(
    "/Volumes/dev/bronze/raw/sales/"
);

-- products
CREATE STREAMING TABLE
    dev.bronze.products
AS SELECT
   *,
   current_timestamp() as ingestion_date,
   _metadata.file_name as path
FROM STREAM READ_FILES(
    "/Volumes/dev/bronze/raw/products/"
);

-- customers
CREATE STREAMING TABLE
    dev.bronze.customers
AS SELECT
   *,
   current_timestamp() as ingestion_date,
   _metadata.file_name as path
FROM STREAM READ_FILES(
    "/Volumes/dev/bronze/raw/customers/"
);