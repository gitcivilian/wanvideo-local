---
license: apache-2.0
base_model:
- google/umt5-xxl
- Qwen/Qwen3-VL-4B-Instruct
base_model_relation: quantized
pipeline_tag: text-to-video
tags:
- gguf
- stable-diffusion.cpp
- text-encoder
- vae
- video-generation
---
# Video models — companion files

Text encoders and a VAE for the Off Grid video GGUF generators with [stable-diffusion.cpp](https://github.com/leejet/stable-diffusion.cpp). These files do not generate video by themselves. Use them with one generator from the repositories below.

## Files

| File | Role | sd-cli flag | Size | Used by |
|---|---|---|---:|---|
| `umt5-xxl-encoder-Q4_K_M.gguf` | UMT5-XXL text encoder | `--t5xxl` | 3.655 GB | [Wan2.1-T2V-1.3B-GGUF](https://huggingface.co/off-grid-ai/Wan2.1-T2V-1.3B-GGUF), [Wan2.2-TI2V-5B-GGUF](https://huggingface.co/off-grid-ai/Wan2.2-TI2V-5B-GGUF) |
| `wan_2.1_vae.safetensors` | Wan 2.1 VAE | `--vae` | 0.254 GB | [Wan2.1-T2V-1.3B-GGUF](https://huggingface.co/off-grid-ai/Wan2.1-T2V-1.3B-GGUF), [LingBot-Video-Dense-1.3B-GGUF](https://huggingface.co/off-grid-ai/LingBot-Video-Dense-1.3B-GGUF) |
| `Qwen3VL-4B-Instruct-Q4_K_M.gguf` | Qwen3-VL 4B Instruct text encoder | `--llm` | 2.497 GB | [LingBot-Video-Dense-1.3B-GGUF](https://huggingface.co/off-grid-ai/LingBot-Video-Dense-1.3B-GGUF) |

Sizes use decimal GB. Wan 2.2 also needs `wan2.2_vae.safetensors`, which stays in [Wan2.2-TI2V-5B-GGUF](https://huggingface.co/off-grid-ai/Wan2.2-TI2V-5B-GGUF) because no other model uses it.

All files are unchanged copies of the source files. Checksums are in [SHA256SUMS](SHA256SUMS).

- `umt5-xxl-encoder-Q4_K_M.gguf` is from [city96/umt5-xxl-encoder-gguf](https://huggingface.co/city96/umt5-xxl-encoder-gguf) at revision `b535255bee98c2b0a59ea7c0ae2dcd0c6657b3b7`.
- `wan_2.1_vae.safetensors` is from [Comfy-Org/Wan_2.1_ComfyUI_repackaged](https://huggingface.co/Comfy-Org/Wan_2.1_ComfyUI_repackaged) at revision `123acf1cc74bccbb9bfff8ac1ee72edc08c2341d`.
- `Qwen3VL-4B-Instruct-Q4_K_M.gguf` is from [Qwen/Qwen3-VL-4B-Instruct-GGUF](https://huggingface.co/Qwen/Qwen3-VL-4B-Instruct-GGUF) at revision `1cd86afb9a95c410a6038ab3b40d8b578c892266`.

The Hugging Face GGUF panel shows one GGUF file per repository. Here it describes one of the two text encoders. Neither file is a video generator.

These files were in the generator repositories before 2026-10-21. Links pinned to an earlier commit of those repositories still work.

## Use with stable-diffusion.cpp

Download the files that your generator needs into the same folder as the generator. For example, for Wan 2.1:

```sh
hf download off-grid-ai/Video-Companions-GGUF umt5-xxl-encoder-Q4_K_M.gguf wan_2.1_vae.safetensors --local-dir .
```

The generator repositories have complete commands.

## Credit & license

**UMT5-XXL:** [google/umt5-xxl](https://huggingface.co/google/umt5-xxl) by Google; GGUF conversion by [city96](https://huggingface.co/city96/umt5-xxl-encoder-gguf).

**Wan 2.1 VAE:** [Wan-AI/Wan2.1-T2V-1.3B](https://huggingface.co/Wan-AI/Wan2.1-T2V-1.3B) by the Wan team (Alibaba), repackaged by Comfy-Org.

**Qwen3-VL-4B-Instruct:** [Qwen/Qwen3-VL-4B-Instruct](https://huggingface.co/Qwen/Qwen3-VL-4B-Instruct) by the Qwen team. The upstream model card is kept in [provenance/](provenance/Qwen_Qwen3-VL-4B-Instruct-GGUF.md).

**License:** [`apache-2.0`](LICENSE.txt) for all three files (carried over from the sources). See [NOTICE](NOTICE) for attribution. This repository redistributes the files unchanged; all credit belongs to the original creators.
