# Suhas Rahul Sachidanandan

Hayward, CA (San Francisco Bay Area) | suhasrahulac@gmail.com | github.com/suhasrahul | linkedin.com/in/suhasrahul

## Summary

Machine learning engineer focused on computer vision, image processing, and on-device AI, with an M.S. in Information Systems. Currently building an explainable AI photo editor with GPU shader rendering, a PyTorch training pipeline, and INT8 TensorFlow Lite inference, and developing LLM-powered services as a Gen AI/ML Developer at Saayam For All. Builds and self-hosts agentic AI systems (Hermes Agent, OpenClaw) and shipped two multi-tool agents at an Open Source AI Week hackathon. Published ML researcher with experience in deep learning (CNNs, LSTMs), data pipelines, Docker-based deployment, and AWS and Azure cloud.

## Education

**Master of Science in Information Systems** | Cleveland State University, Cleveland, OH | GPA: 3.9/4.0 | Aug 2024 – May 2026

**Bachelor of Engineering in Computer Science** | Dr. T. Thimmaiah Institute of Technology (VTU), K.G.F, India | Aug 2018 – Jul 2022

## Technical Skills

**Computer Vision and Image Processing:** image classification, image segmentation, medical image segmentation (retinal OCT), color and tone analysis, histogram analysis, Laplacian sharpness estimation, GPU image processing, real-time window capture, differentiable rendering, MediaPipe

**Machine Learning:** PyTorch, MONAI, TensorFlow, Keras, TensorFlow Lite, scikit-learn, CNNs, U-Net, MobileNetV3, LSTM, Random Forest, XGBoost, INT8 quantization, FiftyOne, model evaluation (Dice, ROC-AUC, recall, MAE, SSIM, PSNR)

**Agentic AI and LLMs:** Hermes Agent, OpenClaw, Cline, Composio, Parallel (Search, Extract), LLM APIs (Groq, Gemini), tool calling, Telegram bots, Playwright, axe-core

**Languages:** Python, Swift, Rust, Dart, C++, C, SQL, R, Java, JavaScript, GLSL, HLSL, Bash

**Apps and Graphics:** Flutter, Riverpod, SwiftUI, AppKit, ScreenCaptureKit, Metal, Direct3D 11, Windows.Graphics.Capture, GLSL and HLSL shaders, OpenGL, Android Studio

**Infrastructure and Data:** Docker, FastAPI, Gradio, GitHub Actions, Linux, Proxmox, Git, AWS, Azure, Google Colab, MySQL, MongoDB, pandas, NumPy, Tableau, ETL

## Projects

<!-- auto-projects: new projects are inserted below this line by automation/sync_projects.py -->

**Voice Isolation: Local Noise-Cancelling Microphone for Fedora GNOME** | Python, JavaScript (GJS), PipeWire, RNNoise, GNOME Shell, Shell

- Built a local noise-cancelling virtual microphone for Fedora on PipeWire. It works in any app, including Zoom, Google Meet and Discord, and can be turned on from a GNOME Quick Settings toggle or the command line.
- Used RNNoise through a LADSPA plugin, with an automatic fallback to PipeWire's built-in WebRTC noise suppression. Turning it on sets the filtered mic as the default, and turning it off restores the previous one. The CLI and the extension share state.
- Wrote unit tests against a simulated audio server that check the Python CLI and the GJS extension backend produce the same PipeWire configuration, plus opt-in live tests that switch between both engines on real audio.

**AI Usage: Claude Code Token Usage in the GNOME Top Bar** | JavaScript, GNOME Shell, Python, Shell, CSS | Released v1.1

- Built a GNOME Shell extension for GNOME 48 to 51 that shows today's Claude Code token usage in the top bar. Its popup breaks usage down per model into input, output and cache tokens across four time ranges.
- Wrote a Python log parser that counts each reply once by message id and request id, since replies span several log lines and resumed sessions repeat them. It caches parsed files by size and modification time, so each refresh reads only new lines.
- Designed it to stay private, with no API key and no network access: it reads only ~/.claude/projects. It ships with an install script and a packaged release zip.

**Galaxy Buds SSC on Fedora: One-Command Samsung Codec Installer** | Bash, PipeWire, WirePlumber, BlueZ, Meson, Fedora Linux | Experimental

- Wrote a one-command Bash installer that enables the Samsung Seamless Codec for Galaxy Buds on Fedora. It builds a reverse-engineered PipeWire plugin from an open-source upstream project, so the Buds can use SSC instead of AAC.
- Automated the full setup: installs dependencies, builds the plugin with Meson, runs its tests before anything is installed, restarts WirePlumber, reconnects the device and reports the active codec. It also has status and uninstall modes.
- Tested on Galaxy Buds3 Pro with Fedora 45 and PipeWire 1.6.12. The installer exposes standard SSC (up to 229 kbit/s) and an experimental 96 kHz / 24-bit UHQ profile, and falls back to AAC/SBC if the Buds refuse SSC.

**OCT RetinaLayers: Retinal Layer Segmentation and Photoreceptor Biomarkers** | Python, PyTorch, MONAI, FiftyOne, FastAPI, Gradio, Docker | Research demo

- Trained a MONAI U-Net to segment 7 retinal layers and fluid in OCT B-scans from the Duke DME dataset. Under 5-fold cross-validation split by patient, it reached a mean Dice of 0.818 against the reference grader, above the 0.784 agreement between the two expert graders.
- Derived photoreceptor and EZ thickness biomarkers from the predicted masks. Photoreceptor thickness reached 7.31 µm MAE and r = 0.951 against the expert, validated with Bland-Altman analysis, and a FiftyOne failure review traced most errors to false-positive fluid.
- Packaged the model as a FastAPI segmentation API with a Gradio UI in a tested, non-root Docker image that returns thickness metrics, a confidence score and a class mask.

**HueInvert: Hue-Preserving Dark Mode for Any Window** | Swift, ScreenCaptureKit, Metal, Rust, Direct3D 11, HLSL | Released v2.1.0, macOS and Windows

- Built a menu-bar (macOS) and system-tray (Windows) accessibility app that darkens a single window with one shortcut while keeping every color's hue, so red errors stay red and blue links stay blue; aimed at light sensitivity, low vision, and eye strain.
- Captures the window on the GPU (ScreenCaptureKit and Metal on macOS; Windows.Graphics.Capture and a Direct3D 11 HLSL shader in Rust on Windows), inverts only HSL lightness, and draws the result into a click-through overlay that follows the window.
- Ships with no network code and nothing written to disk; a release workflow builds the signed macOS DMG and x64/ARM64 Windows installers, and publishes through Homebrew and winget.

**Accessibility Regression Agent** | Python, Playwright, axe-core, Parallel, Cline, Composio, open-source LLM | Cline × Parallel × Composio Hackathon, Open Source AI Week, San Francisco, Oct 2026

- Built a solo end-to-end agent that catches accessibility regressions introduced by UI library updates, which pass builds and tests but silently lock out screen reader and keyboard users.
- Scans the page before and after an update with Playwright and axe-core, diffs the results, researches the library changelog with Parallel, and explains each regression in plain language with an open-source LLM, separating fixes in the app from bugs in the library.
- Uses Cline in headless mode to fix app-side issues on a separate branch, re-scans to verify, and files a GitHub issue report through Composio; a human always approves, and the agent never merges.

**Fashion Finder Agent** | Python, python-telegram-bot, Parallel, vision LLM | Team project, same hackathon

- Owned the Telegram bot for a team agent: users send a photo of an outfit, a vision model describes the clothing, and Parallel searches secondhand and retail sites for the closest matches within budget.
- Built conversational refinement (“same in green,” “cheaper”), inline confirmation buttons, and saved favorites, with a mock backend contract so the bot was built and tested before teammates’ services were ready.

**Self-Hosted Personal AI Agents: Hermes Agent and OpenClaw** | Proxmox, LXC, Docker, Linux, Telegram | In progress

- Run Hermes Agent (Nous Research), an open-source personal agent, in my homelab, isolated from my main machine to contain the risk of prompt injection and credential exposure.
- Deployed OpenClaw agentic AI in an isolated Docker container with Telegram integration via the BotFather API and multi-model failover (Claude Sonnet 4.5, Gemini); local Ollama integration in progress for privacy.
- Host both agents on a Proxmox homelab managing multiple Linux Containers, alongside self-hosted Code Server, Pi-hole, Jellyfin, Samba, and Syncthing.

**Explainable AI Mobile Photo Editor** | Flutter, Dart, GLSL, PyTorch, TensorFlow Lite, MediaPipe | In progress

- Building an offline iOS and Android photo editor whose AI diagnoses each photo, explains its findings, and sets real, editable sliders instead of generating pixels, keeping the app under 25 MB.
- Implemented statistical image diagnosis: Rec. 709 luminance histograms, clipping percentage, color-cast channel ratios, saturation distribution, and Laplacian energy for sharpness.
- Rendered all pixel processing in GLSL fragment shaders on the GPU, with live screen-resolution preview and full-resolution export from one parameter set.
- Generating training labels from MIT-Adobe FiveK by porting the shader to a differentiable PyTorch function and fitting 7 parameters to 5 experts’ edits, producing up to 25,000 labels.
- Training a MobileNetV3 regression model that predicts a bounded residual over a rule-based baseline, with out-of-distribution confidence; deployed on-device as INT8 TensorFlow Lite.
- Integrated MediaPipe segmentation for background removal; evaluating with per-parameter MAE, SSIM, and PSNR against baselines plus a blind preference study.

**Retinal Disease Detection using CNN** | TensorFlow, Keras

- Developed a convolutional neural network for binary classification of retinal images to support early detection of retinal disease, achieving high classification accuracy.

**IT Incident SLA Prediction** | Python, pandas, scikit-learn, XGBoost

- Built an ETL pipeline collapsing a 141,712-row event log into 24,918 incident records, with a leakage audit and stratified validation, using only fields available when a ticket opens.
- Compared logistic regression, random forest, and XGBoost against a majority-class baseline; XGBoost raised ROC-AUC from 0.803 to 0.839 and, with threshold tuning, reached 0.80 recall on SLA misses.
- Handled class imbalance with class weighting, calibrated probabilities with Platt scaling, and proposed a deployment and monitoring plan estimated to prevent about 1,750 SLA breaches per year.

**Stock Market Prediction using LSTM Neural Networks** | Python, TensorFlow | Published in TIJER

- Built an LSTM time-series forecasting model on historical stock data, reaching 95% RMSE accuracy.
- Engineered moving averages, volatility indicators, and technical analysis features with normalization and sequence preparation.

## Experience

**Gen AI/ML Developer** | Saayam For All, San Jose, CA (Remote) | Oct 2026 – Present

- Contribute to LLM-powered services for a nonprofit platform that matches people’s help requests with volunteers, built on hosted language models (Groq) and AWS Lambda.
- Set up and tested the LLM request-categorization service; identified taxonomy gaps and overlapping categories that lead to plausible but incorrect classifications.
- Built a daily health probe for the service's LLM chain: it calls every configured model, fallbacks included, records reachability, error class and latency as CloudWatch metrics, and feeds an alarm that also fires if the probe itself stops running.
- Covered the probe with 28 hermetic tests checked by deliberately injected bugs, and wrote the on-call runbook that maps each provider error to who acts and how.
- Researched location-lookup providers for the Emergency Contacts launch and recommended a free-tier geocoder with public Nominatim as fallback plus an offline IP database, keeping lookups within rate limits.

**IT Intern** | Smart Infotech, India | Aug 2022 – Feb 2023

- Designed and maintained a student portal and database system with secure authentication, serving 500+ students at 99.9% uptime.
- Built data visualization dashboards for students to track academic performance, attendance, and progress.

**Network Engineer Intern** | CISCO Network Academy, India | Oct 2021 – Feb 2022

- Deployed IPv6 infrastructure for a 200+ user business network and configured Cisco routers and switches, reducing latency by 25% through QoS.
- Resolved 50+ complex network issues through systematic troubleshooting and protocol analysis.

## Publications

“Prediction of Stock Price Using Machine Learning Technique,” TIJER, Vol. 10, Issue 5, May 2023

“Near Field Communication, Its Vulnerability and Countermeasures,” IRJET, Vol. 10, Issue 7, July 2023

## Certifications

**AWS Certified Cloud Practitioner** | Amazon Web Services | Feb 2026

**Microsoft Azure Fundamentals (AZ-900)** | Microsoft | Jan 2026

**Introduction to Machine Learning in Healthcare** | Northeastern University | Jun 2024

**Google Data Analytics Professional Certificate** | Google | May 2024
