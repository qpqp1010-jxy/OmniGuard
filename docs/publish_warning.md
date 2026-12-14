# OmniGuard Publishing Warning and Solution

## Project Status

Due to budget limitations, drivers cannot currently obtain official Microsoft EV code signing certificate.

## Solution: Test Environment Configuration

### Recommended Approach: Use Test Certificate

**Completely Free:**
- ✅ Zero cost
- ✅ Complete functionality
- ⚠️ System shows "Test Mode" watermark
- ⚠️ For development testing only

### How to Use

**Step 1: Run Configuration**
```cmd
# Run as Administrator
publish_warning.bat
```

**Step 2: Automatic Setup**
- Auto-generates test certificate
- Enables Windows test signing mode
- Configures certificate to trusted roots

**Step 3: Verify Driver**
```cmd
# Test driver loading
test\run_test_env.bat
```

## Publishing Limitations

| Item | Status |
|------|--------|
| Development Testing | ✅ Normal |
| Commercial Release | ❌ Requires certificate |
| System Signature | ⚠️ Test Mode watermark |
| User Trust | ⚠️ Manual confirmation needed |

## Upgrade Path (Future)

When budget allows:
1. **Purchase EV Certificate** (Certum approximately ¥1150/year)
2. **Register Microsoft Developer Account** (Free)
3. **Publish via Attestation Signing** (Validation free)

## Current Environment Status

**Completed Tools:**
- ✅ `test_sign.bat` - Test certificate generation
- ✅ `create_test_cert.bat` - Driver certificate generation
- ✅ `publish_warning.bat` - Publishing warning processing
- ✅ `Driver_Signing/` - Complete directory structure

**System Environment:**
- Rust/Cargo ✅
- Go ✅
- Python ✅
- NASM ✅
- VS 2022 ✅

---

**Please run `publish_warning.bat` to configure test environment now.**
