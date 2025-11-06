# Data Cleaning Best Practices for ML Pipelines

Effective data cleaning is essential for building robust machine learning models. This guide outlines best practices for preprocessing datasets before feeding them into ML algorithms.

## Table of Contents
- [Understanding Your Data](#understanding-your-data)
- [Handling Missing Values](#handling-missing-values)
- [Dealing with Outliers](#dealing-with-outliers)
- [Standardization and Normalization](#standardization-and-normalization)
- [Feature Encoding](#feature-encoding)
- [Imbalanced Data](#imbalanced-data)
- [Reproducible Pipelines](#reproducible-pipelines)

## Understanding Your Data

Before applying any cleaning techniques:

1. **Perform exploratory data analysis (EDA)**
   - Generate summary statistics (`df.describe()`, `df.info()`)
   - Visualize distributions (histograms, box plots)
   - Check correlation matrices
   - Understand feature relationships

2. **Identify data quality issues**
   - Missing values
   - Duplicate records
   - Inconsistent formatting
   - Outliers
   - Incorrect data types

3. **Document your findings**
   - Keep a record of all issues found
   - Note assumptions made during cleaning

## Handling Missing Values

Choose appropriate strategies based on data characteristics:

1. **Deletion Methods**
   - **Row deletion**: Remove rows with missing values when data is abundant and missing at random
   - **Column deletion**: Remove features with excessive missing values (e.g., >50%)

2. **Imputation Methods**
   - **Statistical imputation**: Mean, median, mode
   - **Model-based imputation**: KNN, regression, or more advanced methods
   - **Time series specific**: Forward fill, backward fill, interpolation

3. **Implementation Best Practices**
```python
   # Using scikit-learn for imputation
   from sklearn.impute import SimpleImputer, KNNImputer
   
   # For numerical data
   num_imputer = SimpleImputer(strategy='median')
   
   # For categorical data
   cat_imputer = SimpleImputer(strategy='most_frequent')
   
   # For more complex relationships
   knn_imputer = KNNImputer(n_neighbors=5)
```

## Dealing with Outliers

Identify and handle outliers appropriately:

1. **Detection Methods**
   - Statistical methods (Z-score, IQR)
   - Visualization (box plots, scatter plots)
   - Domain knowledge

2. **Handling Strategies**
   - Capping/Winsorizing (setting to percentile values)
   - Transformation (log, square root)
   - Isolation (treat as separate group)
   - Removal (when they're truly errors)

3. **Implementation Example**
```python
   # Using IQR method for outlier detection
   Q1 = df['feature'].quantile(0.25)
   Q3 = df['feature'].quantile(0.75)
   IQR = Q3 - Q1
   
   # Define bounds
   lower_bound = Q1 - 1.5 * IQR
   upper_bound = Q3 + 1.5 * IQR
   
   # Cap values
   df['feature_capped'] = df['feature'].clip(lower_bound, upper_bound)
```

## Standardization and Normalization

Scale numerical features appropriately:

1. **When to Standardize (Z-score scaling)**
   - For algorithms sensitive to feature magnitude (e.g., SVM, PCA)
   - When features have different units
   - Implementation: `(x - mean) / std`

2. **When to Normalize (Min-Max scaling)**
   - For algorithms requiring bounded inputs (e.g., neural networks)
   - When preserving distribution shape is important
   - Implementation: `(x - min) / (max - min)`

3. **Other Scaling Methods**
   - Robust scaling (using median and IQR)
   - Log transformation
   - Power transformation (Box-Cox, Yeo-Johnson)

4. **Implementation Best Practices**
```python
   from sklearn.preprocessing import StandardScaler, MinMaxScaler, RobustScaler
   
   # Z-score standardization
   scaler = StandardScaler()
   X_scaled = scaler.fit_transform(X_train)
   
   # Remember to only transform (not fit) on test data
   X_test_scaled = scaler.transform(X_test)
```

## Feature Encoding

Convert categorical variables to numerical format:

1. **Nominal Categories**
   - **One-Hot Encoding**: For unordered categories
   - **Binary Encoding**: Space-efficient for high-cardinality
   - **Target Encoding**: For high-cardinality, using target information

2. **Ordinal Categories**
   - **Ordinal Encoding**: For ordered categories
   - **Custom Mapping**: Based on domain knowledge

3. **Text Features**
   - **Bag of Words/TF-IDF**: For document classification
   - **Word Embeddings**: For semantic meaning

4. **Implementation Best Practices**
```python
   from sklearn.preprocessing import OneHotEncoder, OrdinalEncoder
   
   # One-hot encoding (sparse matrix output)
   encoder = OneHotEncoder(sparse=True, handle_unknown='ignore')
   X_encoded = encoder.fit_transform(X_categorical)
   
   # Ordinal encoding for ordered categories
   ordinal_encoder = OrdinalEncoder()
   X_encoded = ordinal_encoder.fit_transform(X_ordinal)
```

## Imbalanced Data

Handle class imbalance in classification tasks:

1. **Resampling Methods**
   - **Undersampling**: Reduce majority class samples
   - **Oversampling**: Increase minority class samples
   - **SMOTE**: Synthetic Minority Over-sampling Technique

2. **Algorithm-level Approaches**
   - **Class weighting**: Adjust algorithm to weight classes inversely to frequency
   - **Cost-sensitive learning**: Higher misclassification cost for minority class

3. **Evaluation Metrics**
   - Focus on F1-score, precision, recall instead of accuracy
   - Use ROC-AUC and Precision-Recall curves

4. **Implementation Example**
```python
   from imblearn.over_sampling import SMOTE
   from imblearn.under_sampling import RandomUnderSampler
   
   # Oversample minority class
   smote = SMOTE(random_state=42)
   X_resampled, y_resampled = smote.fit_resample(X, y)
   
   # Or using class weights in algorithms
   model = RandomForestClassifier(class_weight='balanced')
```

## Reproducible Pipelines

Create maintainable data cleaning workflows:

1. **Use Pipeline Objects**
   - Chain preprocessing steps
   - Ensure consistency between training and inference
   - Prevent data leakage

2. **Document Transformations**
   - Record all steps and parameters
   - Version control your preprocessing code
   - Log data quality metrics before and after

3. **Implementation Best Practices**
```python
   from sklearn.compose import ColumnTransformer
   from sklearn.pipeline import Pipeline
   
   # Define preprocessing for numerical and categorical features
   numeric_transformer = Pipeline(steps=[
       ('imputer', SimpleImputer(strategy='median')),
       ('scaler', StandardScaler())
   ])
   
   categorical_transformer = Pipeline(steps=[
       ('imputer', SimpleImputer(strategy='most_frequent')),
       ('encoder', OneHotEncoder(handle_unknown='ignore'))
   ])
   
   # Combine preprocessing steps
   preprocessor = ColumnTransformer(transformers=[
       ('num', numeric_transformer, numerical_cols),
       ('cat', categorical_transformer, categorical_cols)
   ])
   
   # Create full pipeline with model
   full_pipeline = Pipeline(steps=[
       ('preprocessor', preprocessor),
       ('model', RandomForestClassifier())
   ])
   
   # Now you can fit and predict with a single call
   full_pipeline.fit(X_train, y_train)
   predictions = full_pipeline.predict(X_test)
```

By following these best practices, you'll build more robust machine learning pipelines with clean, well-processed data, leading to better model performance and reliability.
