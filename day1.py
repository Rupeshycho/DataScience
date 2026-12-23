import pandas as pd
import matplotlib.pyplot as plt
from scipy import stats

# Load dataset (use full path to avoid error)
full_health_data = pd.read_csv(r"C:\Users\Rupes\OneDrive\Desktop\DataScience\data.csv") 

# Clean column names (removes spaces issues)
full_health_data.columns = full_health_data.columns.str.strip()

# Debug: print column names
print("Columns:", full_health_data.columns)

# Select data
x = full_health_data["Average_Pulse"]
y = full_health_data["Calorie_Burnage"]

# Linear regression
slope, intercept, r, p, std_err = stats.linregress(x, y)

# Function for prediction
def myfunc(x):
    return slope * x + intercept

# Create model values
mymodel = list(map(myfunc, x))

# Plot
plt.scatter(x, y)
plt.plot(x, mymodel)

# Axis limits
plt.ylim(ymin=0, ymax=2000)
plt.xlim(xmin=0, xmax=200)

# Labels
plt.xlabel("Average_Pulse")
plt.ylabel("Calorie_Burnage")

# Show graph
plt.show()