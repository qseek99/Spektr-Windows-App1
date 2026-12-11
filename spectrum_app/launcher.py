"""Desktop launcher for Spektr (Windows)."""
import os, sys, time, threading, webbrowser, shutil
from pathlib import Path

if getattr(sys, "frozen", False):
    app_dir = Path(sys.executable).resolve().parent
    resource_dir = Path(getattr(sys, "_MEIPASS", app_dir))
    os.chdir(app_dir)
    for name in ("web", "ref"):
        src, dst = resource_dir / name, app_dir / name
        if src.exists() and not dst.exists():
            shutil.copytree(src, dst)
    for name in ("config.json", "program.json", "labels.json", "templates.npz"):
        src, dst = resource_dir / name, app_dir / name
        if src.exists() and not dst.exists():
            shutil.copy2(src, dst)
else:
    app_dir = Path(__file__).resolve().parent
    os.chdir(app_dir)

import uvicorn
import main  # static import: ensure PyInstaller bundles the FastAPI application

def open_browser():
    time.sleep(2)
    webbrowser.open("http://127.0.0.1:8000")

threading.Thread(target=open_browser, daemon=True).start()
uvicorn.run(main.app, host="127.0.0.1", port=8000, log_level="warning", access_log=False)
