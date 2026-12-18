#!/usr/bin/env python3
"""Firma un firmware.bin y genera el paquete .lbfw para la actualización por BLE (F-DEV-04).

Uso: fw_sign.py firmware.bin 1.0.1 [-o salida.lbfw] [-k ~/.logbox/fw_signing_key.pem]

La clave privada ECDSA P-256 vive fuera del repositorio (LOGBOX_FW_SIGNING_KEY en .env.example).
Formato: "LBFW" · u32 LE longitud de cabecera · JSON {version, size, sha256, signature} · imagen.
"""
import argparse
import base64
import hashlib
import json
import os
import struct
import subprocess
import sys
from pathlib import Path


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("image", type=Path)
    ap.add_argument("version")
    ap.add_argument("-o", "--out", type=Path)
    ap.add_argument("-k", "--key", default=os.environ.get("LOGBOX_FW_SIGNING_KEY", "~/.logbox/fw_signing_key.pem"))
    a = ap.parse_args()
    key = Path(a.key).expanduser()
    if not key.exists():
        print(f"no existe la clave {key}", file=sys.stderr)
        return 1
    image = a.image.read_bytes()
    sig = subprocess.run(
        ["openssl", "dgst", "-sha256", "-sign", str(key)], input=image, capture_output=True, check=True
    ).stdout
    header = json.dumps(
        {
            "version": a.version,
            "size": len(image),
            "sha256": hashlib.sha256(image).hexdigest(),
            "signature": base64.b64encode(sig).decode(),
        },
        separators=(",", ":"),
    ).encode()
    out = a.out or a.image.with_name(f"logbox-{a.version}.lbfw")
    out.write_bytes(b"LBFW" + struct.pack("<I", len(header)) + header + image)
    print(f"{out} ({len(image)} bytes, firma {len(sig)} bytes)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
