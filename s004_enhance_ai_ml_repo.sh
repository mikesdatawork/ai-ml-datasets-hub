#!/bin/bash

# s004_enhance_ai_ml_repo.sh
# Comprehensive script to enhance the AI/ML datasets hub with additional structure and content

echo "🚀 Enhancing AI/ML Datasets Hub with expanded content and structure"

# Ensure we're in the repository directory
if [ ! -f "README.md" ] || [ ! -f "datasets.md" ]; then
    echo "❌ Error: Must run from repository directory containing README.md and datasets.md"
    exit 1
fi

# Variables
REPO_NAME="ai-ml-datasets-hub"
GITHUB_USERNAME="mikesdatawork"
REPO_URL="https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"

# 1. Create enhanced directory structure
echo "📂 Creating directory structure..."

mkdir -p datasets/{vision,nlp,tabular,time-series,graph,audio,multimodal}
mkdir -p examples
mkdir -p guides/{preprocessing,evaluation,selection,pipelines}
mkdir -p notebooks

# 2. Create category-specific dataset files
echo "📊 Creating specialized dataset files..."

# Vision Datasets
cat > datasets/vision/README.md << 'EOF'
# Computer Vision Datasets

A curated collection of datasets specifically for computer vision tasks.

| Dataset | Size | Task Type | URL | Description |
|---------|------|-----------|-----|-------------|
| ImageNet | 14M images | Classification | [Link](https://www.image-net.org/) | Standard benchmark with 1000+ object categories |
| COCO | 330K images | Object Detection, Segmentation | [Link](https://cocodataset.org/) | Common Objects in Context with segmentation masks |
| CIFAR-10/100 | 60K images | Classification | [Link](https://www.cs.toronto.edu/~kriz/cifar.html) | Small, well-labeled images in 10 or 100 classes |
| Pascal VOC | 11K images | Detection, Segmentation | [Link](http://host.robots.ox.ac.uk/pascal/VOC/) | Visual Object Classes challenge dataset |
| Open Images | 9M images | Classification, Detection | [Link](https://storage.googleapis.com/openimages/web/index.html) | Large-scale dataset with 6000+ object categories |
| MNIST | 70K images | Classification | [Link](http://yann.lecun.com/exdb/mnist/) | Handwritten digits for beginners |
| Fashion-MNIST | 70K images | Classification | [Link](https://github.com/zalandoresearch/fashion-mnist) | Clothing items, drop-in replacement for MNIST |
| KITTI | 15K images | Autonomous Driving | [Link](http://www.cvlibs.net/datasets/kitti/) | Autonomous driving dataset with 3D annotations |
| CelebA | 200K images | Face Attributes | [Link](https://mmlab.ie.cuhk.edu.hk/projects/CelebA.html) | Celebrity faces with attribute annotations |
| MS-COCO Captions | 330K images | Image Captioning | [Link](https://cocodataset.org/#captions-2015) | Images with human-annotated captions |

## Common Uses in AI/ML Pipelines

- **Model Training**: Pre-training vision models or fine-tuning existing architectures
- **Transfer Learning**: Using pre-trained weights on these datasets for custom tasks
- **Benchmarking**: Evaluating new vision algorithms against established standards
- **Data Augmentation**: Practicing image transformation techniques
- **Multi-modal Learning**: Combining vision data with other data types
EOF

# NLP Datasets
cat > datasets/nlp/README.md << 'EOF'
# Natural Language Processing Datasets

A curated collection of datasets specifically for NLP tasks.

| Dataset | Size | Task Type | URL | Description |
|---------|------|-----------|-----|-------------|
| GLUE Benchmark | 9 tasks | Multiple NLP tasks | [Link](https://gluebenchmark.com/) | Collection of 9 NLP understanding tasks |
| SuperGLUE | 8 tasks | Multiple NLP tasks | [Link](https://super.gluebenchmark.com/) | More challenging extension of GLUE |
| SQuAD | 100K+ questions | Question Answering | [Link](https://rajpurkar.github.io/SQuAD-explorer/) | Stanford Question Answering Dataset |
| WikiText | 103M tokens | Language Modeling | [Link](https://github.com/salesforce/WikiText) | Long-form Wikipedia articles for LM |
| CoNLL-2003 | 22K sentences | Named Entity Recognition | [Link](https://www.clips.uantwerpen.be/conll2003/ner/) | News articles with NER annotations |
| IMDB Reviews | 50K reviews | Sentiment Analysis | [Link](https://ai.stanford.edu/~amaas/data/sentiment/) | Movie reviews labeled as positive or negative |
| WMT Datasets | Varies | Machine Translation | [Link](https://www.statmt.org/wmt20/) | Parallel corpora for translation tasks |
| CNN/Daily Mail | 300K articles | Summarization | [Link](https://github.com/abisee/cnn-dailymail) | News articles and summaries |
| HotpotQA | 113K questions | Multi-hop QA | [Link](https://hotpotqa.github.io/) | Questions requiring reasoning across documents |
| BookCorpus | 11K books | Pretraining | [Link](https://github.com/soskek/bookcorpus) | Books for unsupervised language learning |

## Common Uses in AI/ML Pipelines

- **Language Model Training**: Pretraining and fine-tuning transformers
- **Semantic Understanding**: Training models to comprehend context and meaning
- **Task-specific Fine-tuning**: Adapting general models to specific NLP tasks
- **Multilingual Development**: Cross-language transfer learning
- **Evaluation**: Benchmarking language understanding capabilities
EOF

# Tabular Datasets
cat > datasets/tabular/README.md << 'EOF'
# Tabular Datasets

A curated collection of structured tabular datasets for machine learning.

| Dataset | Rows | Features | Task Type | URL | Description |
|---------|------|----------|-----------|-----|-------------|
| Adult Census Income | 48K | 14 | Classification | [Link](https://archive.ics.uci.edu/ml/datasets/adult) | Predict income exceeds $50K/year |
| Titanic | 1.3K | 10 | Classification | [Link](https://www.kaggle.com/c/titanic) | Survival prediction dataset |
| House Prices | 1.5K | 80 | Regression | [Link](https://www.kaggle.com/c/house-prices-advanced-regression-techniques) | Housing price prediction |
| Credit Card Fraud | 284K | 30 | Anomaly Detection | [Link](https://www.kaggle.com/mlg-ulb/creditcardfraud) | Highly imbalanced fraud detection |
| Iris | 150 | 4 | Classification | [Link](https://archive.ics.uci.edu/ml/datasets/iris) | Classic flower classification |
| Wine Quality | 6.5K | 12 | Regression | [Link](https://archive.ics.uci.edu/ml/datasets/wine+quality) | Chemical properties of wine samples |
| Bank Marketing | 45K | 16 | Classification | [Link](https://archive.ics.uci.edu/ml/datasets/bank+marketing) | Telemarketing campaign results |
| Medical Cost | 1.3K | 7 | Regression | [Link](https://www.kaggle.com/mirichoi0218/insurance) | Personal medical costs prediction |
| Bike Sharing | 17K | 12 | Regression | [Link](https://archive.ics.uci.edu/ml/datasets/bike+sharing+dataset) | Hourly and daily bike rental counts |
| Avocado Prices | 18K | 14 | Time Series | [Link](https://www.kaggle.com/neuromusic/avocado-prices) | Historical avocado prices and volumes |

## Common Uses in AI/ML Pipelines

- **Feature Engineering**: Practicing data transformation and creation
- **Model Comparison**: Testing different algorithms on structured data
- **Hyperparameter Tuning**: Optimizing model parameters
- **Imbalanced Learning**: Handling class imbalance problems
- **Interpretability**: Building explainable ML models
EOF

# Time Series Datasets
cat > datasets/time-series/README.md << 'EOF'
# Time Series Datasets

A curated collection of sequential data for time series analysis and forecasting.

| Dataset | Points | Frequency | Task Type | URL | Description |
|---------|--------|-----------|-----------|-----|-------------|
| M4 Competition | 100K series | Multiple | Forecasting | [Link](https://github.com/Mcompetitions/M4-methods) | 100K time series from different domains |
| UCR Time Series Archive | 128 datasets | Varies | Classification | [Link](https://www.cs.ucr.edu/~eamonn/time_series_data_2018/) | Benchmark datasets for time series classification |
| ETT | 8 years | Hourly | Forecasting | [Link](https://github.com/zhouhaoyi/ETDataset) | Electricity Transformer Temperature data |
| Electricity | 3 years | Hourly | Forecasting | [Link](https://archive.ics.uci.edu/ml/datasets/ElectricityLoadDiagrams20112014) | Electricity consumption data |
| Weather | 5 years | Daily | Forecasting | [Link](https://www.kaggle.com/datasets/sumanthvrao/daily-climate-time-series-data) | Temperature, humidity, wind speed data |
| Air Quality | 5 years | Hourly | Forecasting | [Link](https://archive.ics.uci.edu/ml/datasets/Beijing+PM2.5+Data) | PM2.5 concentration and weather data |
| Stock Prices | Varies | Daily | Forecasting | [Link](https://www.kaggle.com/datasets/borismarjanovic/price-volume-data-for-all-us-stocks-etfs) | Historical stock price data |
| Traffic | 1 year | Hourly | Forecasting | [Link](https://archive.ics.uci.edu/ml/datasets/Metro+Interstate+Traffic+Volume) | Interstate highway traffic volume data |
| Human Activity | 10K instances | 128Hz | Classification | [Link](https://archive.ics.uci.edu/ml/datasets/human+activity+recognition+using+smartphones) | Smartphone sensor data for activity recognition |
| ECG Heartbeat | 109K beats | Varies | Classification | [Link](https://www.kaggle.com/shayanfazeli/heartbeat) | ECG signals for arrhythmia detection |

## Common Uses in AI/ML Pipelines

- **Forecasting**: Predicting future values based on historical patterns
- **Anomaly Detection**: Identifying unusual patterns in sequential data
- **Pattern Recognition**: Discovering recurring patterns in time-dependent data
- **Seasonality Analysis**: Modeling periodic fluctuations in time series
- **Feature Extraction**: Creating meaningful features from temporal data
EOF

# Graph Datasets
cat > datasets/graph/README.md << 'EOF'
# Graph and Network Datasets

A curated collection of graph and network datasets for relationship modeling and analysis.

| Dataset | Nodes | Edges | Task Type | URL | Description |
|---------|-------|-------|-----------|-----|-------------|
| SNAP Social Networks | Varies | Varies | Node Classification, Link Prediction | [Link](https://snap.stanford.edu/data/) | Large collection of network datasets |
| Cora | 2.7K | 5.4K | Node Classification | [Link](https://relational.fit.cvut.cz/dataset/CORA) | Citation network of scientific papers |
| Protein-Protein Interaction | 3K | 6K | Link Prediction | [Link](https://snap.stanford.edu/biodata/datasets/10000/10000-PP-Pathways.html) | Biological network of protein interactions |
| Amazon Co-purchase | 334K | 925K | Recommendation | [Link](https://snap.stanford.edu/data/amazon0302.html) | Product co-purchasing network |
| Bitcoin Transaction | 5M | 21M | Anomaly Detection | [Link](https://senseable2015-6.mit.edu/bitcoin/) | Bitcoin transaction network |
| Reddit Hyperlink | 55K | 858K | Community Detection | [Link](https://snap.stanford.edu/data/soc-RedditHyperlinks.html) | Hyperlinks between subreddits |
| OGBN-Papers100M | 111M | 1.6B | Node Classification | [Link](https://ogb.stanford.edu/docs/nodeprop/#ogbn-papers100M) | Massive academic paper citation network |
| MovieLens | 10K users, 72K movies | 10M ratings | Recommendation | [Link](https://grouplens.org/datasets/movielens/) | Movie ratings for recommendation systems |
| GitHub Social Network | 37K | 289K | Social Network Analysis | [Link](https://snap.stanford.edu/data/github-social.html) | User-user following relations on GitHub |
| Patent Citation | 3.8M | 16.5M | Temporal Graph Analysis | [Link](https://snap.stanford.edu/data/cit-Patents.html) | US patent dataset with citations |

## Common Uses in AI/ML Pipelines

- **Graph Neural Networks**: Training models that operate on graph structures
- **Community Detection**: Identifying clusters in network data
- **Link Prediction**: Predicting missing or future connections
- **Node Classification**: Labeling nodes based on their connections
- **Recommendation Systems**: Using graph structure for personalized recommendations
- **Knowledge Graphs**: Building structured representations of relationships
EOF

# Audio Datasets
cat > datasets/audio/README.md << 'EOF'
# Audio and Speech Datasets

A curated collection of audio datasets for speech recognition, sound classification, and audio processing.

| Dataset | Size | Duration | Task Type | URL | Description |
|---------|------|----------|-----------|-----|-------------|
| LibriSpeech | 1000 hours | Various | Speech Recognition | [Link](https://www.openslr.org/12) | Read English speech from audiobooks |
| Common Voice | 9000+ hours | Various | Speech Recognition | [Link](https://commonvoice.mozilla.org/datasets) | Multi-language crowd-sourced speech |
| AudioSet | 2M clips | 10s each | Sound Classification | [Link](https://research.google.com/audioset/) | Large-scale audio events dataset |
| ESC-50 | 2000 clips | 5s each | Environmental Sound | [Link](https://github.com/karolpiczak/ESC-50) | Environmental sound classification |
| UrbanSound8K | 8732 clips | ≤4s each | Urban Sound | [Link](https://urbansounddataset.weebly.com/) | Urban sound classification |
| GTZAN | 1000 clips | 30s each | Music Classification | [Link](https://marsyas.info/downloads/datasets.html) | Music genre classification |
| VoxCeleb | 1M+ utterances | Various | Speaker Recognition | [Link](https://www.robots.ox.ac.uk/~vgg/data/voxceleb/) | Speaker identification in videos |
| RAVDESS | 7356 files | 2-4s each | Emotion Recognition | [Link](https://zenodo.org/record/1188976) | Emotional speech and song |
| FSD50K | 51K clips | Various | Sound Event Detection | [Link](https://zenodo.org/record/4060432) | Freesound audio tagging dataset |
| Spoken Wikipedia | 1000+ hours | Various | Long-form ASR | [Link](https://nats.gitlab.io/swc/) | Long-form spoken articles |

## Common Uses in AI/ML Pipelines

- **Speech Recognition**: Converting spoken language to text
- **Speaker Identification**: Recognizing who is speaking
- **Audio Classification**: Categorizing sounds and audio events
- **Emotion Recognition**: Detecting emotional states from voice
- **Audio Preprocessing**: Noise reduction and feature extraction
- **Music Information Retrieval**: Analyzing musical content
EOF

# Multimodal Datasets
cat > datasets/multimodal/README.md << 'EOF'
# Multimodal Datasets

A curated collection of datasets that combine multiple data types (text, images, audio, etc.).

| Dataset | Size | Modalities | Task Type | URL | Description |
|---------|------|------------|-----------|-----|-------------|
| MS COCO | 330K images | Image+Text | Image Captioning, VQA | [Link](https://cocodataset.org/) | Images with captions and object annotations |
| VQA | 265K images | Image+Text | Visual Question Answering | [Link](https://visualqa.org/) | Images with questions and answers |
| Flickr30k | 31K images | Image+Text | Image Captioning | [Link](http://shannon.cs.illinois.edu/DenotationGraph/) | Images with 5 captions each |
| AudioSet | 2M videos | Audio+Video | Audio-Visual Recognition | [Link](https://research.google.com/audioset/) | YouTube clips with audio events |
| How2 | 2000 hours | Video+Text | Video Understanding | [Link](https://github.com/srvk/how2-dataset) | Instructional videos with transcriptions |
| CMU-MOSEI | 23K segments | Video+Audio+Text | Multimodal Sentiment | [Link](http://multicomp.cs.cmu.edu/resources/cmu-mosei-dataset/) | Multimodal sentiment and emotion |
| MMIMDB | 26K movies | Image+Text | Multi-label Classification | [Link](http://lisi1.unal.edu.co/mmimdb/) | Movie metadata with posters |
| WebVid | 10M videos | Video+Text | Video Retrieval | [Link](https://github.com/m-bain/webvid) | Video-text pairs from the web |
| AV-MNIST | 70K samples | Audio+Image | Cross-modal learning | [Link](https://github.com/timbmg/av-mnist) | Audio-visual version of MNIST |
| HowTo100M | 136M clips | Video+Text | Video Understanding | [Link](https://www.di.ens.fr/willow/research/howto100m/) | Narrated instructional videos |

## Common Uses in AI/ML Pipelines

- **Cross-modal Learning**: Training models to understand relationships between modalities
- **Joint Representations**: Creating unified embeddings across different data types
- **Multimodal Fusion**: Combining information from different sources
- **Transfer Learning**: Using knowledge from one modality to enhance another
- **Zero-shot Learning**: Generalizing to unseen classes using multimodal cues
EOF

# 3. Create example notebooks (as markdown)
echo "📓 Creating example notebooks..."

cat > notebooks/tabular_data_exploration.md << 'EOF'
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
EOF

cat > notebooks/nlp_text_preprocessing.md << 'EOF'
# NLP Text Preprocessing and Feature Extraction

This notebook demonstrates common text preprocessing and feature extraction techniques for NLP tasks.

## Dataset Loading and Exploration
```python
import pandas as pd
import numpy as np
import re
import nltk
import matplotlib.pyplot as plt
import seaborn as sns
from nltk.corpus import stopwords
from nltk.stem import WordNetLemmatizer
from sklearn.feature_extraction.text import CountVectorizer, TfidfVectorizer
from wordcloud import WordCloud

# Download necessary NLTK resources
nltk.download('punkt')
nltk.download('stopwords')
nltk.download('wordnet')

# Load the IMDB Movie Reviews dataset
url = "https://raw.githubusercontent.com/AI-Lab-Makerere/NLP-Tutorials/master/datasets/IMDB-Sample.csv"
df = pd.read_csv(url)
print(f"Dataset shape: {df.shape}")
df.head()

# Check class distribution
plt.figure(figsize=(6, 4))
df['sentiment'].value_counts().plot(kind='bar', color=['skyblue', 'salmon'])
plt.title('Sentiment Distribution')
plt.xlabel('Sentiment')
plt.ylabel('Count')
plt.xticks(rotation=0)
plt.show()

# Examine text length distribution
df['text_length'] = df['review'].apply(len)
plt.figure(figsize=(10, 6))
sns.histplot(data=df, x='text_length', hue='sentiment', bins=50, kde=True)
plt.title('Review Length by Sentiment')
plt.xlabel('Text Length')
plt.show()
```

## Text Preprocessing Functions
```python
def clean_text(text):
    """Basic text cleaning function"""
    # Convert to lowercase
    text = text.lower()
    
    # Remove HTML tags
    text = re.sub(r'<.*?>', '', text)
    
    # Remove URLs
    text = re.sub(r'http\S+|www\S+|https\S+', '', text)
    
    # Remove punctuation and special characters
    text = re.sub(r'[^\w\s]', '', text)
    
    # Remove numbers
    text = re.sub(r'\d+', '', text)
    
    # Remove extra whitespace
    text = re.sub(r'\s+', ' ', text).strip()
    
    return text

def tokenize_text(text):
    """Tokenize text into words"""
    return nltk.word_tokenize(text)

def remove_stopwords(tokens):
    """Remove stop words from token list"""
    stop_words = set(stopwords.words('english'))
    return [token for token in tokens if token not in stop_words]

def lemmatize_tokens(tokens):
    """Lemmatize tokens to get base forms"""
    lemmatizer = WordNetLemmatizer()
    return [lemmatizer.lemmatize(token) for token in tokens]

def preprocess_text(text):
    """Complete preprocessing pipeline"""
    text = clean_text(text)
    tokens = tokenize_text(text)
    tokens = remove_stopwords(tokens)
    tokens = lemmatize_tokens(tokens)
    return ' '.join(tokens)

# Apply preprocessing to the dataset
df['processed_text'] = df['review'].apply(preprocess_text)
print("Original text:")
print(df['review'].iloc[0][:300] + "...")
print("\nProcessed text:")
print(df['processed_text'].iloc[0][:300] + "...")
```

## Feature Extraction
```python
# Bag-of-Words (BoW) representation
bow_vectorizer = CountVectorizer(max_features=5000)
X_bow = bow_vectorizer.fit_transform(df['processed_text'])

print(f"BoW shape: {X_bow.shape}")
print(f"BoW vocabulary size: {len(bow_vectorizer.vocabulary_)}")

# Display top 10 most frequent words
word_freq = dict(zip(bow_vectorizer.get_feature_names_out(), X_bow.sum(axis=0).tolist()[0]))
sorted_word_freq = sorted(word_freq.items(), key=lambda x: x[1], reverse=True)
print("\nTop 10 most frequent words:")
for word, freq in sorted_word_freq[:10]:
    print(f"{word}: {freq}")

# TF-IDF representation
tfidf_vectorizer = TfidfVectorizer(max_features=5000)
X_tfidf = tfidf_vectorizer.fit_transform(df['processed_text'])

print(f"\nTF-IDF shape: {X_tfidf.shape}")

# Generate word clouds for each sentiment
plt.figure(figsize=(16, 8))

# Positive reviews word cloud
plt.subplot(1, 2, 1)
positive_text = ' '.join(df[df['sentiment'] == 'positive']['processed_text'].tolist())
positive_wordcloud = WordCloud(width=800, height=400, background_color='white', colormap='viridis').generate(positive_text)
plt.imshow(positive_wordcloud, interpolation='bilinear')
plt.title('Positive Reviews Word Cloud')
plt.axis('off')

# Negative reviews word cloud
plt.subplot(1, 2, 2)
negative_text = ' '.join(df[df['sentiment'] == 'negative']['processed_text'].tolist())
negative_wordcloud = WordCloud(width=800, height=400, background_color='white', colormap='inferno').generate(negative_text)
plt.imshow(negative_wordcloud, interpolation='bilinear')
plt.title('Negative Reviews Word Cloud')
plt.axis('off')

plt.tight_layout()
plt.show()
```

## Simple Classification Model
```python
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.metrics import classification_report, confusion_matrix, accuracy_score

# Create target variable
y = (df['sentiment'] == 'positive').astype(int)

# Split the data
X_train, X_test, y_train, y_test = train_test_split(X_tfidf, y, test_size=0.2, random_state=42)

# Train a simple logistic regression model
model = LogisticRegression(max_iter=1000, C=1.0)
model.fit(X_train, y_train)

# Make predictions
y_pred = model.predict(X_test)

# Evaluate the model
print("Model Accuracy:", accuracy_score(y_test, y_pred))
print("\nClassification Report:")
print(classification_report(y_test, y_pred, target_names=['Negative', 'Positive']))

# Display confusion matrix
plt.figure(figsize=(8, 6))
cm = confusion_matrix(y_test, y_pred)
sns.heatmap(cm, annot=True, fmt='d', cmap='Blues', xticklabels=['Negative', 'Positive'], yticklabels=['Negative', 'Positive'])
plt.title('Confusion Matrix')
plt.xlabel('Predicted Label')
plt.ylabel('True Label')
plt.show()
```

## Key Takeaways

1. Text preprocessing is crucial for NLP tasks - it reduces noise and standardizes text
2. Feature extraction transforms text into numerical representations for ML models
3. Consider various representation methods (BoW, TF-IDF, embeddings) for different tasks
4. Visualizations like word clouds help understand the dataset characteristics
5. Even simple models like logistic regression can perform well with good text features
EOF

# 4. Create guides
echo "📚 Creating guides and documentation..."

cat > guides/preprocessing/data_cleaning_best_practices.md << 'EOF'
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
EOF

cat > guides/evaluation/model_evaluation_metrics.md << 'EOF'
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
EOF

cat > guides/pipelines/ml_data_pipeline_architecture.md << 'EOF'
# Building Scalable ML Data Pipelines

This guide outlines architectures, best practices, and implementation strategies for building robust machine learning data pipelines.

## Table of Contents
- [Pipeline Architecture Overview](#pipeline-architecture-overview)
- [Data Ingestion Strategies](#data-ingestion-strategies)
- [Data Preprocessing Components](#data-preprocessing-components)
- [Feature Engineering Pipelines](#feature-engineering-pipelines)
- [Data Validation and Quality](#data-validation-and-quality)
- [Scalable Processing Frameworks](#scalable-processing-frameworks)
- [MLOps Integration](#mlops-integration)
- [Pipeline Design Patterns](#pipeline-design-patterns)

## Pipeline Architecture Overview

### Standard ML Pipeline Components
```
[Data Sources] → [Ingestion] → [Validation] → [Preprocessing] → [Feature Engineering] 
                → [Feature Store] → [Training] → [Evaluation] → [Deployment]
```

### Key Design Principles

1. **Modularity**: Isolate components with clear interfaces
2. **Reproducibility**: Ensure identical outputs for identical inputs
3. **Scalability**: Handle growing data volumes
4. **Monitoring**: Track pipeline health and data quality
5. **Versioning**: Maintain history of data, features, and transformations

### Implementation Approaches

1. **Batch Processing**
   - Best for: Large historical datasets, daily/weekly model retraining
   - Technologies: Apache Spark, Airflow, AWS Glue

2. **Stream Processing**
   - Best for: Real-time predictions, online learning
   - Technologies: Apache Kafka, Apache Flink, Spark Streaming

3. **Hybrid Architectures**
   - Lambda Architecture: Batch + Stream processing paths
   - Kappa Architecture: Unified processing through streaming

## Data Ingestion Strategies

### Source Connectivity

1. **Structured Data Sources**
   - Databases: PostgreSQL, MySQL, SQL Server
   - Data Warehouses: Snowflake, Redshift, BigQuery
   - APIs: REST, GraphQL, SOAP

2. **Unstructured Data Sources**
   - Object Storage: S3, GCS, Azure Blob
   - Document Stores: MongoDB, Elasticsearch
   - File Systems: HDFS, NFS, Local

### Ingestion Patterns

1. **Full Extract**
   - Copy entire dataset with each run
   - Simple but inefficient for large datasets
   - Example implementation:
```python
   def full_extract(connection_params, table_name, output_path):
       with create_connection(connection_params) as conn:
           query = f"SELECT * FROM {table_name}"
           df = pd.read_sql(query, conn)
           df.to_parquet(output_path)
```

2. **Incremental Extract**
   - Only fetch new/changed data since last run
   - Requires tracking watermarks (timestamps, IDs)
   - Example implementation:
```python
   def incremental_extract(connection_params, table_name, output_path, last_watermark):
       with create_connection(connection_params) as conn:
           query = f"SELECT * FROM {table_name} WHERE updated_at > '{last_watermark}'"
           new_data = pd.read_sql(query, conn)
           # Update watermark for next run
           if not new_data.empty:
               current_watermark = new_data['updated_at'].max()
               save_watermark(current_watermark)
           # Append or merge with existing data
           new_data.to_parquet(output_path, append=True)
```

3. **Change Data Capture (CDC)**
   - Track database change logs
   - Capture inserts, updates, deletes
   - Technologies: Debezium, AWS DMS, GoldenGate

### Data Serialization

Common formats and their tradeoffs:

| Format | Pros | Cons | Best For |
|--------|------|------|----------|
| Parquet | Columnar, compressed, schema | Not human-readable | Analytics, ML |
| Avro | Schema evolution, compact | Complex | Stream processing |
| JSON | Human-readable, flexible | Verbose, no schema | APIs, document data |
| CSV | Simple, universal | Inefficient, schema issues | Small, simple datasets |
| Protocol Buffers | Fast, compact | Learning curve | RPC, performance-critical |

## Data Preprocessing Components

### Common Preprocessing Steps

1. **Data Cleaning**
   - Missing value handling
   - Outlier detection
   - Deduplication
   - Error correction

2. **Data Transformation**
   - Type conversions
   - Normalization/standardization
   - Tokenization for text
   - Image resizing

3. **Data Reduction**
   - Feature selection
   - Dimensionality reduction
   - Sampling
   - Aggregation

### Preprocessing Pipeline Architecture
```python
from sklearn.compose import ColumnTransformer
from sklearn.pipeline import Pipeline
from sklearn.impute import SimpleImputer
from sklearn.preprocessing import StandardScaler, OneHotEncoder

# Define preprocessing for numerical and categorical features
numerical_transformer = Pipeline(steps=[
    ('imputer', SimpleImputer(strategy='median')),
    ('scaler', StandardScaler())
])

categorical_transformer = Pipeline(steps=[
    ('imputer', SimpleImputer(strategy='constant', fill_value='missing')),
    ('encoder', OneHotEncoder(handle_unknown='ignore'))
])

# Combine preprocessing steps
preprocessor = ColumnTransformer(transformers=[
    ('num', numerical_transformer, numerical_columns),
    ('cat', categorical_transformer, categorical_columns)
])

# Save the preprocessor for reuse in inference
from joblib import dump
dump(preprocessor, 'preprocessor.joblib')
```

### Handling Different Data Types

1. **Text Preprocessing**
   - Tokenization
   - Stop word removal
   - Stemming/lemmatization
   - Embedding generation

2. **Image Preprocessing**
   - Resizing
   - Normalization
   - Augmentation
   - Feature extraction

3. **Time Series Preprocessing**
   - Resampling
   - Imputation
   - Detrending
   - Lag feature creation

## Feature Engineering Pipelines

### Feature Types and Engineering Approaches

1. **Numerical Features**
   - Scaling and normalization
   - Binning
   - Polynomial features
   - Mathematical transformations

2. **Categorical Features**
   - One-hot encoding
   - Target encoding
   - Feature hashing
   - Embedding representations

3. **Text Features**
   - Bag of words
   - TF-IDF
   - Word embeddings
   - Contextual embeddings

4. **Temporal Features**
   - Time-based aggregations
   - Lagged variables
   - Seasonal components
   - Change rates

### Feature Store Architecture

Key components of a feature store:

1. **Feature Registry**
   - Catalog of available features
   - Metadata and documentation
   - Version tracking

2. **Offline Store**
   - Batch feature computation
   - Historical feature values
   - Training dataset creation

3. **Online Store**
   - Low-latency feature serving
   - Real-time feature computation
   - Prediction-time access

4. **Feature Serving API**
   - Consistent interface for training/inference
   - Point-in-time feature retrieval
   - Feature vector assembly

### Implementation Example (using Feast Feature Store)
```python
# Define feature view
from feast import Entity, FeatureView, Field, ValueType
from feast.data_source import FileSource
from datetime import timedelta

# Define an entity for users
user = Entity(name="user_id", value_type=ValueType.INT64)

# Define a data source for user features
user_data_source = FileSource(
    path="s3://bucket/user_features.parquet",
    event_timestamp_column="event_timestamp",
)

# Define a feature view
user_features_view = FeatureView(
    name="user_features",
    entities=[user],
    ttl=timedelta(days=30),
    schema=[
        Field(name="user_id", dtype=ValueType.INT64),
        Field(name="age", dtype=ValueType.INT64),
        Field(name="total_orders", dtype=ValueType.INT64),
        Field(name="average_order_value", dtype=ValueType.FLOAT),
    ],
    source=user_data_source,
)

# Retrieve features for training
from feast import FeatureStore
store = FeatureStore("feature_repo/")

# Get historical features for training
training_df = store.get_historical_features(
    entity_df=entity_df,
    features=[
        "user_features:age",
        "user_features:total_orders", 
        "user_features:average_order_value"
    ],
).to_df()

# Later, for online prediction
online_features = store.get_online_features(
    features=[
        "user_features:age",
        "user_features:total_orders",
        "user_features:average_order_value"
    ],
    entity_rows=[{"user_id": 1001}]
).to_dict()
```

## Data Validation and Quality

### Data Quality Dimensions

1. **Completeness**: Are all required values present?
2. **Accuracy**: Are values correct?
3. **Consistency**: Are related values compatible?
4. **Timeliness**: Is data up-to-date?
5. **Uniqueness**: Are duplicates eliminated?
6. **Validity**: Do values conform to format/range rules?

### Data Validation Framework

Implementation example using Great Expectations:
```python
import great_expectations as ge

# Load your data
df = ge.read_csv("your_data.csv")

# Create expectations
df.expect_column_values_to_not_be_null("important_field")
df.expect_column_values_to_be_between("age", min_value=0, max_value=120)
df.expect_column_values_to_match_regex("email", r'^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]+$')

# Validate and get results
results = df.validate()

# Take action based on validation results
if not results["success"]:
    # Log failures, send alerts, or fail the pipeline
    for result in results["results"]:
        if not result["success"]:
            print(f"Validation failed: {result['expectation_config']}")
```

### Data Monitoring in Pipelines

1. **Schema Drift Detection**
   - Track changes in data structure
   - Validate field types and ranges
   - Alert on unexpected changes

2. **Distribution Monitoring**
   - Compare feature distributions over time
   - Detect concept drift
   - Population Stability Index (PSI)

3. **Data Pipeline Metrics**
   - Processing volume
   - Error rates
   - Processing latency
   - Resource utilization

## Scalable Processing Frameworks

### Batch Processing

#### Apache Spark

Example PySpark data preprocessing:
```python
from pyspark.sql import SparkSession
from pyspark.ml.feature import VectorAssembler, StandardScaler
from pyspark.ml.pipeline import Pipeline
from pyspark.sql.functions import col

# Initialize Spark session
spark = SparkSession.builder.appName("ML Pipeline").getOrCreate()

# Load data
df = spark.read.parquet("s3://bucket/data.parquet")

# Data preprocessing
# Handle missing values
df = df.na.fill(0, ["numeric_col1", "numeric_col2"]) \
       .na.fill("unknown", ["categorical_col"])

# Feature engineering
from pyspark.ml.feature import StringIndexer, OneHotEncoder

indexer = StringIndexer(inputCol="categorical_col", outputCol="cat_index")
encoder = OneHotEncoder(inputCol="cat_index", outputCol="cat_encoded")
assembler = VectorAssembler(
    inputCols=["numeric_col1", "numeric_col2", "cat_encoded"], 
    outputCol="features"
)
scaler = StandardScaler(inputCol="features", outputCol="scaled_features")

# Create and run pipeline
pipeline = Pipeline(stages=[indexer, encoder, assembler, scaler])
model = pipeline.fit(df)
processed_df = model.transform(df)

# Save processed data and pipeline
processed_df.write.parquet("s3://bucket/processed_data.parquet")
model.save("s3://bucket/preprocessing_pipeline")
```

#### Apache Airflow

Example DAG for ML pipeline orchestration:
```python
from airflow import DAG
from airflow.operators.python_operator import PythonOperator
from airflow.providers.apache.spark.operators.spark_submit import SparkSubmitOperator
from datetime import datetime, timedelta

default_args = {
    'owner': 'data_science_team',
    'depends_on_past': False,
    'start_date': datetime(2023, 1, 1),
    'email_on_failure': True,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

dag = DAG(
    'ml_training_pipeline',
    default_args=default_args,
    description='End-to-end ML pipeline',
    schedule_interval='@daily',
    catchup=False
)

# Data ingestion
ingest_data = PythonOperator(
    task_id='ingest_data',
    python_callable=ingest_from_source,
    dag=dag,
)

# Data preprocessing with Spark
preprocess_data = SparkSubmitOperator(
    task_id='preprocess_data',
    application='dags/scripts/preprocess.py',
    conn_id='spark_default',
    dag=dag,
)

# Feature engineering
engineer_features = SparkSubmitOperator(
    task_id='engineer_features',
    application='dags/scripts/feature_engineering.py',
    conn_id='spark_default',
    dag=dag,
)

# Model training
train_model = PythonOperator(
    task_id='train_model',
    python_callable=train_ml_model,
    dag=dag,
)

# Model evaluation
evaluate_model = PythonOperator(
    task_id='evaluate_model',
    python_callable=evaluate_ml_model,
    dag=dag,
)

# Set dependencies
ingest_data >> preprocess_data >> engineer_features >> train_model >> evaluate_model
```

### Stream Processing

#### Apache Kafka + Kafka Streams

Example of real-time feature processing:
```java
// Java code for Kafka Streams processing
import org.apache.kafka.streams.StreamsBuilder;
import org.apache.kafka.streams.kstream.KStream;

StreamsBuilder builder = new StreamsBuilder();

// Read from input topic
KStream<String, UserEvent> userEvents = builder.stream("user-events-topic");

// Real-time feature engineering
KStream<String, UserFeatures> userFeatures = userEvents
    .mapValues(event -> {
        // Transform raw event into features
        return UserFeatures.builder()
            .userId(event.getUserId())
            .sessionLength(event.getSessionLength())
            .clickCount(event.getClickCount())
            .lastPageVisited(event.getCurrentPage())
            .deviceType(event.getDeviceType())
            // Derived features
            .clickRate(event.getClickCount() / (double) event.getSessionLength())
            .isActive(event.getLastActionTime() > System.currentTimeMillis() - 300000)
            .build();
    });

// Write to feature topic for consumption by prediction service
userFeatures.to("user-features-topic");
```

#### Apache Flink

Example of windowed feature computation:
```java
// Java code for Flink windowed aggregation
import org.apache.flink.streaming.api.datastream.DataStream;
import org.apache.flink.streaming.api.windowing.time.Time;

// Input stream of user events
DataStream<UserEvent> events = ...

// Compute features over 10-minute windows
DataStream<UserFeatures> userFeatures = events
    .keyBy(event -> event.getUserId())
    .timeWindow(Time.minutes(10))
    .aggregate(new FeatureAggregator());

// Custom aggregator to compute features
public class FeatureAggregator implements AggregateFunction<UserEvent, FeatureAccumulator, UserFeatures> {
    @Override
    public FeatureAccumulator createAccumulator() {
        return new FeatureAccumulator();
    }
    
    @Override
    public FeatureAccumulator add(UserEvent event, FeatureAccumulator acc) {
        acc.totalClicks += event.getClickCount();
        acc.totalPages += event.getPageCount();
        acc.sessionCount += 1;
        // Update other metrics...
        return acc;
    }
    
    @Override
    public UserFeatures getResult(FeatureAccumulator acc) {
        return UserFeatures.builder()
            .userId(acc.userId)
            .clicksPerSession(acc.totalClicks / (double) acc.sessionCount)
            .pagesPerSession(acc.totalPages / (double) acc.sessionCount)
            .sessionFrequency(acc.sessionCount)
            .build();
    }
    
    @Override
    public FeatureAccumulator merge(FeatureAccumulator acc1, FeatureAccumulator acc2) {
        // Merge accumulators
        FeatureAccumulator merged = new FeatureAccumulator();
        merged.totalClicks = acc1.totalClicks + acc2.totalClicks;
        merged.totalPages = acc1.totalPages + acc2.totalPages;
        merged.sessionCount = acc1.sessionCount + acc2.sessionCount;
        return merged;
    }
}
```

## MLOps Integration

### Versioning Strategies

1. **Data Versioning**
   - Version raw datasets
   - Track schema changes
   - Technologies: DVC, Pachyderm, Delta Lake

2. **Pipeline Versioning**
   - Version transformation code
   - Track dependencies
   - Infrastructure as Code

3. **Feature Versioning**
   - Track feature definitions
   - Version transformation logic
   - Feature lineage

### CI/CD for Data Pipelines

1. **Testing**
   - Unit tests for transformation functions
   - Integration tests for pipeline components
   - Data quality validation

2. **Continuous Integration**
   - Automated testing on code changes
   - Data pipeline validation
   - Pipeline metrics comparison

3. **Continuous Deployment**
   - Automated deployment to staging/production
   - Canary deployments
   - Rollback mechanisms

### Pipeline Monitoring

1. **Technical Monitoring**
   - Pipeline run status
   - Resource utilization
   - Error rates and failures

2. **Data Monitoring**
   - Volume and throughput
   - Data quality metrics
   - Schema conformance

3. **Feature Monitoring**
   - Feature distributions
   - Feature correlation stability
   - Feature importance drift

## Pipeline Design Patterns

### Patterns for Scalable Pipelines

1. **Data Lake Architecture**
   - Raw data storage
   - Schema-on-read
   - Multiple processing paths

2. **Medallion Architecture**
   - Bronze (raw data)
   - Silver (cleansed data)
   - Gold (business-level aggregates)

3. **Feature Backfilling**
   - Historical feature computation
   - Point-in-time correctness
   - Parallel processing

### Error Handling Patterns

1. **Dead Letter Queues**
   - Capture failed records
   - Independent processing
   - Error analysis and recovery

2. **Circuit Breakers**
   - Prevent cascade failures
   - Automatic service protection
   - Controlled degradation

3. **Retry with Backoff**
   - Automatic retry for transient failures
   - Exponential backoff
   - Maximum retry limits

### Production-Ready Patterns

1. **Idempotent Processing**
   - Safe to repeat operations
   - Deduplication mechanisms
   - Consistent results

2. **Parameter Injection**
   - Externalized configuration
   - Environment-specific settings
   - Dynamic adjustments

3. **Observability**
   - Detailed logging
   - Distributed tracing
   - Metrics and dashboards

By implementing these patterns and best practices, you can build scalable, maintainable, and reliable data pipelines that serve as the foundation for your machine learning systems.
EOF

# 5. Create community files
echo "👥 Creating community files..."

cat > CONTRIBUTING.md << 'EOF'
# Contributing to AI/ML Datasets Hub

Thank you for your interest in contributing to the AI/ML Datasets Hub! This document outlines the process for contributing to this repository and helps ensure a smooth collaboration experience.

## How to Contribute

### Adding New Datasets

1. **Identify a valuable dataset** - Look for high-quality, well-documented datasets that would be valuable for AI/ML practitioners.

2. **Check if it already exists** - Browse the repository to ensure the dataset isn't already included.

3. **Add the dataset** - Add the dataset to the appropriate category markdown file in the `datasets` directory.

4. **Follow the format** - Use the established table format:
```
   | Dataset | Size/Scope | Task Type | URL | Description |
```

5. **Be descriptive** - Include relevant details about the dataset, its use cases, and any special considerations.

6. **Submit a pull request** - Create a pull request with your additions for review.

### Creating Examples and Guides

1. **Choose a relevant topic** - Select a topic that demonstrates dataset usage or data pipeline techniques.

2. **Create content** - Create notebooks or guides in the appropriate directory.

3. **Make it practical** - Include code samples, visualizations, and explanations.

4. **Follow the structure** - Use the established format for guides and notebooks.

5. **Submit a pull request** - Create a pull request with your content for review.

## Content Guidelines

### Quality Standards

- **Accuracy** - Ensure all information is accurate and up-to-date
- **Completeness** - Provide comprehensive information about datasets
- **Citations** - Include proper citations and attributions
- **Clarity** - Write in clear, concise language

### Code Standards

- Include comments to explain complex operations
- Follow PEP 8 style guide for Python code
- Ensure code examples are complete and runnable
- Include requirements or dependencies

## Pull Request Process

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/dataset-addition`)
3. Commit your changes (`git commit -m 'Add new NLP datasets'`)
4. Push to the branch (`git push origin feature/dataset-addition`)
5. Open a Pull Request

## Code of Conduct

### Our Pledge

We pledge to make participation in our project a harassment-free experience for everyone, regardless of age, body size, disability, ethnicity, gender identity and expression, level of experience, nationality, personal appearance, race, religion, or sexual identity and orientation.

### Our Standards

Examples of behavior that contributes to creating a positive environment include:

- Using welcoming and inclusive language
- Being respectful of differing viewpoints and experiences
- Gracefully accepting constructive criticism
- Focusing on what is best for the community
- Showing empathy towards other community members

### Our Responsibilities

Project maintainers are responsible for clarifying the standards of acceptable behavior and are expected to take appropriate and fair corrective action in response to any instances of unacceptable behavior.

## Questions?

If you have any questions about contributing, please open an issue or contact the repository maintainers.

Thank you for contributing to the AI/ML Datasets Hub!
EOF

# 6. Update the main README to link to the new content
echo "📝 Updating main README..."

cat > README.md << 'EOF'
# DataFlux: AI/ML Dataset Nexus

A comprehensive collection of high-quality datasets specifically curated for artificial intelligence and machine learning workflows.

## 🔍 Overview

This repository provides a structured catalog of public datasets ideal for:
- Training and fine-tuning machine learning models
- Building data pipelines and ETL processes
- Benchmarking algorithm performance
- Practicing data cleaning and preprocessing techniques
- Supporting research in various AI domains

## 📊 Dataset Categories

Browse our dataset collections by type:

- [Computer Vision Datasets](datasets/vision/README.md) - Image datasets for object detection, classification, and more
- [Natural Language Processing Datasets](datasets/nlp/README.md) - Text datasets for NLP tasks
- [Tabular Datasets](datasets/tabular/README.md) - Structured data for regression and classification
- [Time Series Datasets](datasets/time-series/README.md) - Sequential data for forecasting and analysis
- [Graph Datasets](datasets/graph/README.md) - Network and relationship data
- [Audio Datasets](datasets/audio/README.md) - Speech and sound processing collections
- [Multimodal Datasets](datasets/multimodal/README.md) - Combined data types for advanced applications

## 🛠️ Data Pipeline Resources

### Data Processing Guides

- [Data Cleaning Best Practices](guides/preprocessing/data_cleaning_best_practices.md) - Essential techniques for preparing ML-ready data
- [Model Evaluation Metrics](guides/evaluation/model_evaluation_metrics.md) - Comprehensive guide to measuring model performance
- [ML Data Pipeline Architecture](guides/pipelines/ml_data_pipeline_architecture.md) - Building scalable data pipelines for ML

### Example Notebooks

- [Tabular Data Exploration](notebooks/tabular_data_exploration.md) - Walkthrough of exploring and preprocessing tabular data
- [NLP Text Preprocessing](notebooks/nlp_text_preprocessing.md) - Techniques for preparing text data for ML models

## 📚 General Dataset Resources

For a complete list of dataset sources, see our [original dataset catalog](datasets.md).

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details on how to add datasets or examples.

## 📄 License

This catalog is available under the MIT License. Individual datasets may have their own licenses.
EOF

# 7. Stage, commit, and push changes
echo "🔄 Committing and pushing changes..."

# Stage all files
git add -A

# Commit changes
git commit -m "Enhance repository with expanded dataset categories, examples, and guides"

# Push to GitHub
git push origin main

echo "✅ Repository enhancement complete!"
echo "📚 Added specialized dataset categories for different ML domains"
echo "📓 Created example notebooks for data exploration and processing"
echo "📝 Added comprehensive guides on data pipelines and evaluation"
echo "🌐 Updated repository structure and documentation"
echo ""
echo "🔗 View your enhanced repository at: https://github.com/mikesdatawork/ai-ml-datasets-hub"