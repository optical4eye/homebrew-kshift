import hashlib
import json
from pathlib import Path
import re
from urllib.request import urlopen


REPOSITORY = "optical4eye/kshift"
FORMULA = Path(__file__).resolve().parents[1] / "Formula/kshift.rb"
VERSION = r"[0-9]+\.[0-9]+\.[0-9]+"
ARCHITECTURES = ("aarch64", "x86_64")


def asset_name(tag, architecture):
    return f"kshift-{tag}-macos-{architecture}.tar.gz"


def asset_url(tag, filename):
    return f"https://github.com/{REPOSITORY}/releases/download/{tag}/{filename}"


def download(url):
    with urlopen(url, timeout=60) as response:
        return response.read()


def main():
    release = json.loads(download(f"https://api.github.com/repos/{REPOSITORY}/releases/latest"))
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(f"v{VERSION}", tag):
        print(f"Skipping non-stable release {tag}.")
        return

    formula = FORMULA.read_text()
    versions = re.findall(rf'^  version "({VERSION})"$', formula, re.MULTILINE)
    if len(versions) != 1:
        raise SystemExit("Expected one stable version in Formula/kshift.rb.")

    current = versions[0]
    version = tag[1:]
    if tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
        print(f"Formula is current at {current}.")
        return

    archives = [asset_name(tag, architecture) for architecture in ARCHITECTURES]
    required = [*archives, "SHA256SUMS"]
    available = {asset["name"] for asset in release["assets"]}
    missing = set(required) - available
    if missing:
        print(f"Waiting for {tag} assets: {', '.join(sorted(missing))}.")
        return

    checksums = download(asset_url(tag, "SHA256SUMS")).decode("utf-8")
    for architecture, filename in zip(ARCHITECTURES, archives, strict=True):
        entries = re.findall(rf"^([0-9a-f]{{64}}) [ *]{re.escape(filename)}$", checksums, re.MULTILINE)
        new_url = asset_url(tag, filename)
        digest = hashlib.sha256(download(new_url)).hexdigest()
        if entries != [digest]:
            raise SystemExit(f"Checksum verification failed for {filename}.")

        old_tag = f"v{current}"
        old_url = asset_url(old_tag, asset_name(old_tag, architecture))
        pattern = rf'^    url "{re.escape(old_url)}"\n    sha256 "[0-9a-f]{{64}}"$'
        replacement = f'    url "{new_url}"\n    sha256 "{digest}"'
        formula, count = re.subn(pattern, replacement, formula, flags=re.MULTILINE)
        if count != 1:
            raise SystemExit(f"Expected one URL and checksum for {architecture} in the formula.")

    FORMULA.write_text(formula.replace(f'  version "{current}"', f'  version "{version}"', 1))
    print(f"Updated formula to {version}.")


if __name__ == "__main__":
    main()
