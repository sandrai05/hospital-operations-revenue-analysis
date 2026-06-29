# ================================================
# HOSPITAL OPERATIONS & REVENUE ANALYSIS
# File: 05_data_validation.py
# Description: Python-based data validation to
# identify inconsistencies and quality issues
# in the hospital dataset before visualization
# ================================================

import pandas as pd

# ------------------------------------------------
# STEP 1: Manually load the data as dataframes
# Mirrors the SQL tables for validation purposes
# ------------------------------------------------

patients_data = {
    'patient_id': [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],
    'patient_name': [
        'James Tremblay', 'Sophie Bouchard', 'Liam MacDonald',
        'Emma Leblanc', 'Noah Gagnon', 'Olivia Fortin',
        'Ethan Bergeron', 'Ava Pelletier', 'William Roy',
        'Isabella Gauthier', 'Benjamin Cote', 'Charlotte Morin',
        'Lucas Lavoie', 'Amelia Ouellet', 'Mason Girard'
    ],
    'gender': [
        'Male', 'Female', 'Male', 'Female', 'Male',
        'Female', 'Male', 'Female', 'Male', 'Female',
        'Female', 'Male', 'Female', 'Male', 'Female'
    ],
    'age': [34,28,45,32,50,26,39,41,36,30,29,52,24,48,37],
    'city': [
        'Calgary', 'Montreal', 'Halifax', 'Edmonton', 'Quebec City',
        'Winnipeg', 'Vancouver', 'Ottawa', 'Saskatoon', 'Victoria',
        'Toronto', 'Regina', 'Kelowna', 'Thunder Bay', 'Montreal'
    ],
    'province': [
        'Alberta', 'Quebec', 'Nova Scotia', 'Alberta', 'Quebec',
        'Manitoba', 'British Columbia', 'Ontario', 'Saskatchewan',
        'British Columbia', 'Ontario', 'Saskatchewan',
        'British Columbia', 'Ontario', 'Quebec'
    ],
    'blood_group': [
        'B+', 'O+', 'A+', 'AB+', 'O-', 'B+', 'A-', 'O+',
        'B-', 'AB-', 'A+', 'B+', 'O-', 'AB+', 'A-'
    ]
}

visits_data = {
    'visit_id': list(range(101, 121)),
    'patient_id': [
        1,2,1,3,4,5,6,7,8,2,9,10,3,5,8,4,6,7,9,13
    ],
    'visit_date': [
        '2025-01-01','2025-01-02','2025-01-05','2025-01-06',
        '2025-01-06','2025-01-07','2025-01-08','2025-01-09',
        '2025-01-09','2025-01-10','2025-01-10','2025-01-11',
        '2025-01-11','2025-01-12','2025-01-12','2025-01-13',
        '2025-01-13','2025-01-14','2025-01-14','2025-01-14'
    ],
    'department': [
        'Cardiology','Dermatology','Orthopedic','Neurology',
        'Gynecology','General','ENT','Orthopedic','Cardiology',
        'General','Dermatology','ENT','Cardiology','Neurology',
        'General','General','Cardiology','Dermatology',
        'Orthopedic','Gynecology'
    ],
    'doctor_name': [
        'Dr. Patel','Dr. Nguyen','Dr. Smith','Dr. Khan',
        'Dr. Tremblay','Dr. Lee','Dr. Singh','Dr. Smith',
        'Dr. Patel','Dr. Lee','Dr. Nguyen','Dr. Singh',
        'Dr. Patel','Dr. Khan','Dr. Lee','Dr. Lee',
        'Dr. Patel','Dr. Nguyen','Dr. Smith','Dr. Tremblay'
    ],
    'treatment_cost': [
        5000,1500,3000,7000,2500,1200,1800,3500,6200,
        1000,1600,2000,5500,7200,1300,1100,4800,1700,
        3100,3500
    ],
    'payment_mode': [
        'Card','Cash','Debit','Card','Debit','Cash','Debit',
        'Card','Card','Cash','Debit','Card','Debit','Card',
        'Cash','Cash','Card','Debit','Card','Card'
    ]
}

# ------------------------------------------------
# STEP 2: Create dataframes
# ------------------------------------------------
patients = pd.DataFrame(patients_data)
visits = pd.DataFrame(visits_data)

# Convert visit_date to datetime for analysis
visits['visit_date'] = pd.to_datetime(visits['visit_date'])

print("=" * 55)
print("HOSPITAL OPERATIONS DATA VALIDATION REPORT")
print("=" * 55)

# ------------------------------------------------
# CHECK 1: Dataset shape and overview
# ------------------------------------------------
print("\n--- CHECK 1: Dataset Overview ---")
print(f"Total patients: {len(patients)}")
print(f"Total visits: {len(visits)}")

# ------------------------------------------------
# CHECK 2: Missing values
# ------------------------------------------------
print("\n--- CHECK 2: Missing Values ---")
print("Patients table nulls:")
print(patients.isnull().sum())
print("\nVisits table nulls:")
print(visits.isnull().sum())

# ------------------------------------------------
# CHECK 3: Duplicate records
# ------------------------------------------------
print("\n--- CHECK 3: Duplicate Records ---")
patient_dupes = patients.duplicated().sum()
visit_dupes = visits.duplicated().sum()
print(f"Duplicate patient records: {patient_dupes}")
print(f"Duplicate visit records: {visit_dupes}")

# ------------------------------------------------
# CHECK 4: Gender validation against patient names
# Flags names that do not match recorded gender
# This catches the intentional errors we left in
# ------------------------------------------------
print("\n--- CHECK 4: Gender Inconsistencies ---")

female_names = ['Sophie', 'Emma', 'Olivia', 'Ava', 'Isabella',
                'Charlotte', 'Amelia', 'Megha', 'Sneha', 'Anjali',
                'Pallavi', 'Simran', 'Priya', 'Neha', 'Ritika']

male_names = ['James', 'Liam', 'Noah', 'Ethan', 'William',
              'Benjamin', 'Lucas', 'Mason', 'Arjun', 'Vikas',
              'Karan', 'Rahul', 'Amit', 'Manoj', 'Deepak']

def check_gender(row):
    first_name = row['patient_name'].split()[0]
    if first_name in female_names and row['gender'] != 'Female':
        return 'MISMATCH: Expected Female'
    elif first_name in male_names and row['gender'] != 'Male':
        return 'MISMATCH: Expected Male'
    return 'OK'

patients['gender_check'] = patients.apply(check_gender, axis=1)
gender_issues = patients[patients['gender_check'] != 'OK']

if len(gender_issues) > 0:
    print(f"Gender mismatches found: {len(gender_issues)}")
    print(gender_issues[['patient_id', 'patient_name', 'gender', 'gender_check']])
else:
    print("No gender inconsistencies found.")

# ------------------------------------------------
# CHECK 5: Invalid treatment costs
# Flags zero or negative treatment costs
# ------------------------------------------------
print("\n--- CHECK 5: Invalid Treatment Costs ---")
invalid_costs = visits[visits['treatment_cost'] <= 0]
if len(invalid_costs) > 0:
    print(f"Invalid cost records found: {len(invalid_costs)}")
    print(invalid_costs)
else:
    print("All treatment costs are valid.")

# ------------------------------------------------
# CHECK 6: Age validation
# Flags unrealistic age values
# ------------------------------------------------
print("\n--- CHECK 6: Age Validation ---")
invalid_age = patients[(patients['age'] <= 0) | (patients['age'] > 120)]
if len(invalid_age) > 0:
    print(f"Invalid age records found: {len(invalid_age)}")
    print(invalid_age)
else:
    print("All age values are within valid range.")

# ------------------------------------------------
# CHECK 7: Patients with no visits
# ------------------------------------------------
print("\n--- CHECK 7: Patients With No Visits ---")
patients_with_visits = visits['patient_id'].unique()
no_visits = patients[~patients['patient_id'].isin(patients_with_visits)]
if len(no_visits) > 0:
    print(f"Patients with no visits: {len(no_visits)}")
    print(no_visits[['patient_id', 'patient_name', 'city', 'province']])
else:
    print("All patients have at least one visit.")

# ------------------------------------------------
# CHECK 8: Payment mode standardization
# ------------------------------------------------
print("\n--- CHECK 8: Payment Mode Values ---")
print(visits['payment_mode'].value_counts())

# ------------------------------------------------
# CHECK 9: Department standardization
# ------------------------------------------------
print("\n--- CHECK 9: Department Values ---")
print(visits['department'].value_counts())

# ------------------------------------------------
# CHECK 10: Summary of all issues found
# ------------------------------------------------
print("\n" + "=" * 55)
print("VALIDATION SUMMARY")
print("=" * 55)
print(f"Missing values (patients): {patients.isnull().sum().sum()}")
print(f"Missing values (visits): {visits.isnull().sum().sum()}")
print(f"Duplicate records (patients): {patient_dupes}")
print(f"Duplicate records (visits): {visit_dupes}")
print(f"Gender mismatches: {len(gender_issues)}")
print(f"Invalid treatment costs: {len(invalid_costs)}")
print(f"Invalid age values: {len(invalid_age)}")
print(f"Patients with no visits: {len(no_visits)}")
print("=" * 55)
print("\nValidation complete. Review findings above.")
print("Correct identified issues before visualization.")