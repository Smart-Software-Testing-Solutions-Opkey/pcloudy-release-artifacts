# pCloudy Release Artifacts

This repository distributes the official CLI tools and automation artifacts for the [pCloudy](https://www.pcloudy.com) device cloud platform.

Every file can be downloaded directly from its `https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/...` link listed below.

---

## Repository Structure

```
pcloudy-release-artifacts/
├── android/
│   ├── espresso/          # Espresso automation runner JAR + config
│   └── qconnect/          # QConnect binaries for local device tunnel (Android)
├── ios/                   # iOS artifacts (coming soon)
└── common/
    └── tunnel-proxies/    # pCloudy Proxy Tunnel client binaries (macOS, Linux, Windows)
```

---

## Android

### Espresso Automation

Run Espresso tests on pCloudy devices directly from your local terminal using the pre-built JAR runner.

#### Downloads

| File | Description | Direct Download |
|------|-------------|-----------------|
| `pcloudy_espresso.jar` | Espresso runner JAR | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/espresso/pcloudy_espresso.jar) |
| `config.json` | Configuration template | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/espresso/config.json) |

#### Setup & Usage

**Step 1 — Download both files and place them in the same directory**

```
your-folder/
├── pcloudy_espresso.jar
└── config.json
```

**Step 2 — Configure `config.json`**

Open `config.json` in any text editor and fill in the required values across four sections:

```json
{
  "pCloudyConfiguration": {
    "cloudSettings": {
      "endpoint": "https://<your-subdomain>.pcloudy.com/",
      "authentication": {
        "username": "<your-email>",
        "apiKey": "<your-api-key>"
      }
    },
    "testExecution": {
      "durationInMinutes": 10,
      "deviceFullName": ["<DEVICE_FULL_NAME>"],
      "testCycleName": "<your-test-cycle-name>"
    },
    "applicationFiles": {
      "apkFilePath": "<path-to-app.apk>",
      "testApkPath": "<path-to-test.apk>",
      "orchestratorApkPath": "<path-to-orchestrator.apk>",
      "serviceApkPath": "<path-to-service.apk>"
    },
    "testSettings": {
      "suites": [],
      "testRunner": "androidx.test.runner.AndroidJUnitRunner",
      "clearPackageData": false,
      "appPermissionGrant": true,
      "appUpload": true
    }
  }
}
```

| Field | Description |
|-------|-------------|
| `endpoint` | Your pCloudy cloud URL |
| `username` | Your pCloudy account email |
| `apiKey` | Your pCloudy API key (found in account settings) |
| `deviceFullName` | Full device identifier from the pCloudy device list |
| `apkFilePath` / `testApkPath` | Local paths to your app and test APKs |

**Step 3 — Run the JAR**

```bash
java -jar pcloudy_espresso.jar
```

**Step 4 — Monitor live execution**

Once started, pCloudy provides a live view URL in the terminal output. Open it in your browser to watch test execution in real time.

**Step 5 — View the report**

At the end of execution, the terminal prints a direct URL to the full test report.

---

### QConnect — Local Device Tunnel

QConnect lets you connect a pCloudy-reserved device directly to your local machine over ADB. Once connected, the device appears exactly like a locally attached Android device — you can run `adb` commands, install APKs, and use Android Studio against it.

#### Downloads

| Platform | Binary | Direct Download |
|----------|--------|-----------------|
| macOS (Apple Silicon / ARM64) | `QConnect-darwin-arm64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/qconnect/QConnect-darwin-arm64) |
| macOS (Intel / AMD64) | `QConnect-darwin-amd64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/qconnect/QConnect-darwin-amd64) |
| Linux (AMD64) | `QConnect-linux-amd64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/qconnect/QConnect-linux-amd64) |
| Windows (AMD64) | `QConnect-windows-amd64.exe` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/android/qconnect/QConnect-windows-amd64.exe) |

#### Prerequisites

- A reserved device session on pCloudy (session ID shown on the device reservation page)
- Your pCloudy account email and API access key
- ADB installed locally (`adb version` to verify)

#### Usage

**Step 1 — Make the binary executable (macOS / Linux)**

```bash
# macOS Apple Silicon
chmod +x ./QConnect-darwin-arm64

# macOS Intel
chmod +x ./QConnect-darwin-amd64

# Linux
chmod +x ./QConnect-linux-amd64
```

**Step 2 — Connect to your reserved device**

```bash
./QConnect-darwin-arm64 connect <SESSION_ID> \
  --email="<your-email>" \
  --access-key="<your-api-key>" \
  --cloud-url="https://<your-subdomain>.pcloudy.com"
```

Replace the placeholders:

| Placeholder | Where to find it |
|-------------|-----------------|
| `<SESSION_ID>` | Shown on the pCloudy device reservation page (e.g. `3700239`) |
| `<your-email>` | Your pCloudy login email |
| `<your-api-key>` | Your pCloudy API key |
| `<your-subdomain>.pcloudy.com` | Your pCloudy cloud URL |

**Example (macOS Apple Silicon)**

```bash
chmod +x ./QConnect-darwin-arm64
./QConnect-darwin-arm64 connect 3700239 \
  --email="user@example.com" \
  --access-key="your_api_key_here" \
  --cloud-url="https://app.pcloudy.com"
```

**Step 3 — Verify the ADB connection**

After the tunnel is established, the terminal will display the ADB address (e.g. `tunnel-stg.pcloudy.com:5574`). Connect via ADB:

```bash
adb connect tunnel-stg.pcloudy.com:5574
adb devices
```

The device will now appear in `adb devices` as if it were physically connected to your machine.

**Windows**

On Windows, run the `.exe` directly from PowerShell or Command Prompt — no chmod needed:

```powershell
.\QConnect-windows-amd64.exe connect <SESSION_ID> --email="<your-email>" --access-key="<your-api-key>" --cloud-url="https://<your-subdomain>.pcloudy.com"
```

---

## iOS

> Coming soon — iOS artifacts will be added here.

---

## Common

### pCloudy Proxy Tunnel — Test Sites on Your Private Network

The pCloudy Proxy Tunnel client runs on a machine inside your network and opens a secure tunnel to the pCloudy relay. A pCloudy device or desktop browser that uses the tunnel's PAC proxy can then open sites that are only reachable from your network (staging, UAT, intranet), without exposing them to the internet.

The tunnel shows up on the **Tunnel Proxies** page of the pCloudy portal. That page also builds the exact command for you, with your email, API key and options filled in.

#### Downloads

| Platform | Binary | Direct Download |
|----------|--------|-----------------|
| macOS (Apple Silicon / ARM64) | `pcloudy-proxy-tunnel-darwin-arm64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-darwin-arm64) |
| macOS (Intel / AMD64) | `pcloudy-proxy-tunnel-darwin-amd64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-darwin-amd64) |
| Linux (AMD64) | `pcloudy-proxy-tunnel-linux-amd64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-linux-amd64) |
| Linux (ARM64) | `pcloudy-proxy-tunnel-linux-arm64` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-linux-arm64) |
| Linux (auto-detects AMD64 / ARM64) | `pcloudy-proxy-tunnel-linux` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-linux) |
| Windows (AMD64) | `pcloudy-proxy-tunnel-windows-amd64.exe` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-windows-amd64.exe) |
| Windows (ARM64) | `pcloudy-proxy-tunnel-windows-arm64.exe` | [Download](https://raw.githubusercontent.com/Smart-Software-Testing-Solutions-Opkey/pcloudy-release-artifacts/main/common/tunnel-proxies/pcloudy-proxy-tunnel-windows-arm64.exe) |

`pcloudy-proxy-tunnel-linux` is a small launcher script: it runs the AMD64 or ARM64 binary for the machine it's on, so keep it in the same folder as both Linux binaries.

#### Prerequisites

- Your pCloudy account email and API access key (from the portal's Settings page)
- A machine that can reach both the sites you want to test and the pCloudy relay

#### Usage

**Step 1 — Make the binary executable (macOS / Linux)**

```bash
# macOS Apple Silicon (xattr removes the download quarantine flag)
chmod +x ./pcloudy-proxy-tunnel-darwin-arm64 && xattr -c ./pcloudy-proxy-tunnel-darwin-arm64

# macOS Intel
chmod +x ./pcloudy-proxy-tunnel-darwin-amd64 && xattr -c ./pcloudy-proxy-tunnel-darwin-amd64

# Linux
chmod +x ./pcloudy-proxy-tunnel-linux-amd64
```

**Step 2 — Start the tunnel**

```bash
./pcloudy-proxy-tunnel-darwin-arm64 \
  -relay tunnel-relay-prod.pcloudy.com:443 \
  -email "<your-email>" \
  -api-key "<your-api-key>" \
  -cloud-url "https://<your-subdomain>.pcloudy.com" \
  -tunnel-name "<tunnel-name>"
```

| Placeholder | Where to find it |
|-------------|-----------------|
| `<your-email>` | Your pCloudy login email |
| `<your-api-key>` | Your pCloudy API key |
| `<your-subdomain>.pcloudy.com` | Your pCloudy cloud URL |
| `<tunnel-name>` | A name you choose, shown in the Active tunnels list (1–64 letters, numbers, spaces, `.`, `_` or `-`) |

**Optional flags**

| Flag | What it does |
|------|--------------|
| `-extra-routes "all"` | Route all traffic through the tunnel, not only the networks detected on this machine |
| `-upstream-proxy host:port` | Reach the relay through your corporate proxy |
| `-env <label>` | Run a separate tunnel per environment, e.g. `uat` or `dev` |
| `-verbose` | Log every proxied request |
| `-api-key-file <path>` | Read the API key from a file instead of the command line |

Run the binary with `-h` to see every flag.

**Step 3 — Check the tunnel is up**

On connect, the client prints a summary of the tunnel (name, environment, owner, relay and routes). The tunnel then appears under **Active tunnels** on the Tunnel Proxies page, where you can pick it when starting a device or desktop browser session.

**Windows**

On Windows, run the `.exe` directly from PowerShell or Command Prompt — no chmod needed:

```powershell
.\pcloudy-proxy-tunnel-windows-amd64.exe -relay tunnel-relay-prod.pcloudy.com:443 -email "<your-email>" -api-key "<your-api-key>" -cloud-url "https://<your-subdomain>.pcloudy.com" -tunnel-name "<tunnel-name>"
```

Press `Ctrl+C` to stop the tunnel.

---

## Support

For issues or questions, contact the pCloudy support team or refer to the [pCloudy documentation](https://www.pcloudy.com/docs).
