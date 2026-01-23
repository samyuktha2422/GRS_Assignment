import csv
import matplotlib.pyplot as plt

# Lists for Program A (processes)
proc_counts = []
proc_cpu = []

# Lists for Program B (threads)
thread_counts = []
thread_cpu = []

# Read CSV
with open("MT24134_Part_D_CSV.csv", "r") as file:
    reader = csv.DictReader(file)
    for row in reader:
        program = row["Program"]
        count = int(row["Count"])
        cpu = float(row["CPU%"])

        if program == "progA":
            proc_counts.append(count)
            proc_cpu.append(cpu)
        elif program == "progB":
            thread_counts.append(count)
            thread_cpu.append(cpu)

# Plot 1: CPU vs Processes (Program A)
plt.figure()
plt.plot(proc_counts, proc_cpu, marker='o')
plt.xlabel("Number of Processes")
plt.ylabel("CPU Utilization (%)")
plt.title("Program A: CPU Utilization vs Processes")
plt.grid(True)
plt.savefig("MT24134_Part_D_ProgramA_CPU_vs_Processes.png")

# Plot 2: CPU vs Threads (Program B)
plt.figure()
plt.plot(thread_counts, thread_cpu, marker='o')
plt.xlabel("Number of Threads")
plt.ylabel("CPU Utilization (%)")
plt.title("Program B: CPU Utilization vs Threads")
plt.grid(True)
plt.savefig("MT24134_Part_D_ProgramB_CPU_vs_Threads.png")

plt.show()