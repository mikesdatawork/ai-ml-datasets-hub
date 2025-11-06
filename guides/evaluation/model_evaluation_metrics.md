# Comprehensive Guide to Model Evaluation Metrics

Choosing the right evaluation metrics is crucial for assessing model performance and making informed decisions. This guide covers key metrics for different machine learning tasks.

## Table of Contents
- [Classification Metrics](#classification-metrics)
- [Regression Metrics](#regression-metrics)
- [Ranking and Recommendation Metrics](#ranking-and-recommendation-metrics)
- [Clustering Evaluation](#clustering-evaluation)
- [Multi-class and Imbalanced Scenarios](#multi-class-and-imbalanced-scenarios)
- [Time Series Evaluation](#time-series-evaluation)
- [Metric Selection Guidelines](#metric-selection-guidelines)

## Classification Metrics

### Basic Metrics
- **Accuracy**: Proportion of correct predictions
```
  Accuracy = (TP + TN) / (TP + TN + FP + FN)
```
  - *When to use*: Balanced datasets with equal error costs
  - *Limitations*: Misleading for imbalanced data

- **Precision**: Proportion of positive identifications that were actually correct
```
  Precision = TP / (TP + FP)
```
  - *When to use*: When false positives are costly
  - *Example*: Spam detection (avoid marking real emails as spam)

- **Recall (Sensitivity)**: Proportion of actual positives that were identified correctly
```
  Recall = TP / (TP + FN)
```
  - *When to use*: When false negatives are costly
  - *Example*: Disease screening (don't miss positive cases)

- **F1 Score**: Harmonic mean of precision and recall
```
  F1 = 2 * (Precision * Recall) / (Precision + Recall)
```
  - *When to use*: When balance between precision and recall is needed
  - *Limitations*: Doesn't account for true negatives

### Advanced Classification Metrics

- **ROC Curve and AUC**: Plots True Positive Rate vs. False Positive Rate at various thresholds
  - *When to use*: To evaluate model's ability to discriminate classes
  - *Interpretation*: AUC of 0.5 = random, 1.0 = perfect

- **Precision-Recall Curve**: Alternative to ROC for imbalanced datasets
  - *When to use*: When positive class is rare and more important
  - *Advantage*: More informative than ROC for imbalanced data

- **Log Loss (Cross-Entropy)**: Evaluates how well probability estimates are calibrated
```
  Log Loss = -1/N * Σ[y_i * log(p_i) + (1-y_i) * log(1-p_i)]
```
  - *When to use*: When probability estimates matter, not just class predictions
  - *Advantage*: Heavily penalizes confident wrong predictions

### Implementation Example
```python
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score
from sklearn.metrics import roc_auc_score, log_loss, confusion_matrix
from sklearn.metrics import precision_recall_curve, roc_curve, auc

# Basic metrics
accuracy = accuracy_score(y_true, y_pred)
precision = precision_score(y_true, y_pred)
recall = recall_score(y_true, y_pred)
f1 = f1_score(y_true, y_pred)

# Advanced metrics
# For probability predictions (y_prob)
roc_auc = roc_auc_score(y_true, y_prob)
loss = log_loss(y_true, y_prob)

# Curves
fpr, tpr, _ = roc_curve(y_true, y_prob)
roc_auc = auc(fpr, tpr)
precision, recall, _ = precision_recall_curve(y_true, y_prob)
```

## Regression Metrics

### Basic Metrics

- **Mean Absolute Error (MAE)**: Average absolute difference between predictions and actuals
```
  MAE = (1/n) * Σ|y_i - ŷ_i|
```
  - *When to use*: When outliers should not have extra influence
  - *Interpretation*: Error in same units as target variable

- **Mean Squared Error (MSE)**: Average squared difference between predictions and actuals
```
  MSE = (1/n) * Σ(y_i - ŷ_i)²
```
  - *When to use*: When larger errors should be penalized more
  - *Limitation*: Not in same units as target variable

- **Root Mean Squared Error (RMSE)**: Square root of MSE
```
  RMSE = √[(1/n) * Σ(y_i - ŷ_i)²]
```
  - *When to use*: Most common regression metric, in same units as target
  - *Properties*: Always ≥ MAE, difference indicates variance in errors

- **R² (Coefficient of Determination)**: Proportion of variance explained by the model
```
  R² = 1 - (Σ(y_i - ŷ_i)² / Σ(y_i - ȳ)²)
```
  - *When to use*: For interpretability (0-100% variance explained)
  - *Limitations*: Can be negative for poor models, doesn't indicate bias

### Advanced Regression Metrics

- **Huber Loss**: Combination of MAE and MSE, less sensitive to outliers
  - *When to use*: When dataset contains outliers but you still want to consider them

- **Mean Absolute Percentage Error (MAPE)**: Average percentage difference between predictions and actuals
```
  MAPE = (100%/n) * Σ|y_i - ŷ_i|/|y_i|
```
  - *When to use*: When scale-independent error is needed
  - *Limitation*: Undefined or infinite when actual values are zero

- **Explained Variance Score**: Similar to R² but doesn't account for systematic bias
```
  EVS = 1 - (Var(y - ŷ) / Var(y))
```
  - *When to use*: To specifically check variance explanation, allowing for bias

### Implementation Example
```python
from sklearn.metrics import mean_absolute_error, mean_squared_error, r2_score
from sklearn.metrics import explained_variance_score, mean_absolute_percentage_error

mae = mean_absolute_error(y_true, y_pred)
mse = mean_squared_error(y_true, y_pred)
rmse = mean_squared_error(y_true, y_pred, squared=False)  # RMSE
r2 = r2_score(y_true, y_pred)
evs = explained_variance_score(y_true, y_pred)

# MAPE (handle zero values appropriately)
def mape(y_true, y_pred):
    mask = y_true != 0
    return np.mean(np.abs((y_true[mask] - y_pred[mask]) / y_true[mask])) * 100
```

## Ranking and Recommendation Metrics

### Relevance Ranking Metrics

- **Mean Average Precision (MAP)**: Mean of average precision scores for each query
  - *When to use*: Search and retrieval tasks, recommendation systems

- **Normalized Discounted Cumulative Gain (NDCG)**: Evaluates ranking quality with graded relevance
  - *When to use*: When items have different levels of relevance
  - *Advantage*: Accounts for position in ranked list

- **Hit Ratio**: Proportion of users for whom at least one relevant item was recommended
  - *When to use*: Simple evaluation of recommendation coverage

### Implementation Example
```python
from sklearn.metrics import ndcg_score
import numpy as np

# NDCG example
# y_true contains relevance scores for documents
ndcg = ndcg_score(y_true=[3, 2, 1, 0, 0], y_score=[0.9, 0.8, 0.7, 0.6, 0.5])

# Hit Ratio @ K
def hit_ratio_at_k(recommended_items, relevant_items, k=10):
    hits = len(set(recommended_items[:k]) & set(relevant_items))
    return 1.0 if hits > 0 else 0.0
```

## Clustering Evaluation

### Internal Validation Metrics

- **Silhouette Coefficient**: Measures cohesion and separation of clusters
  - *Range*: -1 to 1 (higher is better)
  - *When to use*: When true labels are unknown

- **Davies-Bouldin Index**: Average similarity of each cluster with its most similar cluster
  - *Range*: Lower is better
  - *When to use*: To identify compact, well-separated clusters

- **Calinski-Harabasz Index**: Ratio of between-cluster to within-cluster dispersion
  - *Range*: Higher is better
  - *When to use*: For dense, globular clusters

### External Validation Metrics

- **Adjusted Rand Index (ARI)**: Similarity between two clusterings, adjusted for chance
  - *Range*: -1 to 1 (1 = perfect match)
  - *When to use*: When true labels are available

- **Normalized Mutual Information (NMI)**: Normalized measure of clustering quality
  - *Range*: 0 to 1 (higher is better)
  - *When to use*: To compare clusterings with different numbers of clusters

### Implementation Example
```python
from sklearn.metrics import silhouette_score, davies_bouldin_score, calinski_harabasz_score
from sklearn.metrics import adjusted_rand_score, normalized_mutual_info_score

# Internal validation (no true labels needed)
silhouette = silhouette_score(X, cluster_labels)
db_index = davies_bouldin_score(X, cluster_labels)
ch_score = calinski_harabasz_score(X, cluster_labels)

# External validation (requires true labels)
ari = adjusted_rand_score(true_labels, cluster_labels)
nmi = normalized_mutual_info_score(true_labels, cluster_labels)
```

## Multi-class and Imbalanced Scenarios

### Multi-class Metrics

- **Macro-averaging**: Calculate metrics for each class and average (equal class weights)
  - *When to use*: When all classes are equally important

- **Micro-averaging**: Calculate metrics from total true/false positives/negatives
  - *When to use*: When class imbalance exists and overall performance matters

- **Weighted-averaging**: Calculate metrics for each class and average weighted by class frequency
  - *When to use*: When classes are imbalanced but you want to account for their frequency

### Imbalanced Data Metrics

- **Balanced Accuracy**: Average of sensitivity and specificity
```
  Balanced Accuracy = (Sensitivity + Specificity) / 2
```
  - *When to use*: For imbalanced datasets instead of standard accuracy

- **Cohen's Kappa**: Agreement between model predictions and true labels, accounting for chance
  - *When to use*: For imbalanced classification and multi-class problems

- **G-mean**: Geometric mean of sensitivity and specificity
```
  G-mean = √(Sensitivity * Specificity)
```
  - *When to use*: When balanced performance on both classes is important

### Implementation Example
```python
from sklearn.metrics import balanced_accuracy_score, cohen_kappa_score
from sklearn.metrics import precision_recall_fscore_support
import numpy as np

balanced_acc = balanced_accuracy_score(y_true, y_pred)
kappa = cohen_kappa_score(y_true, y_pred)

# Macro, micro, and weighted metrics
precision_macro, recall_macro, f1_macro, _ = precision_recall_fscore_support(y_true, y_pred, average='macro')
precision_micro, recall_micro, f1_micro, _ = precision_recall_fscore_support(y_true, y_pred, average='micro')
precision_weighted, recall_weighted, f1_weighted, _ = precision_recall_fscore_support(y_true, y_pred, average='weighted')

# G-mean for binary classification
def g_mean(y_true, y_pred):
    tn, fp, fn, tp = confusion_matrix(y_true, y_pred).ravel()
    sensitivity = tp / (tp + fn)
    specificity = tn / (tn + fp)
    return np.sqrt(sensitivity * specificity)
```

## Time Series Evaluation

### Forecasting Metrics

- **Mean Absolute Scaled Error (MASE)**: MAE scaled by in-sample MAE from naive forecast
  - *When to use*: To compare forecasts across different scales
  - *Advantage*: Scale-independent and handles zero values well

- **Symmetric Mean Absolute Percentage Error (SMAPE)**: Alternative to MAPE that handles zero values
```
  SMAPE = (100%/n) * Σ[2 * |y_i - ŷ_i| / (|y_i| + |ŷ_i|)]
```
  - *When to use*: For percentage error when data contains zeros

- **Weighted Absolute Percentage Error (WAPE)**: Sum of absolute errors divided by sum of actuals
```
  WAPE = Σ|y_i - ŷ_i| / Σ|y_i|
```
  - *When to use*: For overall percentage error not affected by individual percentages

### Time Series Cross-Validation

- **Time Series Split**: Forward-chaining validation preserving temporal order
  - *When to use*: Always for time series to prevent data leakage

- **Multiple Horizon Evaluation**: Evaluate performance at different forecast horizons
  - *When to use*: When forecast quality at specific future points matters

### Implementation Example
```python
import numpy as np
from sklearn.metrics import mean_absolute_error
from sklearn.model_selection import TimeSeriesSplit

# SMAPE implementation
def smape(y_true, y_pred):
    return 100 * np.mean(2.0 * np.abs(y_pred - y_true) / (np.abs(y_true) + np.abs(y_pred)))

# WAPE implementation
def wape(y_true, y_pred):
    return np.sum(np.abs(y_true - y_pred)) / np.sum(np.abs(y_true))

# Time series cross-validation
tscv = TimeSeriesSplit(n_splits=5)
for train_index, test_index in tscv.split(X):
    X_train, X_test = X[train_index], X[test_index]
    y_train, y_test = y[train_index], y[test_index]
    model.fit(X_train, y_train)
    y_pred = model.predict(X_test)
    error = mean_absolute_error(y_test, y_pred)
    print(f"Fold error: {error}")
```

## Metric Selection Guidelines

### Key Considerations

1. **Business Impact**:
   - What errors are most costly to the business?
   - Is precision or recall more important?

2. **Data Characteristics**:
   - Is the dataset imbalanced?
   - Does the data contain outliers?

3. **Model Purpose**:
   - Is the model for prediction, ranking, or explanation?
   - Do you need probability estimates or just classifications?

4. **Domain-Specific Requirements**:
   - Are there industry-standard metrics?
   - Are there regulatory requirements?

### Best Practices

1. **Use multiple complementary metrics** rather than relying on a single one
2. **Align metrics with business objectives** whenever possible
3. **Consider the impact of thresholds** on classification metrics
4. **Validate metrics across different data splits** to ensure robustness
5. **Report confidence intervals** for metrics when possible
6. **Use visualizations** (ROC curves, PR curves) to gain deeper insights

By selecting appropriate evaluation metrics and understanding their implications, you can better assess model performance, compare different approaches, and make informed decisions about model deployment and improvement.
