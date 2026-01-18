# Lab 01

Nathan Herrera
nherr044@ucr.edu

## Test Cases

##Test 1 (SRC = 100 Hz to TICK = 2 Hz):  
This test checks that the tick signal runs at 2 Hz.  
It should be high half the time and have 20 transitions.

The test runs for 1000 source clock cycles.

Expected transition result:
1000 / 100 = 10 seconds  
10 × 2 = 20 transitions

Expected duty result:
50% of 1000 = 500 high cycles

##Test 2 (100 Hz to 5 Hz):  
This test checks that the tick signal runs at 5 Hz.  
It should be high half the time and have 50 transitions.

The test runs for 1000 source clock cycles.

Expected transition result:
1000 / 100 = 10 seconds  
10 × 5 = 50 transitions

Expected duty result:
50% of 1000 = 500 high cycles


##Test 3 (100 Hz to 50 Hz):  
This test checks that the tick signal runs at 50 Hz.  
It should be high half the time and have 500 transitions.

The test runs for 1000 source clock cycles.

Expected transition result:
1000 / 100 = 10 seconds  
10 × 50 = 500 transitions

Expected duty result:
50% of 1000 = 500 high cycles

## GTKWave Screenshot


<img width="1512" height="982" alt="Screenshot 2026-01-17 at 6 19 17 PM" src="https://github.com/user-attachments/assets/f0d2e88d-8279-4e7c-8308-57dbdbfc8802" />



