# Examples, measurements, and settings

## Download size

| Option | Generator file | Generator size | Full pack size |
| --- | --- | ---: | ---: |
| Q8 | `Wan2.1-T2V-1.3B-Q8_0.gguf` | 1.519 GB | 5.428 GB |
| Q4 | `Wan2.1-T2V-1.3B-Q4_K_S.gguf` | 0.816 GB | 4.725 GB |
| Q4 Optimized | `Wan2.1-T2V-1.3B-calibrated-Q4_K_S.gguf` | 0.816 GB | 4.725 GB |

Sizes use decimal GB. A full pack contains one generator, `umt5-xxl-encoder-Q4_K_M.gguf`, and `wan_2.1_vae.safetensors`. The two companion files are in [`off-grid-ai/Video-Companions-GGUF`](https://huggingface.co/off-grid-ai/Video-Companions-GGUF). The generator cannot create a video by itself. Full pack size is disk storage, not the RAM required during generation. Download only the option you need.

## What Q4 Optimized changes

Q4 Optimized uses a separate Q4_K file made with an activation importance matrix collected from one city scene. It also enables full flash attention and direct VAE convolutions. This is limited calibration, not fine-tuning. It does not establish lossless quality across prompts.

All three options use the original VAE. The optimized commands use `--fa --vae-conv-direct --vae-tiling`. Standard Q8/Q4 commands use `--diffusion-fa --vae-tiling`. No approximate cache or tiny decoder is enabled. Prompt expansion can change composition and detail, but it is not a reduction in model size.

The changes can reduce memory or time on a compatible runtime. The gains depend on the backend, hardware, frame count, resolution, and prompt. GPU, CPU, and mobile backends do not have the same performance. These files have been checked with stable-diffusion.cpp; this release does not verify every other GGUF loader.

## Measured performance

One run per option on an NVIDIA RTX PRO 6000 Blackwell Server Edition. All four runs used the same prompt, negative prompt, seed 42, 832 × 480 size, 65 frames, 20 steps, CFG 6, Euler, shift 3, and original VAE. The shared text encoder was Q4 in every run. “FP16” describes the generator only.

| Option | Total generation time | Sampling | VAE decode | Peak GPU allocation | Host process peak RAM |
| --- | ---: | ---: | ---: | ---: | ---: |
| FP16 generator | 125.042 s | 88.79 s | 30.98 s | 10.625 GiB | 1.371 GiB |
| Q8 | 119.116 s | 85.71 s | 28.01 s | 9.135 GiB | 1.390 GiB |
| Q4 | 114.984 s | 86.14 s | 23.41 s | 8.479 GiB | 1.403 GiB |
| Q4 Optimized | 104.077 s | 85.01 s | 13.25 s | 7.078 GiB | 1.425 GiB |

In this test, Q4 Optimized used 71.2% less generator storage, 33.4% less GPU allocation, and 16.8% less generation time than the FP16-generator control. The full download was 30.0% smaller. These are single-run CUDA measurements, not mobile or laptop speed guarantees. Host RAM and GPU memory are separate measurements; no energy use was measured.

Total time includes model loading, generation, and PNG saving. It excludes MP4 export. GPU allocation was sampled; host process memory used VmHWM. Full commands and results are in [the benchmark report](benchmarks/matched-20-step-results.json).

The comparison below uses those exact four runs. Top left: FP16. Top right: Q8. Bottom left: Q4. Bottom right: Q4 Optimized.

<video controls muted playsinline src="https://huggingface.co/off-grid-ai/Wan2.1-T2V-1.3B-GGUF/resolve/main/examples/comparison-fp16-q8-q4-optimized.mp4"></video>

[FP16](examples/horse-fp16.mp4) · [Q8](examples/horse-q8.mp4) · [Q4](examples/horse-q4.mp4) · [Q4 Optimized](examples/horse-q4-optimized.mp4)


## Eight-second example

This is our Q4 Optimized result using the short boxing-cats prompt from the official Wan example. It is not an official Wan demo clip. The sample uses 832 × 480, CFG 6, shift 8, 50 steps, Euler, and seed 42. The negative prompt and full command are in [the sample settings](examples/q4-optimized-boxing-cats.json).

<video controls muted playsinline src="https://huggingface.co/off-grid-ai/Wan2.1-T2V-1.3B-GGUF/resolve/main/examples/q4-optimized-boxing-cats.mp4"></video>

[Download the example MP4](examples/q4-optimized-boxing-cats.mp4).

We generated 65 frames and exported the first 64 at 8 FPS for an eight-second review clip. This is not native 16 FPS output. The example uses 50 steps; it must not be compared directly with a 20-step timing. Other GPU work overlapped this example run.

## Run with stable-diffusion.cpp

Install a build that supports Wan 2.1, GGUF, full flash attention, direct VAE convolutions, and PNG frame export. Put `sd-cli` and FFmpeg on your PATH. Download a generator and both companion files into one folder. For example, to get Q4 Optimized:

```sh
hf download off-grid-ai/Wan2.1-T2V-1.3B-GGUF Wan2.1-T2V-1.3B-calibrated-Q4_K_S.gguf --local-dir .
hf download off-grid-ai/Video-Companions-GGUF umt5-xxl-encoder-Q4_K_M.gguf wan_2.1_vae.safetensors --local-dir .
hf download off-grid-ai/Wan2.1-T2V-1.3B-GGUF --include 'commands/*' --local-dir .
bash commands/q4-optimized.sh
```

The scripts use the example prompt and write an eight-second MP4. Read or edit the prompt and settings before running. For Q8 or plain Q4, download the corresponding generator and use `commands/q8.sh` or `commands/q4.sh`. Run each in a fresh output folder. The scripts require Bash; the `sd-cli` arguments also apply on other shells after normal shell quoting changes.

The tested engine SHA-256 is `e6661c1908a586a1352a07f7c2ffe9516e7c6bf1927bd6c50e5bc63a4280be77`. Euler is used because that runtime has no UniPC sampler. The official Python pipeline has different defaults. GPU offload and CPU decoding can help on memory-limited devices but change speed; measure those settings on the target device.

Verify downloaded files with `sha256sum -c SHA256SUMS` from a complete checkout, or check the selected entries in [file-manifest.json](file-manifest.json). The full repository contains all variants, so downloading everything uses more storage than one full pack.

