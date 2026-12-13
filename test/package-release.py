"""Assemble release assets from tracked sources and explicit build outputs."""

import argparse
from pathlib import Path
import re
import shutil
import subprocess
from zipfile import ZIP_DEFLATED, ZipFile


SHARED_FONTS = (
    "SimSun.ttc", "SimHei.ttf", "times.ttf", "timesbd.ttf", "timesbi.ttf", "timesi.ttf",
)
UNDERGRADUATE_ONLY = ("SimSunB.ttf",)


def archive(path, files):
    with ZipFile(path, "w", compression=ZIP_DEFLATED) as bundle:
        for name, source in sorted(files.items()):
            bundle.write(source, name)


def package(version):
    if not re.fullmatch(r"dev-build|v[0-9][A-Za-z0-9.+_-]*", version):
        raise ValueError(f"Invalid release version: {version}")

    # Read working-tree contents so dev builds include the normalized commit ID.
    tracked = subprocess.check_output(["git", "ls-files", "-z"]).decode().split("\0")
    graduate = {}
    undergraduate = {}
    for name in tracked:
        if name.startswith("undergraduate/"):
            undergraduate[name.removeprefix("undergraduate/")] = Path(name)
        elif name.startswith("fonts/") and Path(name).name in UNDERGRADUATE_ONLY:
            continue
        elif name and not name.startswith((".git", ".editorconfig", "node_modules/")):
            graduate[name] = Path(name)

    graduate_class = Path("sustechthesis.cls")
    undergraduate_class = Path("undergraduate/sustechthesis-undergraduate.cls")
    manual = Path("sustechthesis.pdf")
    assets = [graduate_class, undergraduate_class, manual]
    for file in (graduate_class, manual, Path("dtx-style.sty")):
        graduate[file.name] = file
    undergraduate[undergraduate_class.name] = undergraduate_class

    examples = ["cn", "en", "biber"]
    for report in ("progress", "proposal", "practice"):
        examples.extend(f"report-{report}-{lang}" for lang in ("cn", "en"))
    for example in examples:
        pdf = Path(f"public-test/sustechthesis-example-{example}.pdf")
        graduate[pdf.as_posix()] = pdf
        assets.append(pdf)
    for lang in ("cn", "en"):
        pdf = Path(f"public-test/sustechthesis-undergraduate-{lang}.pdf")
        undergraduate[pdf.name] = pdf
        assets.append(pdf)

    for file in assets:
        if file.suffix == ".pdf":
            with file.open("rb") as stream:
                if stream.read(5) != b"%PDF-":
                    raise ValueError(f"Invalid preview: {file}")

    output = Path("dist") / version
    output.mkdir(parents=True, exist_ok=True)
    combined = graduate.copy()
    combined.update({f"undergraduate/{k}": v for k, v in undergraduate.items()})
    # The combined tree resolves ../fonts from undergraduate/. Only the
    # standalone undergraduate archive needs its own copy of the shared fonts.
    fonts = {
        f"fonts/{name}": Path("fonts") / name
        for name in (*SHARED_FONTS, *UNDERGRADUATE_ONLY)
    }
    combined.update(fonts)
    undergraduate.update(fonts)
    for kind, files in (("undergraduate", undergraduate), ("graduate", graduate),
                        ("all", combined)):
        archive(output / f"sustech-thesis-{kind}-{version}.zip", files)
    for file in assets:
        shutil.copyfile(file, output / file.name)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("version", nargs="?", default="dev-build")
    package(parser.parse_args().version)
