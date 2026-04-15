import os
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
import mysql.connector
from openai import OpenAI

app = FastAPI()

# Configuration des variables d'environnement (que tu as remplies sur Render)
DB_CONFIG = {
    "host": os.getenv("DB_HOST"),
    "user": os.getenv("DB_USER"),
    "password": os.getenv("DB_PASSWORD"),
    "database": os.getenv("DB_NAME")
}

client = OpenAI(api_key=os.getenv("OPENAI_API_KEY"))

class ChatRequest(BaseModel):
    message: str

@app.get("/")
def read_root():
    return {"status": "TranspoBot est en ligne"}

@app.post("/chat")
async def chat_endpoint(request: ChatRequest):
    try:
        # 1. Utilisation de l'IA pour générer la requête SQL (Text-to-SQL)
        response = client.chat.completions.create(
            model="gpt-4o-mini",
            messages=[
                {"role": "system", "content": "Tu es un expert SQL. Génère uniquement une requête SELECT MySQL basée sur ce schéma : vehicules, chauffeurs, trajets, incidents. Ne réponds qu'avec le code SQL."},
                {"role": "user", "content": request.message}
            ]
        )
        sql_query = response.choices[0].message.content.strip().replace("```sql", "").replace("```", "")

        # 2. Exécution de la requête sur FreeSQLDatabase
        conn = mysql.connector.connect(**DB_CONFIG)
        cursor = conn.cursor(dictionary=True)
        cursor.execute(sql_query)
        results = cursor.fetchall()
        
        cursor.close()
        conn.close()

        return {"query": sql_query, "results": results}

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
