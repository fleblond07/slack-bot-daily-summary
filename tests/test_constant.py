import importlib
import os
from unittest import mock

import src.constant


def test_databases_live_in_data_dir():
    with mock.patch.dict(os.environ, {"DATA_DIR": "/data"}):
        constant = importlib.reload(src.constant)
        assert constant.DB_NAME == "/data/books.db"
        assert constant.JOBS_DB_NAME == "/data/jobs.db"
    constant = importlib.reload(src.constant)
    assert constant.DB_NAME == os.path.join(".", "books.db")
