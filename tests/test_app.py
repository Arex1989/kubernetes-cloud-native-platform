import sys
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "app"))

from app import app


class PlatformAPITests(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()

    def test_index(self):
        response = self.client.get("/")
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertEqual(data["status"], "running")
        self.assertIn("application", data)
        self.assertIn("version", data)
        self.assertIn("environment", data)
        self.assertIn("hostname", data)

    def test_health(self):
        response = self.client.get("/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.get_json()["status"], "healthy")

    def test_ready(self):
        response = self.client.get("/ready")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.get_json()["status"], "ready")

    def test_version(self):
        response = self.client.get("/version")
        self.assertEqual(response.status_code, 200)
        data = response.get_json()
        self.assertIn("application", data)
        self.assertIn("version", data)

    def test_metrics(self):
        response = self.client.get("/metrics")
        self.assertEqual(response.status_code, 200)
        self.assertIn(b"platform_api_requests_total", response.data)
        self.assertIn("text/plain", response.content_type)


if __name__ == "__main__":
    unittest.main()
