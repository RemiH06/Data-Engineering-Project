from fastapi import FastAPI, HTTPException

app = FastAPI(title="First REST API Demo")

# fake database
USER = {
    1 = {"name": "Alice", "Role": "Student"},
    2 = {"name": "Bob", "Role": "Teacher"}
}

@app.get("/")
def read_root():
    return {"message": "Hello, World! This is Remi"} 

@app.get("/users/id")
def get_user(user_id):
    if user_id not in USER:
        raise HTTPException(status_code=404, detail="User not found")
    
    return {"user": user_id, "data": USER[user_id]} 

