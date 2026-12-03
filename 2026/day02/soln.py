# -*- coding: utf-8 -*-
"""
Created on Wed Dec  2 10:10:04 2026

@author: cribb
"""

import csv
import os

testing = False

def travel(robot_program):
    trackseq = "roygbv"

    N = len(trackseq)
    dist = 0
    offset = 0
    # print("offset \t command \t pos \t dist")
    
    for command in robot_program:
        pos = trackseq.find(command)
    
        if pos > offset:
            dist += pos - offset
        else:
            dist += pos + N - offset
        # print(f"{offset} \t\t {command} \t\t\t {pos} \t\t {dist}")
        offset = pos

    return dist


# testing
if testing:
    test = ["roygbv", "vbgyor", "vvvvvv", 
            "rrbbyy","rvvvbg",
            "groovyyoyo","rvgyyyoooo"]
    for t in test:
        travel(t)


# exercise
datafile = 'input_data.txt'
data = []
with open(datafile) as csvfile:
    reader = csv.reader(csvfile, delimiter='\n')
    for row in reader:
        data.append(row)
        
robot_program = data[0][0]
initdist = travel(robot_program)
print(f"distance for robot program: {initdist}");


## maximize distance
searchseq = "rvbgyo"
newprog = ""
for command in searchseq:
    count = robot_program.count(command)
    # print(f"count: {count}")
    for i in range(0,count):
        newprog+=command
        
maxdist = travel(newprog)
print(f"MAX distance for robot program: {maxdist}");
