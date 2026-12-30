"""
  Create a function that takes in 3 parameters:
    - `firstname`
    - `lastname`
    - `age`

  Return a dictionary based on those values
"""
def person_details(firstname, lastname, age):
    this_person = {
        "firstname": firstname,
        "lastname": lastname,
        "age": age
    }

    return this_person

firstname = input("Please enter person's firstname: ")
lastname = input("Please enter person's lastname: ")
age = int(input("Please enter person's age (in years): "))

person = person_details(firstname=firstname, lastname=lastname, age=age)
print(person)
print(type(person))
