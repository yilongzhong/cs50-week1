import csv
import sys


def main():
    if len(sys.argv) != 3:
        print("Usage: python dna.py data.csv sequence.txt")
        sys.exit(1)

    csv_file = sys.argv[1]
    seq_file = sys.argv[2]

    with open(csv_file, newline="") as file:
        reader = csv.DictReader(file)
        databases = list(reader)
        strs = reader.fieldnames[1:]

    with open(seq_file) as file:
        sequence = file.read().strip()

    counts = {}
    for s in strs:
        counts[s] = longest_match(sequence, s)

    for person in databases:
        match = True
        for s in strs:
            if int(person[s]) != counts[s]:
                match = False
                break
        if match:
            print(person["name"])
            return

    print("No match")


def longest_match(sequence, subsequence):
    best = 0
    for i in range(len(sequence)):
        count = 0
        while sequence[i + count * len(subsequence): i + (count + 1) * len(subsequence)] == subsequence:
            count += 1
        if count > best:
            best = count
    return best


if __name__ == "__main__":
    main()
