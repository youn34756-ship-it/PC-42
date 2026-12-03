"""Assemble our proofs with the registered definitions from the user's task package."""
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MODULES = ("SlitChart", "FlatFamily", "Parameter", "Rigidity", "DomainEquivalence",
           "Markers", "Classification", "NullRotation", "Vacuum")


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("challenge", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    original = args.challenge.read_text(encoding="utf-8")
    prefix, marker, _ = original.partition("theorem asymptoticallyFlat_is_rich :")
    if not marker or "def asymptoticallyFlatVacuum " not in prefix:
        raise ValueError("Expected the official PC-42 V1 Challenge.lean")
    chunks = [prefix + "end PC000042\nend\n"]
    for module in MODULES:
        lines = (ROOT / (module + ".lean")).read_text(encoding="utf-8").splitlines()
        body = "\n".join(line for line in lines if not line.startswith(("import ", "#print axioms ")))
        chunks.append(body + "\nend\n")
    chunks.append("theorem PC000042.asymptoticallyFlat_is_rich :\n"
                  "    PC000042.Rich PC000042.asymptoticallyFlat := Slit.general_rich\n")
    chunks.append("theorem PC000042.asymptoticallyFlatVacuum_is_rich :\n"
                  "    PC000042.Rich PC000042.asymptoticallyFlatVacuum := Slit.Vacuum.vacuum_rich\n")
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_bytes("\n".join(chunks).encode("utf-8"))


if __name__ == "__main__":
    main()
