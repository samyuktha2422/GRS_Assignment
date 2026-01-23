GRS Assignment-1


Assignment studies the creation and behavior of processes and threads in C and analyzes their performance under different workloads. The objective is to understand how processes and threads differ in terms of execution, system overhead, and scalability.

The assignment is of four parts:

Part A:  Creation of multiple processes and threads  
Part B: Implementation of CPU-intensive, memory-intensive, and I/O-intensive workloads  
Part C: System performance observation using automated scripts  
Part D: Scalability analysis and visualization  

## File Structure

All files are placed inside a **single directory** with **no subfolders**, as required by the assignment instructions.

### C Source Files
- `MT24134_Part_A_Program_A.c`  
  Process-based program using `fork()`.

- `MT24134_Part_A_Program_B.c`  
  Thread-based program using POSIX threads (`pthread`).

- `MT24134_Part_B_Workers.c`  
  Contains CPU, memory, and I/O workload functions.

---

### Shell Scripts
- `MT24134_Part_C_shell.sh`  
  Automates execution and data collection for Part C.

- `MT24134_Part_D_shell.sh`  
  Automates scalability experiments for Part D.

---

### Data and Plots
- `MT24134_Part_C_CSV.csv`  
  CSV file containing performance data for Part C.

- `MT24134_Part_D_CSV.csv`  
  CSV file containing scalability data for Part D.

- `MT24134_Part_D_ProgramA_CPU_vs_Processes.png`  
  CPU utilization vs number of processes.

- `MT24134_Part_D_ProgramB_CPU_vs_Threads.png`  
  CPU utilization vs number of threads.

### Plot Script
- `Plot_Part_D.py`  
  Python script used to generate Part D plots from CSV data.

### Other Files
- `Makefile`  
  Used to compile programs, run experiments, and clean generated files.

- `MT24134_Report.pdf`  
  Final report submitted in PDF format.


To Build Instructions

To compile both process-based and thread-based programs, run:

```bash
make