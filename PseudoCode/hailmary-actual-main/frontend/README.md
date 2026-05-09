# HailMary Flutter Client Application

The frontend is a cross-platform mobile application developed using **Flutter**. It operates as the primary telemetry acquisition node, interfacing with native device hardware to collect diagnostic data and rendering dynamic, glassmorphic interfaces.

## Client Architecture

The application utilizes a robust widget tree paired with a centralized asynchronous network service (`ApiService`) to manage state and API communication.

### Widget & Service Topology

```mermaid
graph TD
    subgraph UI Layer
        App[MaterialApp Entry]
        Dash[PatientMainScreen]
        Cough[CoughScreen]
        Upload[UploadScreen]
        Chat[ChatbotScreen]
    end

    subgraph Service Layer
        API[ApiService Singleton]
        State[State Management / ValueNotifiers]
    end

    subgraph Native Bindings
        Mic[AudioRecorder Plugin]
        Cam[CameraX Android]
        Loc[Geolocator / PermissionHandler]
    end

    App --> Dash
    Dash --> Cough
    Dash --> Upload
    Dash --> Chat

    Cough --> Mic
    Upload --> Cam
    
    Cough -- Audio Stream --> API
    Upload -- X-Ray / PDF --> API
    
    API -- Dio Network Request --> Backend((FastAPI Backend))
    API -- Update UI --> State
    State -. rebuild .-> Dash
```

## Technical Highlights

### 1. Network Layer (`ApiService`)
Network requests are orchestrated via the `dio` package. The `ApiService` is implemented as a Singleton to maintain connection pooling and header state.
*   **Dynamic Base URL**: The service dynamically resolves the host IP based on the runtime platform (`Platform.isAndroid` vs `kIsWeb`), pointing directly to the network's local interface (`10.x.x.x:8000`) to bypass Android emulator loopback restrictions during physical device testing.
*   **Multipart Encoding**: Heavy data vectors (images, PDFs, audio waveforms) are packaged using `FormData` and `MultipartFile` streams to minimize memory footprint during upload.

### 2. Hardware Abstraction
The application deeply integrates with device sensors:
*   **Acoustic Telemetry**: Utilizes the `record` package (v6.0+) to interface with the native audio stack, capturing low-noise `.wav` samples for backend spectral analysis.
*   **Optical Telemetry**: Leverages `camera_android_camerax` for robust camera lifecycle management, requiring a strict `minSdkVersion 23` constraint in the Gradle build configuration.

### 3. Glassmorphic Design System
The UI relies heavily on high-refresh-rate hardware compositing. The `GlassCard` widgets utilize `BackdropFilter` with `ImageFilter.blur` combined with dynamic radial gradients to achieve a deep, translucent frosted-glass aesthetic. `flutter_displaymode` is invoked at startup to enforce 90Hz/120Hz display refresh rates on supported hardware, ensuring micro-animations (like the cough recording pulse) render at maximum framerates.
