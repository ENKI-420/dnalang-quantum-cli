# DNALang Quantum CLI - Fixed Version

This repository contains a fixed version of the DNALang CLI tool that resolves the IndentationError issues in the original `/usr/local/bin/dnalang` executable.

## What's Fixed

✅ **No IndentationErrors** - All code properly indented
✅ **No dependency on fastapi** - Runs standalone
✅ **Autopoiesis deployment support** - Full strategy implementation
✅ **Backwards compatibility** - Supports original `--input` mode
✅ **Clean code** - No telemetry injection issues

## Installation

### Quick Install

```bash
cd ~/dnalang-quantum-cli
./install.sh
```

The installer offers three options:
1. System-wide installation (`/usr/local/bin`) - requires sudo
2. User local installation (`~/.local/bin`) - no sudo needed
3. Add to PATH only - use directly from repository

### Manual Installation

```bash
# Copy to system location (requires sudo)
sudo cp bin/dnalang /usr/local/bin/dnalang
sudo chmod +x /usr/local/bin/dnalang

# Or copy to user location
mkdir -p ~/.local/bin
cp bin/dnalang ~/.local/bin/dnalang
chmod +x ~/.local/bin/dnalang

# Add ~/.local/bin to PATH if needed
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

## Usage

### Autopoiesis Deployment (New!)

Deploy quantum circuits with advanced strategies:

```bash
# List available strategies
dnalang autopoiesis list-strategies

# Deploy with quantum_darwinism strategy
dnalang autopoiesis deploy \
  --strategy=quantum_darwinism \
  --target=block:0x549316ab \
  --coherence=0.9953

# Deploy with entangled teleportation
dnalang autopoiesis deploy \
  --strategy=entangled_teleport \
  --target=network \
  --coherence=0.99 \
  --input ~/circuit.json
```

### Available Strategies

- **quantum_darwinism** - Quantum Darwinist replication strategy
- **entangled_teleport** - Entangled state teleportation deployment
- **coherent_cascade** - Coherent state cascading deployment
- **standard** - Standard local deployment

### Standard Mode (Backwards Compatible)

The original interface still works:

```bash
# Run with NQIE optimization
dnalang --input ~/circuit.json \
  --nqie_run \
  --objective=GlobalOptimization \
  --target_qubits=7

# Sign and add to chain
dnalang --input ~/circuit.json --sign --chain
```

## Examples

### Example 1: Deploy to Blockchain

```bash
dnalang autopoiesis deploy \
  --strategy=quantum_darwinism \
  --target=block:0x549316ab \
  --coherence=0.9953
```

Output:
```
🚀 DNALang Autopoiesis Deployment

Strategy:   quantum_darwinism
Target:     block:0x549316ab
Coherence:  0.9953

🧬 Quantum Darwinism: Creating redundant replicas...

✅ Deployment successful!
📋 Deployment ID: deploy-a1b2c3d4e5f6g7h8
⏰ Timestamp: 2025-10-31T15:30:00.123456
```

### Example 2: Deploy with Circuit File

```bash
dnalang autopoiesis deploy \
  --strategy=entangled_teleport \
  --target=network \
  --coherence=0.99 \
  --input ~/Pictures/DNALang_v2.0_Auditor_Pack/phase_perturbation_stress.json
```

### Example 3: List Strategies

```bash
dnalang autopoiesis list-strategies
```

Output:
```
🔮 Available Deployment Strategies:

  • quantum_darwinism    - Quantum Darwinist replication strategy
  • entangled_teleport   - Entangled state teleportation deployment
  • coherent_cascade     - Coherent state cascading deployment
  • standard             - Standard local deployment
```

## Troubleshooting

### Issue: Command not found

Make sure the installation directory is in your PATH:

```bash
# For ~/.local/bin
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

# For repository bin
echo 'export PATH="$HOME/dnalang-quantum-cli/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Issue: Permission denied

Make sure the script is executable:

```bash
chmod +x /usr/local/bin/dnalang
# or
chmod +x ~/.local/bin/dnalang
# or
chmod +x ~/dnalang-quantum-cli/bin/dnalang
```

### Issue: Old version still running

Clear your shell's command cache:

```bash
hash -r  # bash
rehash   # zsh
```

Or restart your terminal.

## Differences from Original

| Feature | Original | Fixed Version |
|---------|----------|---------------|
| Indentation | ❌ Errors on line 115+ | ✅ Clean Python code |
| FastAPI dependency | ❌ Required | ✅ Not required |
| Telemetry injection | ❌ Broken code | ✅ Removed |
| Autopoiesis deploy | ❌ Not implemented | ✅ Fully implemented |
| Strategy support | ❌ Missing | ✅ 4 strategies |

## Contributing

Found a bug or want to add a feature? Please submit an issue or pull request.

## License

MIT License - See LICENSE file for details

## Version

DNALang CLI v2.1.0 - Fixed Edition
