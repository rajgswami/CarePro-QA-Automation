"""
Module Name: logging_config.py
Description: This is a Python script used to handle logging throughout the project. No input is needed, and the log file name is the main script's name with "_log_" and timestamp appended.
For example: "sla_validation_log"
See and sla_validation.py for examples on how this script is used.

Author: Marianne Lee
Created: 2025-08-13
"""

import inspect
import logging
import logging.config
import os
from pathlib import Path
from datetime import datetime

def setup_logging():

    # Get caller script file path
    caller_frame = inspect.stack()[1]
    caller_file = caller_frame.filename
    caller_directory = os.path.dirname(caller_file)

    # Make log directory if it does not exist yet.
    Path(f"{caller_directory}/logs/").mkdir(parents=False, exist_ok=True)
    caller_file_name = os.path.splitext(os.path.basename(caller_file))[0]
    timestamp = datetime.now().strftime("_%Y%m%d_%H%M%S")
    log_name = f"{caller_directory}/logs/{caller_file_name}_log" + timestamp + ".log"

    print(f"Log location: {log_name}")

    logging_config = {
        "version": 1,
        "disable_existing_loggers": False,
        "formatters": {
            "standard": {
                "format": "[%(asctime)s] %(levelname)s - %(message)s"
            }
        },
        "handlers": {
            "file": {
                "level": "INFO",
                "class": "logging.FileHandler",
                "filename": log_name,
                "formatter": "standard",
            }
        },
        "root": {
            "handlers": ["file"],
            "level": "DEBUG"
        }
    }

    logging.config.dictConfig(logging_config)
   
   

