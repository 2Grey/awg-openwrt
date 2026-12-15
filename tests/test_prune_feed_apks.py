import hashlib
import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path


SCRIPT = Path(__file__).resolve().parents[1] / ".github/scripts/prune-feed-apks.py"


class PruneFeedTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.site = Path(tmp.name)
        self.feed = self.site / "25.12.6/mediatek/filogic"
        self.feed.mkdir(parents=True)
        packages = {
            "amneziawg-tools": "3.1-r1",
            "kmod-amneziawg": "6.12.112.3.1-r2",
            "luci-proto-amneziawg": "3.1.1-r2",
            "luci-i18n-amneziawg-ru": "0",
        }
        for name, version in packages.items():
            (self.feed / f"{name}-{version}.apk").write_text(name)
        (self.feed / "feed.json").write_text('{"feed":"awg","format":"apk"}')
        (self.feed / "index.json").write_text(json.dumps({"packages": packages}))
        (self.feed / "packages.adb").write_bytes(b"index")
        self.active = set(self.feed.iterdir())
        (self.feed / "sha256sums.txt").write_text("".join(
            f"{hashlib.sha256(p.read_bytes()).hexdigest()}  {p.name}\n" for p in self.active
        ))
        self.old = self.feed / "kmod-amneziawg-6.12.112.3.1-r1.apk"
        self.old.write_bytes(b"old")

    def prune(self):
        return subprocess.check_output([sys.executable, SCRIPT, self.site], text=True)

    def test_only_old_awg_apks_are_removed(self):
        legacy = self.feed / "amneziawg-tools_v25.12.6_arch_mediatek_filogic.apk"
        legacy.write_bytes(b"legacy")
        keep = [self.feed / "other-1.apk", self.site / "24.10.0/x86/64/tool.ipk",
                self.site / "keys/awg-openwrt-feed.pem"]
        for path in keep:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(b"keep")
        before = {p: p.read_bytes() for p in self.site.rglob("*") if p.is_file()}
        del before[self.old], before[legacy]
        self.assertIn("Removed 2 ", self.prune())
        self.assertIn("Removed 0 ", self.prune())
        self.assertEqual(before, {p: p.read_bytes() for p in self.site.rglob("*") if p.is_file()})

    def test_incomplete_or_corrupt_feed_is_preserved(self):
        for path in self.active | {self.feed / "sha256sums.txt"}:
            with self.subTest(path=path.name):
                original = path.read_bytes()
                path.write_bytes(b"corrupt")
                self.prune()
                self.assertTrue(self.old.exists())
                path.unlink()
                self.prune()
                self.assertTrue(self.old.exists())
                path.write_bytes(original)


if __name__ == "__main__":
    unittest.main()
