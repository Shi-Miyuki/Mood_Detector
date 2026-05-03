from fastapi import FastAPI
from pydantic import BaseModel
import pickle

app = FastAPI()

# ===== LOAD MODEL SEKALI SAJA =====
model = pickle.load(open("model.pkl", "rb"))
vectorizer = pickle.load(open("tfidf.pkl", "rb"))
label_encoder = pickle.load(open("label.pkl", "rb"))

# ===== REQUEST FORMAT =====
class RequestBody(BaseModel):
    text: str

# ===== ENDPOINT =====
@app.post("/predict")
def predict(data: RequestBody):
    text = data.text

    # transform text
    X = vectorizer.transform([text])

    # predict
    pred = model.predict(X)
    proba = model.predict_proba(X)

    mood = label_encoder.inverse_transform(pred)[0]
    confidence = float(proba.max())

    return {
        "mood": mood,
        "confidence": confidence
    }