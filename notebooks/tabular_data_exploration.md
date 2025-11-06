# Tabular Data Exploration and Preprocessing

This notebook demonstrates how to explore and preprocess a tabular dataset for machine learning.

## Dataset Loading
```python
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
import seaborn as sns
from sklearn.preprocessing import StandardScaler, OneHotEncoder
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.impute import SimpleImputer
from sklearn.model_selection import train_test_split

# Load the Adult Census Income dataset
url = "https://archive.ics.uci.edu/ml/machine-learning-databases/adult/adult.data"
column_names = [
    "age", "workclass", "fnlwgt", "education", "education-num", 
    "marital-status", "occupation", "relationship", "race", 
    "sex", "capital-gain", "capital-loss", "hours-per-week", 
    "native-country", "income"
]

df = pd.read_csv(url, names=column_names, sep=", ", engine="python")
df.head()
```

## Exploratory Data Analysis
```python
# Basic information
print(f"Dataset shape: {df.shape}")
print("\nData types:")
print(df.dtypes)

# Summary statistics
print("\nSummary statistics for numerical columns:")
print(df.describe())

# Check for missing values
print("\nMissing values per column:")
print(df.isnull().sum())

# Replace '?' with NaN
df = df.replace("?", np.nan)
print("\nMissing values after replacing '?':")
print(df.isnull().sum())

# Class distribution
print("\nClass distribution:")
print(df["income"].value_counts(normalize=True))

# Visualize distributions
plt.figure(figsize=(15, 10))

# Age distribution by income
plt.subplot(2, 2, 1)
sns.histplot(data=df, x="age", hue="income", bins=30, kde=True)
plt.title("Age Distribution by Income")

# Hours per week distribution
plt.subplot(2, 2, 2)
sns.histplot(data=df, x="hours-per-week", hue="income", bins=30, kde=True)
plt.title("Hours per Week Distribution by Income")

# Education distribution
plt.subplot(2, 2, 3)
education_order = df["education"].value_counts().index
sns.countplot(data=df, y="education", hue="income", order=education_order)
plt.title("Education Level by Income")

# Correlation heatmap
plt.subplot(2, 2, 4)
numeric_cols = df.select_dtypes(include=[np.number]).columns
sns.heatmap(df[numeric_cols].corr(), annot=True, cmap="coolwarm", fmt=".2f")
plt.title("Correlation Heatmap of Numeric Features")

plt.tight_layout()
plt.show()
```

## Data Preprocessing Pipeline
```python
# Identify categorical and numerical columns
categorical_cols = df.select_dtypes(include=["object"]).columns.tolist()
categorical_cols.remove("income")  # Remove the target
numerical_cols = df.select_dtypes(include=[np.number]).columns.tolist()

# Create preprocessor
preprocessor = ColumnTransformer(
    transformers=[
        ("num", Pipeline([
            ("imputer", SimpleImputer(strategy="median")),
            ("scaler", StandardScaler())
        ]), numerical_cols),
        ("cat", Pipeline([
            ("imputer", SimpleImputer(strategy="most_frequent")),
            ("encoder", OneHotEncoder(handle_unknown="ignore"))
        ]), categorical_cols)
    ]
)

# Create X and y
X = df.drop("income", axis=1)
y = (df["income"] == " >50K").astype(int)

# Split the data
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)

# Fit the preprocessor on training data
X_train_processed = preprocessor.fit_transform(X_train)
X_test_processed = preprocessor.transform(X_test)

print(f"Processed training data shape: {X_train_processed.shape}")
print(f"Processed test data shape: {X_test_processed.shape}")

# Now the data is ready for machine learning models
```

## Key Takeaways

1. Always explore your data before modeling to understand distributions and relationships
2. Handle missing values appropriately based on the data context
3. Create preprocessing pipelines to ensure consistent transformations
4. Use appropriate techniques for categorical and numerical features
5. Check for class imbalance and consider techniques to address it if present
