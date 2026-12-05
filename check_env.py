from pathlib import Path
import platform

import pandas as pd

print(f"Python version: {platform.python_version()}")
print(f"pandas version: {pd.__version__}")
print(f".env present: {(Path(__file__).resolve().parent / '.env').exists()}")