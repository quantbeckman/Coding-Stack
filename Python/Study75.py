import csv

line = '"ABC, Inc",12,40'
row = next(csv.reader([line]))
print(len(row), row[0])
