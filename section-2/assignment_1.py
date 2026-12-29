my_balance = 50
item_cost = 15
item_tax = 0.03

total_cost = item_cost + (item_cost * item_tax)

print(f"You have purchased an item at ${total_cost} (incl. taxes)")
print(f"Your starting balance was ${my_balance}")
print(f"Your remaining balance after your purchase is ${my_balance - total_cost}")
