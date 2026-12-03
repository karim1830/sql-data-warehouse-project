/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
===============================================================================
Script Purpose:
    Loads raw CRM and ERP CSV data into tables in the 'bronze' schema.
    For each table, it performs the following steps:
      - Truncates existing data in the target bronze table.
      - Uses BULK INSERT to load data from CSV files (skipping the header row).
      - Logs per-table and total batch load durations, plus error details on failure.

Parameters:
    None.
    This stored procedure does not accept parameters or return a value.

Usage Example:
    EXEC bronze.load_bronze;

Note:
    BULK INSERT paths point to 'D:\Data Engineering\sql-data-warehouse-project\datasets\'.
    Update the path if your local datasets folder is stored elsewhere.
===============================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN
    DECLARE @start_time DATETIME, @end_time DATETIME , @batch_start_time DATETIME , @batch_end_time DATETIME ;

    BEGIN TRY
        SET @batch_start_time= GETDATE()
        PRINT '===============================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '===============================================================';

        PRINT '---------------------------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '---------------------------------------------------------------';

        -- 1. CRM Customer Info
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_cust_info';
        TRUNCATE TABLE [bronze].[crm_cust_info];
        PRINT '>> Inserting Data Into: bronze.crm_cust_info';
        BULK INSERT [bronze].[crm_cust_info]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        -- 2. CRM Product Info
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_prd_info';
        TRUNCATE TABLE [bronze].[crm_prd_info];
        PRINT '>> Inserting Data Into: bronze.crm_prd_info';
        BULK INSERT [bronze].[crm_prd_info]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        -- 3. CRM Sales Details
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.crm_sales_details';
        TRUNCATE TABLE [bronze].[crm_sales_details];
        PRINT '>> Inserting Data Into: bronze.crm_sales_details';
        BULK INSERT [bronze].[crm_sales_details]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        PRINT '---------------------------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '---------------------------------------------------------------';

        -- 4. ERP Location
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_loc_a101';
        TRUNCATE TABLE [bronze].[erp_loc_a101];
        PRINT '>> Inserting Data Into: bronze.erp_loc_a101';
        BULK INSERT [bronze].[erp_loc_a101]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        -- 5. ERP Customer
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_cust_az12';
        TRUNCATE TABLE [bronze].[erp_cust_az12];
        PRINT '>> Inserting Data Into: bronze.erp_cust_az12';
        BULK INSERT [bronze].[erp_cust_az12]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';

        -- 6. ERP Product Category
        SET @start_time = GETDATE();
        PRINT '>> Truncating Table: bronze.erp_px_cat_g1v2';
        TRUNCATE TABLE [bronze].[erp_px_cat_g1v2];
        PRINT '>> Inserting Data Into: bronze.erp_px_cat_g1v2';
        BULK INSERT [bronze].[erp_px_cat_g1v2]
        FROM 'D:\Data Engineering\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH(
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );
        SET @end_time = GETDATE();
        PRINT '>> Load Duration: ' + CAST(DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
        PRINT '>> -------------';
        SET @batch_end_time = GETDATE();
        PRINT '===============================================================';
        PRINT 'Loading Bronze Layer is Completed';
        PRINT '   - Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
        PRINT '===============================================================';
    END TRY
    BEGIN CATCH
        PRINT '===============================================================';
        PRINT 'ERROR OCCURED DURING LOADING BRONZE LAYER';
        PRINT 'Error Message' + ERROR_MESSAGE();
        PRINT 'Error Message' + CAST(ERROR_NUMBER() AS NVARCHAR);
        PRINT 'Error Message' + CAST(ERROR_STATE() AS NVARCHAR);
        PRINT '===============================================================';
    END CATCH
END;
