#!/usr/bin/env python3
"""Exchange the mounted GitHub App key for a fresh installation token."""

import base64
import json
import subprocess
import time
import urllib.request
from pathlib import Path


def encode(value):
    return base64.urlsafe_b64encode(value).rstrip(b"=")


def request(path, jwt, method="GET"):
    req = urllib.request.Request(
        f"https://api.github.com{path}",
        data=b"{}" if method == "POST" else None,
        method=method,
        headers={
            "Authorization": f"Bearer {jwt}",
            "Accept": "application/vnd.github+json",
            "X-GitHub-Api-Version": "2022-11-28",
            "Content-Type": "application/json",
            "User-Agent": "ai-sbx",
        },
    )
    with urllib.request.urlopen(req, timeout=30) as response:
        return json.load(response)


def main():
    config = json.loads(Path("/run/secrets/gh-app.json").read_text())
    now = int(time.time())
    header = encode(json.dumps({"alg": "RS256", "typ": "JWT"}).encode())
    payload = encode(json.dumps({
        "iat": now - 60,
        "exp": now + 540,
        "iss": config["client_id"],
    }).encode())
    message = header + b"." + payload
    signature = subprocess.run(
        ["openssl", "dgst", "-sha256", "-sign", "/run/secrets/gh-app.pem"],
        input=message, capture_output=True, check=True,
    ).stdout
    jwt = (message + b"." + encode(signature)).decode()
    installation = request(f"/orgs/{config['owner']}/installation", jwt)
    token = request(f"/app/installations/{installation['id']}/access_tokens", jwt, "POST")
    print(token["token"])


if __name__ == "__main__":
    main()
