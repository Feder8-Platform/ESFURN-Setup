# How to create the ESFURN Analysis Table

The Analysis Table generator reads the ESFURN data in your local OMOP CDM database and builds one analysis table from it. The table is stored in the same local database (`OHDSI`), in the `results` schema, as `results.analysis_table`. No data leaves your site when you run this script.

An explanation of all table columns can be found in the [DDL](https://github.com/Feder8-Platform/ESFURN-AnalysisTable/blob/main/src/sql/00_analysis_table_DDL.sql).

## Prerequisites
1. The local installation for ESFURN is installed and running
2. The ESFURN ETL has been run, so the OMOP CDM database contains your site's data (see [RunETL](../RunETL/README.md))
3. The user has access to the ESFURN Harbor repository

## Execution steps
1. Open a terminal window
2. Download the 'Analysis Table' run script:
    * Linux/MacOS:
      ```
      curl -L https://raw.githubusercontent.com/Feder8-Platform/ESFURN-Setup/master/AnalysisTable/create-analysis-table.sh --output create-analysis-table.sh && chmod +x create-analysis-table.sh
      ```
    * Windows:
      ```
      curl -L https://raw.githubusercontent.com/Feder8-Platform/ESFURN-Setup/master/AnalysisTable/create-analysis-table.cmd --output create-analysis-table.cmd
      ```
3. Execute the script (from the directory where the script is downloaded)
    * Linux/MacOS:
      ```
      ./create-analysis-table.sh
      ```
      On Linux you may need `sudo ./create-analysis-table.sh` if your user is not allowed to run Docker.
    * Windows:
      ```
      create-analysis-table.cmd
      ```
4. When asked, log in to `harbor.esfurn.org` with your Harbor username and CLI secret
5. The script will create the Analysis Table and show the output of the code
6. The run was successful when the last line of the output is:
   ```
   INFO:root:Done creating table 'results.analysis_table'
   ```

## Running the script again
You can run the script again at any time, for example after a new ETL run. Each run drops the existing `results.analysis_table` and builds it again from the current data in the OMOP CDM database.
