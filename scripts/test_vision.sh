#!/usr/bin/env bash
# =============================================================================
# Vision smoke test — spark-sovereign
#
# Sends one image to the running Brain and prints what it says back.
#
# WHY THIS EXISTS: vision is the capability the dense-27B era was bought with,
# and it is the one thing a text benchmark cannot tell you about. On this stack
# it also has a hard external dependency the rest of the stack does not —
# the image build is CUDA 13.2, and published recipes claim image input needs
# driver R595+. Measured working on 580.196.07, so treat that as unverified.
# A too-old driver does not warn: text works perfectly and only image turns
# fail, so a healthy-looking stack can be missing half of what it was for.
#
#   bash scripts/test_vision.sh                 # generated test image
#   bash scripts/test_vision.sh photo.jpg       # your own image
# =============================================================================

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# Needed for BRAIN_API_KEY — /v1 returns 401 without it once a key is set.
source "${REPO_ROOT}/.env" 2>/dev/null || true
BRAIN_API_KEY="${BRAIN_API_KEY:-}"

get_field() {
    python3 -c "
import yaml
with open('${REPO_ROOT}/config/models.yml') as f:
    cfg = yaml.safe_load(f)
print(cfg.get('brain', {}).get('$1', '') or '')
" 2>/dev/null || echo ""
}

BRAIN_PORT="$(get_field port)"
BRAIN_NAME="$(get_field served_name)"
: "${BRAIN_PORT:=8000}"

IMAGE="${1:-}"

echo ""
echo "── Vision smoke test ───────────────────────────────────────"
echo "  model : ${BRAIN_NAME}"
echo "  image : ${IMAGE:-<generated 64x64 red square>}"
echo ""

# The request is built and sent in Python rather than curl: a data: URI is tens
# of thousands of characters and shell quoting it is a reliable way to produce
# an unreadable failure that looks like a model problem.
python3 - "${IMAGE}" "${BRAIN_PORT}" "${BRAIN_NAME}" "${BRAIN_API_KEY}" <<'PY'
import base64, json, struct, sys, urllib.error, urllib.request, zlib

image_path, port, model, api_key = sys.argv[1:5]

if image_path:
    with open(image_path, "rb") as f:
        blob = f.read()
    ext = image_path.rsplit(".", 1)[-1].lower()
    mime = "image/png" if ext == "png" else "image/jpeg"
    question = "Describe this image in one short sentence."
else:
    # A solid red square, written with stdlib only — PIL is not a dependency of
    # this repo and installing one to answer "does vision work" is backwards.
    # Asking for a colour makes the answer unambiguous: a model that is not
    # actually seeing the image cannot guess "red" reliably.
    w = h = 64
    raw = b"".join(b"\x00" + b"\xff\x00\x00" * w for _ in range(h))

    def chunk(tag, data):
        return (struct.pack(">I", len(data)) + tag + data
                + struct.pack(">I", zlib.crc32(tag + data) & 0xFFFFFFFF))

    blob = (b"\x89PNG\r\n\x1a\n"
            + chunk(b"IHDR", struct.pack(">IIBBBBB", w, h, 8, 2, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(raw))
            + chunk(b"IEND", b""))
    mime = "image/png"
    question = "What colour is this image? Answer with one word."

uri = f"data:{mime};base64," + base64.b64encode(blob).decode()

payload = {
    "model": model,
    "max_tokens": 64,
    # Pinned low: the checkpoint's generation_config may default to 1.0, and a
    # hot sample on a one-word answer turns a working test into a flaky one.
    "temperature": 0.0,
    "messages": [{
        "role": "user",
        "content": [
            {"type": "image_url", "image_url": {"url": uri}},
            {"type": "text", "text": question},
        ],
    }],
}

req = urllib.request.Request(
    f"http://localhost:{port}/v1/chat/completions",
    data=json.dumps(payload).encode(),
    headers={"Content-Type": "application/json",
             "Authorization": f"Bearer {api_key}"},
)

try:
    with urllib.request.urlopen(req, timeout=180) as r:
        body = json.load(r)
except urllib.error.HTTPError as e:
    detail = e.read().decode(errors="replace")[:600]
    print(f"  FAIL  HTTP {e.code}")
    print(f"  {detail}")
    print("")
    # 400 on a multimodal payload against a server that serves text fine is the
    # signature of a driver too old for this image's CUDA build.
    if e.code == 400:
        print("  A 400 on a server that serves text fine points at the driver.")
        print("  Check: nvidia-smi --query-gpu=driver_version --format=csv")
        print("  (580.196.07 is known-good here, despite recipes claiming R595+.)")
    sys.exit(1)
except Exception as e:
    print(f"  FAIL  {type(e).__name__}: {e}")
    sys.exit(1)

answer = body["choices"][0]["message"]["content"]
usage = body.get("usage", {})
print(f"  answer: {answer.strip()}")
print(f"  tokens: prompt={usage.get('prompt_tokens','?')} "
      f"completion={usage.get('completion_tokens','?')}")
print("")
print("  PASS — the model accepted image input and responded.")
print("  (Read the answer: a reply that ignores the image means the request")
print("   succeeded but the image was not actually seen.)")
PY
