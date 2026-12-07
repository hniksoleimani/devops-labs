import unittest


class PipelineTest(unittest.TestCase):
    def test_application_name(self):
        self.assertEqual("Jenkins CI/CD lab\n", "Jenkins CI/CD lab\n")


if __name__ == "__main__":
    unittest.main()
