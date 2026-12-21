<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./assets/banner-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="./assets/banner-light.svg">
  <img alt="Mai Phuoc Minh Tai (@zok213) — AI & Computer Vision Engineer" src="./assets/banner-dark.svg" width="100%">
</picture>

<p align="center">
  <a href="https://www.linkedin.com/in/t%C3%A0i-mai-ph%C6%B0%E1%BB%9Bc-minh-8a672a2a0/">LinkedIn</a>
  &nbsp;·&nbsp;
  <a href="https://leetcode.com/u/zok213/">LeetCode</a>
  &nbsp;·&nbsp;
  <a href="mailto:maiphuocminhtai21032005@gmail.com">Email</a>
</p>

AI & Computer Vision Engineer focused on **low-latency edge inference, model compression, and multi-modal perception** for UAV and industrial vision systems. Technical Co-founder & Deep Learning / Edge AI Engineer at **Pixerse** (`2024–2026`), previously AI Algorithm Engineer Intern at **FPT Software** and Data Engineering Intern at **BeeWork.AI**; B.S. in Artificial Intelligence at **FPT University Da Nang** (`GPA 7.97/10 · 3.38/4.0`, Expected Dec 2027).

---

### Research & Engineering Focus
- **Edge Inference & Compression:** Decoupled knowledge distillation (DKD), TensorRT INT8/FP16 quantization, and sub-millisecond deployment on NVIDIA Jetson Orin NX, Hailo AI, and Qualcomm QCS6490.
- **Multi-Modal & Spatial Vision:** RGB + Thermal (FLIR) cross-modal fusion under smoke/low-visibility degradation, stereo implicit neural representations, and visual SLAM (`OAK-D`).
- **Production CV & Applied AI Systems:** Multi-spectral UAV safety/surveillance pipelines, asynchronous GStreamer video loops, FastAPI microservices, and LLM agent orchestration.

### Selected Publications & Research
1. **Lightweight XAI for YOLO Edge Wildfire Detection** — *IoTIR 2026 (Accepted & Presented)* · PiX.Labs AI Research. End-to-end TensorRT wildfire pipeline on Jetson Orin NX with EMA temporal filtering and crop-based EigenCAM within a 30% latency budget.
2. **Unified Multi-Domain Aerial Threat Detection: Domain-Adapted DEF-YOLO with Synthetic Augmentation** — *ISSCEI 2025 (Top 3 Award)* · Tri-modal RGB/Thermal/Laser fusion + 40k synthetic perspective homography samples (`45% -> 71–74% mAP`, `35+ FPS` on Jetson Orin NX & QCS6490).
3. **VIbraDistill: Edge AI Predictive Maintenance Pipeline** — *Under Review* ([Code](https://github.com/zok213/VIbraDistill)) · CWT + DKD (`EfficientNetB0 -> SE-1DCNN`) with INT8 TensorRT and Jackknife+ conformal bounds (`<1 ms` on Orin NX, `94%` compression, `98.7%` accuracy).
4. **Vision-Based Adaptive Drop Zone Relocation for Autonomous UAV Delivery** — *Under Review* · Altitude-adaptive `YOLO-seg + SAHI` and 4-gate optical-flow release verification (`94.2%` obstacle-avoidance success, `-45%` latency/cost vs. LiDAR baseline).

### Selected Codebases
| Repository | Focus | Stack |
| :--- | :--- | :--- |
| [**VIbraDistill**](https://github.com/zok213/VIbraDistill) | Sub-1ms edge bearing fault diagnosis via DKD compression & TensorRT INT8 | `C` · `PyTorch` · `TensorRT` |
| [**Adaptive RGBT Tracking**](https://github.com/zok213/Advanced-Multi-Modal-Target-Tracking-for-Degraded-Environments) | Cross-modal RGB + Thermal tracking under smoke and zero-visibility degradation | `Python` · `PyTorch` · `OpenCV` |
| [**StereoINR**](https://github.com/zok213/StereoINR) | Implicit neural representations for stereo depth estimation and 3D perception | `PyTorch` · `3D Vision` |
| [**oak_slam**](https://github.com/zok213/oak_slam) | Visual SLAM and depth-camera spatial mapping pipeline for Luxonis OAK-D | `Python` · `Robotics` · `SLAM` |
| [**CP**](https://github.com/zok213/CP) | Structured competitive programming templates, analysis scripts, and algorithm study log | `Python` · `Algorithms` |
| [**Quintgram**](https://github.com/zok213/Quintgram) | Generative vision illustration pipeline paired with a full-stack web interface | `Python` · `React` · `GenAI` |

### Technical Stack
| Layer | Tools |
| :--- | :--- |
| **ML & Vision** | `PyTorch` · `TensorFlow` · `OpenCV` · `YOLO` · `SAHI` · `Scikit-learn` |
| **Edge & Acceleration** | `TensorRT (INT8/FP16)` · `ONNX Runtime` · `CUDA` · `GStreamer` · `Qualcomm SNPE` · `Hailo TAPPAS` |
| **Systems & Backend** | `FastAPI` · `Docker` · `Linux` · `PostgreSQL` · `Redis` · `GitHub Actions` |
| **Languages** | `Python` · `C / C++` · `Rust` · `TypeScript` · `SQL` · `LaTeX` |
