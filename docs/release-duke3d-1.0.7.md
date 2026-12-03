# Duke3D 1.0.7 for Analogue Pocket

2026-12-02. Pocket only; the MiSTer package stays at 1.0.4.

## Changes

- New os25 core (openfpgaOS 9413095). The CPU goes first at the SDRAM while
  the GPU's command queue is short, but never twice in a row while something
  else waits. In a simulated os25 system running Doom II with the released
  Doom 1.2.3 executable, demo1 takes 2.7% and demo3 4.1% fewer cycles per
  frame, with identical pictures. It was not measured in Duke3D.
- The core also has the changes first shipped with Doom 1.2.3: a faster CPU
  front end and a faster GPU memory path. In simulation the CPU test
  programs take 5.9% fewer cycles.

The executable and `os.bin` are unchanged from 1.0.6.

## Verification

This core, kernel and executable were played together on a Pocket. Frame
rate was not measured and no long-session soak was made. If this version is
less stable than 1.0.6 on your Pocket, reinstall 1.0.6 and report it.

## Install

Extract the ZIP at the SD-card root and merge its folders. Put `duke3d.grp`
in `Assets/duke3d/common/`. Install the whole ZIP: `duke3d.elf`,
`os25.rbf_r` and `os.bin` belong together.

The bundled os25 core is configured at 100 MHz and does not close main-clock
setup timing: seed 15 (best of seeds 13-40) has setup slack -0.381 ns and
worst hold +0.024 ns. This remains an overclocked build.

## Executable and runtime identity

| Artifact | SHA-256 |
| --- | --- |
| duke3d.elf | `43ea77c391fd79758dbe5c6aec3f4c2ffe56c79169c06adee6cd66356a2a4a23` |
| os25.rbf_r | `0c08952d49284f0a123c13223f50372ff7f8f5b627110724ca6c3c79d7a420ae` |
| os.bin | `103c8c0ac122c8b9a21b1c4f6da3075ed3ec0f1fb20ee30948e0bce65a5d8b57` |
