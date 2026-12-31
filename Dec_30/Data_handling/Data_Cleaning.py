import pandas as pd

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Rahul", "Arjun"],
    "Age": [22, None, 24, 23, 22, 25],
    "Marks": [85, 90, None, 95, 85, 80],
    "City": [" hyderabad ", "MUMBAI", "chennai",
             None, " hyderabad ", "pune"]
}

df = pd.DataFrame(data)

print(df)

print(df.isnull())

print(df.isnull().sum())

print(df[df.isnull().any(axis=1)])

df['Age'] = df['Age'].fillna(25)

df['Marks']  =df['Marks'].fillna(0)

df['City']  =df['City'].fillna("Unknown")

print(df)

df['Marks'] = df['Marks'].fillna(df['Marks'].mean())
print(df)

df['Age'] = df['Age'].fillna(df['Age'].median())
print(df)

df['City'] = df['City'].fillna(df['City'].mode()[0])
print(df)

# Remove the missing values row
res = df.dropna()
print(res)

res  =df.dropna(subset=['Marks'])
print(res)

res  =df.dropna(how = 'all')
print(res)

res  =df.dropna(axis=1)
print(res)

print(df.duplicated()) #identify the duplicate

print(df.duplicated().sum())

print(df[df.duplicated()]) #display duplicate records

df  =df.drop_duplicates()
print(df)

df  =df.drop_duplicates(subset=['Name'])

df  =df.drop_duplicates(keep = False)
print(df)

print(df.dtypes)

df['Age'] = df['Age'].fillna(0).astype(int)

df['Marks'] = df['Marks'].astype(float)

df['Name'] = df['Name'].astype("string")

df['City']  =df['City'].str.strip()

df['City']  =df['City'].str.rstrip()

print(df)

df['City'] = df['City'].str.lower()

df['City'] = df['City'].str.title()

df['City'] = df['City'].str.strip().str.upper()

df['City'] = df['City'].replace({
    "HYD":"HYDERABAD",
    "BLR":"BANGALORE",
    "BOM":"MUMBAI"
})

print(df)



import pandas as pd

data = {
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Arjun"],
    "Department": ["IT", "HR", "IT", "Finance", "HR"],
    "Salary": [50000, 40000, 70000, 60000, 35000],
    "Experience": [3, 2, 6, 5, 1]
}

df = pd.DataFrame(data)

# print(df)

# # Salary > 50000
# print(df[df['Salary']>50000])

# # IT employees
# print(df[df['Department']=="IT"])

# # AND
# print(df[(df['Salary'] > 40000) & (df["Experience"]>3)])

# # OR
# print(df[(df["Department"] == "IT") | (df["Salary"]>55000)])

# print(df[df['Department'].isin(["IT","HR"])])

# print(df[df["Salary"].between(4000,60000)])

# print(df.query("Salary > 40000 and Experience >= 3"))

# print(df.sort_values("Salary"))

# print(df.sort_values("Salary",ascending = False))

# print(df.sort_values(
#     by = ["Department","Salary"],
#     ascending = [True,False]
# ))

# print(df.nlargest(3,"Salary"))

# print(df.nsmallest(3,"Salary"))

# df["AnnualSalary"] = df["Salary"] * 12

# df["Bonus"] = df["Salary"] * 0.10

# df["TotalSalary"] = df["Salary"] + df["Bonus"]

# print(df)

# def classify(exp):
#     if exp >= 5:
#         return "Senior"
#     elif exp >= 3:
#         return "Mid Level"
#     else:
#         return "Junior"

# df["Designation"] = df["Experience"].apply(classify)

# print(df)

# # Inline function
# df["Grade"] = df["Salary"].apply(
#     lambda x: "A" if x >= 60000 else "B"
# )

# print(df)

# departments = {
#     "IT": "Information Technology",
#     "HR": "Human Resources",
#     "Finance": "Finance and Accounts"
# }

# df["DepartmentName"] = df["Department"].map(departments)

# print(df[["Name", "Department", "DepartmentName"]])

managers = {
    "IT": "David",
    "HR": "Sarah",
    "Finance": "Michael"
}

df["Manager"] = df["Department"].map(managers)

print(df)


locations = {
    "IT": "Hyderabad",
    "HR": "Mumbai",
    "Finance": "Bangalore"
}

df["Location"] = df["Department"].map(locations)

print(df[["Name", "Department", "Manager", "Location"]])

import pandas as pd

employees = pd.DataFrame({
    "EmployeeId": [1, 2, 3, 4, 5],
    "Name": ["Rahul", "Ahmed", "Priya", "Sneha", "Arjun"],
    "DeptId": [101, 102, 101, 103, 105]
})

departments = pd.DataFrame({
    "DeptId": [101, 102, 103, 104],
    "Department": ["IT", "HR", "Finance", "Marketing"]
})

# print(employees)
# print(departments)

# result = pd.merge(
#     employees,
#     departments,
#     on = 'DeptId',
#     how='inner'
# )

# print(result)

# result = pd.merge(
#     employees,
#     departments,
#     on = 'DeptId',
#     how='left'
# )

# print(result)

# result = pd.merge(
#     employees,
#     departments,
#     on = 'DeptId',
#     how='right'
# )

# print(result)

# result = pd.merge(
#     employees,
#     departments,
#     on = 'DeptId',
#     how='outer'
# )

# print(result)

# result = pd.merge(
#     employees,
#     departments,
#     how='cross'
# )

# print(result)

# result = pd.merge(
#     employees,
#     departments,
#     on="DeptId",
#     how="outer",
#     indicator=True
# )

# print(result)

# #Employees without dept
# print(result[result["_merge"] == "left_only"])

# # Department without Employee
# print(result[result["_merge"] == "right_only"])

# print(result[result["_merge"] == "both"])

batch1 = pd.DataFrame({
    "Id": [1, 2],
    "Name": ["Rahul", "Ahmed"]
})

batch2 = pd.DataFrame({
    "Id": [3, 4],
    "Name": ["Priya", "Sneha"]
})

result = pd.concat(
    [batch1, batch2],
    ignore_index=True
)

print(result)

