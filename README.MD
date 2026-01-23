GRS Assignment-1
Roll Number: MT24134  

Assignment is done on the bases of understanding the os system and subsystem behaviours for different workloads. we have used many implemetations like fork() and threads and had an overview of scalability analysis.

Assignment has 4 parts out of which :

Part A: Creating processes and threads  
Part B: Implementation of CPU function, memory, and I/O-intensive workloads  
Part C: Automated system performance observation  
Part D: Scalability analysis and result visualization  


All files are placed inside a single directory, with no subfolders, as required.

c program Files
* `MT24134_Part_A_Program_A.c` – Process-based program using `fork()`
* `MT24134_Part_A_Program_B.c` – Thread-based program using POSIX threads
* `MT24134_Part_B_Workers.c` – CPU, memory, and I/O worker functions

Shell Scripts
* `MT24134_Part_C_shell.sh` – Automation script for Part C
*  `MT24134_Part_D_shell.sh` – Automation script for Part D

Data and Plots
*  `MT24134_Part_C_CSV.csv` – Results of Part C experiments
*  `MT24134_Part_D_CSV.csv` – Results of Part D experiments
*  `MT24134_Part_D_ProgramA_CPU_vs_Processes.png` – CPU vs processes plot
*  `MT24134_Part_D_ProgramB_CPU_vs_Threads.png` – CPU vs threads plot

Plot Script
* `Plot_Part_D.py` – Python script used to generate Part D plots from the CSV file

Other Files
* `Makefile` – Automates compilation, execution, and cleanup
* `MT24134_Report.pdf` – Explanation and observations.

 Build Instructions

To compile both the process-based and thread-based programs, run:

Note : for part C and D 
use "make partc" and "make partd" commands to get the files and "make plot" for the images

```bash
make
