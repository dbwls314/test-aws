import fastapi
from fastapi import FastAPI
import uvicorn

app = FastAPI()

@app.get("/")
def get_test():
	return {"message": "test success"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=8000)