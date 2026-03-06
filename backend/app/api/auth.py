"""Auth endpoints: register, login, google."""
from fastapi import APIRouter, HTTPException
from app.schemas.auth import RegisterRequest, LoginRequest, GoogleAuthRequest, TokenResponse
from app.auth.jwt_handler import create_access_token
from app.auth.google_verify import verify_google_token
from app.services.user_store import register_user, check_password, find_or_create_google_user

router = APIRouter(prefix="/auth", tags=["auth"])


@router.post("/register", response_model=TokenResponse)
def register(request: RegisterRequest):
    if not request.password or len(request.password) < 6:
        raise HTTPException(status_code=400, detail="Password must be at least 6 characters")
    if not register_user(request.email, request.password):
        raise HTTPException(status_code=400, detail="Email already registered")
    token = create_access_token(subject=request.email)
    return TokenResponse(access_token=token)


@router.post("/login", response_model=TokenResponse)
def login(request: LoginRequest):
    if not check_password(request.email, request.password):
        raise HTTPException(status_code=401, detail="Invalid email or password")
    token = create_access_token(subject=request.email)
    return TokenResponse(access_token=token)


@router.post("/google", response_model=TokenResponse)
def google_login(request: GoogleAuthRequest):
    payload = verify_google_token(request.id_token)
    if not payload:
        raise HTTPException(status_code=401, detail="Invalid Google token")
    email = payload["email"]
    name = payload.get("name") or email
    find_or_create_google_user(email, name)
    token = create_access_token(subject=email)
    return TokenResponse(access_token=token)
