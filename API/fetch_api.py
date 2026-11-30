import json, urllib.request
url = "https://jsonplaceholder.typicode.com/users/1"
print("Fetching API:", url)
with urllib.request.urlopen(url) as response:
    data = json.loads(response.read().decode())
with open("API/response.json", "w") as f:
    json.dump(data, f, indent=2)
print("Saved to API/response.json")
print("Name:", data["name"])
print("Email:", data["email"])
print("City:", data["address"]["city"])
