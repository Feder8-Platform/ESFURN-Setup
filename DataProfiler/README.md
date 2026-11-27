# How to execute the Data Profiler

## Prerequisites
1. The local installation for ESFURN is installed and running
2. The user has access to the ESFURN Harbor repository

## Execution steps
1. Open a terminal window
2. Download the 'Data Profiler' run script:
    * Linux/MacOS:
      ```
      curl -L https://raw.githubusercontent.com/Feder8-Platform/ESFURN-Setup/master/DataProfiler/run-data-profiler.sh --output run-data-profiler.sh  && chmod +x run-data-profiler.sh
      ```
    * Windows:
      ```
      curl -L https://raw.githubusercontent.com/Feder8-Platform/ESFURN-Setup/master/DataProfiler/run-data-profiler.cmd --output run-data-profiler.cmd
      ```
3. Execute the script (from the directory where the script is downloaded)
    * Linux/MacOS:
      ```
      ./run-data-profiler.sh
      ```
    * Windows:
      ```
      run-data-profiler.cmd
      ```
4. The script will run the Data Profiler and show the output of the code
5. The results are uploaded to the ESFURN catalogue. If the upload is not possible (e.g. no Feder8 token is available), the result file is saved locally in a subfolder 'data_profiler_results' instead
