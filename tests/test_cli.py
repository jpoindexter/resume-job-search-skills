import io
import unittest
from contextlib import redirect_stdout

from resume_skills.cli import main, route_task


class RouteTests(unittest.TestCase):
    def test_tailoring_includes_evidence_guard(self):
        names = [route["name"] for route in route_task("Tailor my resume to this job description")]
        self.assertIn("resume-tailoring", names)
        self.assertIn("resume-evidence-ledger", names)

    def test_limit_cannot_remove_evidence_guard(self):
        names = [route["name"] for route in route_task("Tailor my resume", limit=1)]
        self.assertEqual(names, ["resume-tailoring", "resume-evidence-ledger"])

    def test_default_route_keeps_primary_plus_three_companions_cap(self):
        routes = route_task(
            "Tailor my resume to a job description, write impact bullets, and verify the PDF"
        )
        self.assertLessEqual(len(routes), 4)
        self.assertIn("resume-evidence-ledger", [route["name"] for route in routes])

    def test_ats_routes_to_readability(self):
        names = [route["name"] for route in route_task("Check ATS parsing and knockout questions")]
        self.assertIn("resume-ats-readability", names)

    def test_prompt_is_copyable(self):
        output = io.StringIO()
        with redirect_stdout(output):
            status = main(["prompt", "verify", "my", "resume", "PDF"])
        self.assertEqual(status, 0)
        self.assertIn("Use $resume", output.getvalue())
        self.assertIn("$resume-document-qa", output.getvalue())

    def test_short_framework_keyword_does_not_match_inside_word(self):
        names = [route["name"] for route in route_task("Explain a career gap")]
        self.assertIn("resume-risk-framing", names)
        self.assertNotIn("resume-interview-narratives", names)


if __name__ == "__main__":
    unittest.main()
