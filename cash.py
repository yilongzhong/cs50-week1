while True:
    try:
        cents = int(input("Change owed: "))
        if cents >= 0:
            break
    except ValueError:
        pass

coins = 0
for value in [25, 10, 5, 1]:
    coins += cents // value
    cents %= value

print(coins)
