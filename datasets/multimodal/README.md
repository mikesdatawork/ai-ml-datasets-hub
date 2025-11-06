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
