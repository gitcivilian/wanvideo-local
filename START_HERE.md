# Generate a video from a text prompt

Open Command Prompt or PowerShell. Replace the quoted example prompt below:

```cmd
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\New-WanVideo.ps1 -Prompt "A red toy sailboat drifts across a pond at sunrise"
```

The model and runtime are local. The pendrive and an internet connection are not needed. Output is a short, silent AVI at 384×224, saved in `renders`. Close other large AI models before generating. The CPU run can take several minutes. Add `-SmokeTest` at the end for a faster 9-frame test at 192×128, not a quality preview.

Upstream documentation and notices are in `README.md`, `LICENSE.txt`, and `companions`. The model checksums are in `DOWNLOAD_RECEIPT.json`.
