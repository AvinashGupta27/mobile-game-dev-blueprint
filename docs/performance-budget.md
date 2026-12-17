# Mobile performance budget — provisional

**Status: targets to measure, not achieved results.** These values are starting guardrails for the first real-device profiling pass. They are not Godot requirements, Android platform guarantees, or proof that the prototype meets them.

| Category | Initial target / guardrail | Measurement method | Status |
|---|---|---|---|
| Frame rate | 30 FPS baseline | Record frame-time distribution in the same representative scene | Not measured on phone |
| Frame time | 33.3 ms budget per frame at 30 FPS; inspect p50, p95 and worst spikes | Godot profiler and on-device capture | Not measured |
| High-tier option | 60 FPS only when sustained without thermal throttling | Repeat a 15–20 minute run on a higher-tier phone | Not measured |
| Runtime memory | Start with a 512 MiB process-memory planning ceiling for the first region; revise for device class | Android Studio Profiler / platform memory tools | Not measured |
| Texture memory | Start with a 256 MiB texture budget for the first region | Engine profiler and import-size inventory | Not measured |
| Visible geometry | Aim for fewer than 150k visible triangles in the first region | Godot profiler / frame capture | Not measured |
| Draw calls | Aim for fewer than 100 in the representative camera view | Rendering profiler | Not measured |
| Texture dimensions | Most environment textures 512–1024 px; exceptional hero textures up to 2048 px | Asset register and import audit | Not audited |
| Transparent overdraw | Avoid stacked transparent foliage/effects; aim for no more than two overlapping layers in common views | Visual inspection and GPU profiling | Not measured |
| Storage | Keep source project / test build modest; record actual APK and installed size before setting a release limit | File inventory and build output | No APK |
| Battery | No numeric target until baseline device and test duration are defined | Battery statistics over fixed gameplay session | Not measured |
| Thermal | No numeric skin/SoC temperature claim; compare sustained frame time and throttling | Device telemetry | Not measured |
| Crashes | No known reproducible crash in release-critical paths before closed test | Logs and repeated cold-start / gameplay tests | Not demonstrated on phone |

## Measurement protocol

1. Choose and record a baseline Android device, OS version, refresh rate, battery state and graphics settings.
2. Use one fixed scene, one route, the same camera positions and the same duration.
3. Run a cold start, warm-up and sustained session; distinguish first-load spikes from steady state.
4. Record frame-time p50/p95/p99, peak memory, battery change, thermal state, and crashes/hangs.
5. Repeat at least three times; note ambient conditions and background tasks.
6. Compare the same build and scene after each optimization.
7. Add a filled report under docs/device-tests only after it is actually run.

## Optimization order

1. Fix gameplay correctness and collision before optimizing.
2. Reduce dynamic lights and real-time shadows; bake static lighting where appropriate.
3. Reduce texture resolution and compress for the target renderer.
4. Add LOD and culling where profiling justifies them.
5. Instance repeated meshes/foliage where it reduces CPU and draw-call cost.
6. Limit particles, transparent overdraw, post-processing and unnecessary physics bodies.
7. Profile scene streaming and memory before expanding the world.

Do not chase 60 FPS before the 30 FPS baseline test is reproducible on the selected low-end phone.
