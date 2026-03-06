"""In-memory user store for auth (replace with DB later)."""
from app.auth.password import hash_password, verify_password

# email -> { "password_hash", "name" }
_users: dict[str, dict] = {}


def register_user(email: str, password: str, name: str | None = None) -> bool:
    email_lower = email.lower().strip()
    if email_lower in _users:
        return False
    _users[email_lower] = {
        "password_hash": hash_password(password),
        "name": name or email_lower,
    }
    return True


def get_user_by_email(email: str) -> dict | None:
    return _users.get(email.lower().strip())


def check_password(email: str, password: str) -> bool:
    u = get_user_by_email(email)
    if not u or "password_hash" not in u:
        return False
    return verify_password(password, u["password_hash"])


def find_or_create_google_user(email: str, name: str) -> str:
    """Return email (user id). Create user without password if new."""
    email_lower = email.lower().strip()
    if email_lower not in _users:
        _users[email_lower] = {"password_hash": None, "name": name}
    return email_lower
