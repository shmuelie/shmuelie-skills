# Changelog — qualcomm-aic

Notable changes to the **qualcomm-aic** skill. Repository-wide and marketplace
history is in the
[repository changelog](https://github.com/shmuelie/shmuelie-skills/blob/main/CHANGELOG.md).

The format is based on [Keep a Changelog](https://keepachangelog.com/).

## [Unreleased]

## 2026-12-27

### Added
- Hybrid Rust edge (`QAicApi.h` / `libQAic.so` single-process ownership + local
  IPC worker delegation), multi-slot NSP scheduling and activation DDR headroom
  / OOM recovery, non-blocking status telemetry, SDXL `_bindings_meta` timestep
  rank derivation, Whisper multi-QPC deactivation overhead & Ogg Opus
  single-request/depth-2 pipelining guidance, proxy/worker audio upload caps,
  and fail-closed `NOPASSWD` maintenance helpers on Ubuntu 22.04 (#141).

## 2026-03-22

### Added
- Initial skill: Qualcomm Cloud AI 100 NPU — SDK installation and upgrades,
  GLIBCXX RUNPATH conflict fix, ONNX to QPC compilation, SD model type detection,
  LoRA auto-activation control, job ETA, and an SD WebUI compatible API.
