"""JWT create and verify."""
from datetime import datetime, timedelta
from jose import JWTError, jwt
from app.config import get_settings

_settings = get_settings()


def create_access_token(subject: str) -> str:
    expire = datetime.utcnow() + timedelta(minutes=_settings.access_token_expire_minutes)
    to_encode = {"sub": subject, "exp": expire}
    return jwt.encode(to_encode, _settings.secret_key, algorithm=_settings.algorithm)


def verify_token(token: str) -> str | None:
    try:
        payload = jwt.decode(token, _settings.secret_key, algorithms=[_settings.algorithm])
        return payload.get("sub")
    except JWTError:
        return None
