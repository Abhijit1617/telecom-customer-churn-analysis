import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

df = pd.read_csv("../data/telco_customer_churn.csv")
df["Churn_Num"] = (df["Churn"] == "Yes").astype(int)

print(f"Total Customers: {len(df):,}")
print(f"Overall Churn Rate: {df['Churn_Num'].mean()*100:.2f}%")
print(f"Monthly Revenue at Risk: ${df.loc[df['Churn']=='Yes', 'MonthlyCharges'].sum():,.2f}")
print("\nChurn Rate by Contract:")
print((df.groupby("Contract")["Churn_Num"].mean() * 100).round(2))
print("\nChurn Rate by Payment Method:")
print((df.groupby("PaymentMethod")["Churn_Num"].mean() * 100).round(2))
