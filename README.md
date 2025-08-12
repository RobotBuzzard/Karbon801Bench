# Karbon 801 Hardware Benchmark Suite

A powerful, native Windows benchmark application designed to push the Karbon 801 hardware to its absolute limits.

## Features

### 🚀 Performance Tests
- **Mandelbrot Fractal Renderer** - Deep zoom GPU/CPU stress test with double precision
- **Particle Physics Simulation** - 100,000+ particles with gravitational physics
- **Plasma Effect** - AVX2-optimized real-time plasma generation
- **Raymarching Renderer** - Parallel 3D scene rendering
- **CPU Stress Test** - Multi-threaded prime number calculation

### 🎯 Hardware Detection
- Automatic CPU identification and feature detection
- Core/thread count detection
- AVX/AVX2/AVX-512 instruction set support
- RAM detection and monitoring
- Real-time performance metrics

### 🎨 Visualizations
- Full-screen rendering at native resolution
- Real-time FPS counter
- Operations per second tracking
- Interactive mode switching
- Smooth animations and transitions

## System Requirements

- **OS**: Windows 10/11 64-bit
- **CPU**: x64 processor with SSE4.2 (AVX2 recommended)
- **RAM**: 4GB minimum (8GB+ recommended)
- **GPU**: DirectX 11 compatible (DirectX 12 for advanced features)
- **Display**: 1920x1080 or higher recommended

## Building from Source

### Prerequisites
Install one of the following:
- [Visual Studio 2022 Community](https://visualstudio.microsoft.com/downloads/) (recommended)
- [Build Tools for Visual Studio 2022](https://visualstudio.microsoft.com/downloads/#build-tools-for-visual-studio-2022)

Make sure to select the **"Desktop development with C++"** workload during installation.

### Build Instructions

#### Method 1: PowerShell (Recommended)
```powershell
# Run the build script
.\build.ps1
```

#### Method 2: Command Line
```batch
# From Developer Command Prompt for VS 2022
cl /O2 /arch:AVX2 /EHsc /Fe:Karbon801Benchmark.exe karbon801_simple.cpp user32.lib gdi32.lib psapi.lib
```

#### Method 3: Visual Studio
1. Open `karbon801_simple.cpp` in Visual Studio
2. Set configuration to "Release" and platform to "x64"
3. Build → Build Solution (Ctrl+Shift+B)

## Usage

### Running the Benchmark
```batch
Karbon801Benchmark.exe
```

### Controls
- **1-5** - Select specific benchmark mode
- **Space** - Cycle through all modes
- **ESC** - Exit application

### Benchmark Modes
1. **Mandelbrot Fractal** - Infinitely zooming fractal computation
2. **Particle System** - 100K particle gravity simulation
3. **Plasma Effect** - AVX2-accelerated plasma generation
4. **Raymarching** - Real-time 3D sphere rendering
5. **CPU Stress** - Multi-core prime number calculation

## Performance Metrics

The benchmark displays real-time metrics in the window title:
- **FPS** - Frames per second
- **Operations/s** - Computational operations per second (in billions)
- **Mode** - Current benchmark mode

## Optimization Details

### CPU Optimizations
- AVX2 vectorization for parallel computation
- Multi-threading with optimal core utilization
- Cache-friendly memory access patterns
- Branch prediction optimization

### Rendering Optimizations
- Direct framebuffer manipulation
- Minimal API overhead
- Parallel pixel processing
- Optimized color calculations

## Karbon 801 Specific Features

When running on Karbon 801 hardware, the benchmark automatically:
- Detects and utilizes all available cores
- Enables AVX2 instructions if supported
- Optimizes thread affinity for maximum performance
- Adjusts workload based on detected hardware capabilities

## Troubleshooting

### "cl.exe not found"
Install Visual Studio or Build Tools with C++ support

### Low FPS
- Close other applications
- Ensure power plan is set to "High Performance"
- Check if running on integrated graphics (switch to dedicated GPU)

### Black screen
- Press ESC to exit
- Try running in windowed mode (modify code)

## Technical Details

### Architecture
- Pure C++ implementation for maximum performance
- Minimal dependencies (Windows API only)
- Direct hardware access where possible
- Zero external libraries required

### Algorithms
- **Mandelbrot**: Escape time algorithm with smooth coloring
- **Particles**: Verlet integration with gravitational forces
- **Plasma**: Sine wave interference patterns
- **Raymarching**: Sphere distance field rendering
- **Prime Test**: Trial division algorithm

## Future Enhancements

Planned features for future versions:
- [ ] DirectX 12 compute shaders
- [ ] Vulkan rendering backend
- [ ] GPU temperature monitoring
- [ ] Memory bandwidth testing
- [ ] Network throughput testing
- [ ] Result logging and export
- [ ] Benchmark score calculation
- [ ] Online leaderboard integration

## License

This benchmark is provided as-is for testing and evaluation purposes.

## Support

For issues or questions about the Karbon 801 Benchmark Suite, please check the system requirements and ensure all prerequisites are installed.

---

**Note**: This benchmark is designed to stress test hardware. High temperatures and power consumption are expected during operation. Ensure adequate cooling before running extended tests.