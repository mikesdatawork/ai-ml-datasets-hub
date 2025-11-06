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
