# Compiler and flags
CC = gcc
CFLAGS = -Wall -O2
PTHREAD = -lpthread

# Program names
PROGA = progA
PROGB = progB

# Source files
PROGA_SRC = MT24134_Part_A_Program_A.c MT24134_Part_B_Workers.c
PROGB_SRC = MT24134_Part_A_Program_B.c MT24134_Part_B_Workers.c

# Scripts
PARTC_SCRIPT = MT24134_Part_C_shell.sh
PARTD_SCRIPT = MT24134_Part_D_shell.sh
PLOT_SCRIPT = Plot_Part_D.py

# CSV outputs
PARTC_CSV = MT24134_Part_C_CSV.csv
PARTD_CSV = MT24134_Part_D_CSV.csv

# Default target
all: build

# Build all C programs
build: $(PROGA) $(PROGB)

$(PROGA):
	$(CC) $(CFLAGS) $(PROGA_SRC) -o $(PROGA)

$(PROGB):
	$(CC) $(CFLAGS) $(PROGB_SRC) -o $(PROGB) $(PTHREAD)

# Run Part C experiments
partc: build
	chmod +x $(PARTC_SCRIPT)
	./$(PARTC_SCRIPT)

# Run Part D experiments
partd: build
	chmod +x $(PARTD_SCRIPT)
	./$(PARTD_SCRIPT)

# Generate plots for Part D
plot:
	python3 $(PLOT_SCRIPT)

# Clean generated files
clean:
	rm -f $(PROGA) $(PROGB) temp_io.txt time.txt
	rm -f $(PARTC_CSV) $(PARTD_CSV)