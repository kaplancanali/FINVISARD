"""Password hashing."""
from passlib.context import CryptContext

ctx = CryptContext(schemes=["bcrypt"], deprecated="auto")


def hash_password(password: str) -> str:
    return ctx.hash(password)


def verify_password(plain: str, hashed: str) -> bool:
    return ctx.verify(plain, hashed)
