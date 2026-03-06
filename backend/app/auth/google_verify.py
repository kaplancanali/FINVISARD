"""Verify Google ID token and return email/name."""
import requests

TOKENINFO_URL = "https://oauth2.googleapis.com/tokeninfo?id_token={token}"


def verify_google_token(id_token: str) -> dict | None:
    """Return payload with email, name if valid; else None."""
    try:
        r = requests.get(TOKENINFO_URL.format(token=id_token), timeout=10)
        if r.status_code != 200:
            return None
        data = r.json()
        if data.get("email") and data.get("email_verified") == "true":
            return {"email": data["email"], "name": data.get("name") or data["email"]}
        return None
    except Exception:
        return None
