# VPN Prod — Automation Project

## Project Info
- **App ID:** `com.unplugged.vpn`
- **Device:** UP Phone (UP01240500000004)
- **Maestro version:** 2.5.1
- **Test runner:** `run_all_batches.bat` (or individual `batch_XX_test_XX.bat`)
- **Total tests:** 29

## Test List
| # | File | Description |
|---|------|-------------|
| 01 | 01_vpn_app_launch_onboarding.yaml | App launch and onboarding first start |
| 02 | 03_vpn_am_disconnected_shows_basic.yaml | AM disconnected — Settings shows Basic |
| 03 | 04_vpn_am_basic_user_shows_basic.yaml | AM basic user — Settings shows Basic |
| 04 | 05_vpn_am_premium_user_shows_premium.yaml | AM premium user — Settings shows Premium |
| 05 | 09_vpn_reconnect_after_disconnect.yaml | Reconnect after disconnect |
| 06 | 10_vpn_network_stats_update.yaml | Network stats update while connected |
| 07 | 11_vpn_connection_timer_increments.yaml | Connection timer increments |
| 08 | 12_vpn_ip_location_shown.yaml | IP location shown when connected |
| 09 | 13_vpn_stats_zero_disconnected.yaml | Stats reset to zero when disconnected |
| 10 | 14_vpn_open_site_selection.yaml | Open site selection screen |
| 11 | 15_vpn_all_wireguard_servers.yaml | Select and connect all WireGuard servers |
| 12 | 16_vpn_all_openvpn_servers.yaml | Select and connect all OpenVPN servers |
| 13 | 17_vpn_all_liberty_mode_servers.yaml | Select and connect all Liberty Mode servers |
| 14 | 18_vpn_auto_select_site.yaml | Auto select site |
| 15 | 19_vpn_cancel_site_selection.yaml | Cancel site selection |
| 16 | 20_vpn_protocol_switch_clears_site.yaml | Protocol switch clears selected site |
| 17 | 21_vpn_site_selector_disabled_connected.yaml | Site selector disabled while connected |
| 18 | 22_vpn_change_site_then_reconnect.yaml | Change site then reconnect |
| 19 | 23_vpn_open_settings.yaml | Open settings panel |
| 20 | 24_vpn_version_in_settings.yaml | App version displayed in settings |
| 21 | 25_vpn_check_for_updates_up_to_date.yaml | Check for updates — up to date |
| 22 | 26_vpn_logout_cancel.yaml | Logout cancel flow |
| 23 | 27_vpn_logout_confirm.yaml | Logout confirm flow |
| 24 | 28_vpn_settings_support_flow.yaml | Settings support flow |
| 25 | 29_vpn_open_source_legals.yaml | Open source legals |
| 26 | 30_vpn_no_internet_main_screen.yaml | No internet — main screen |
| 27 | 31_vpn_no_internet_sites_screen.yaml | No internet — sites screen |
| 28 | 32_vpn_permission_denied.yaml | VPN permission denied |
| 29 | 33_vpn_check_for_updates_no_network.yaml | Check for updates — no network |

## Standard Patterns (applied to ALL tests)

### 1. App State Reset (start of every test)
```yaml
- pressKey: Home
- longPressOn: "VPN"
- waitForAnimationToEnd
- tapOn: "App Info"
- waitForAnimationToEnd
- tapOn: "Storage & cache"
- waitForAnimationToEnd
- tapOn: "CLEAR STORAGE"
- waitForAnimationToEnd
- tapOn: "DELETE"
- waitForAnimationToEnd
- pressKey: Back
- waitForAnimationToEnd
- stopApp: com.unplugged.vpn
- pressKey: Home
```

### 2. Onboarding (after launch, before any test action)
```yaml
- launchApp:
    appId: com.unplugged.vpn
- waitForAnimationToEnd
- assertVisible: "Welcome to Unplugged VPN"
- assertVisible: "Thank you for joining the Unplugged family, hope you enjoy our VPN Service."
- tapOn: "Get Started"
- waitForAnimationToEnd
- tapOn:
    text: "ALLOW"
    optional: true
- waitForAnimationToEnd
```

### 3. VPN Connect
```yaml
- tapOn:
    id: "com.unplugged.vpn:id/vpn_toggle_btn"
- waitForAnimationToEnd
- tapOn:
    text: "OK"
    optional: true
- waitForAnimationToEnd
- assertVisible: "Connected"
```

### 4. Notification Assertion (after every connect)
The heads-up banner is a system overlay — NOT in Maestro's accessibility tree.
Assert from the notification shade instead:
```yaml
- swipe:
    start: "540, 50"
    end: "540, 900"
    duration: 400
- waitForAnimationToEnd
- assertVisible: "VPN"
- pressKey: Back
- waitForAnimationToEnd
```
- Swipe must start at Y=50 (status bar center). Y=5 triggers home gesture on UP Phone.
- "VPN" is the static notification app-name element — always present when connected.
- Notification body text (location + stats) is fully dynamic — cannot be asserted exactly.
- `regex: true` is NOT supported in Maestro 2.5.1.

### 5. ALLOW permission dialog — always optional
```yaml
- tapOn:
    text: "ALLOW"
    optional: true
```
Permission dialog does not appear if already granted.

### 6. OK VPN dialog — always optional
```yaml
- tapOn:
    text: "OK"
    optional: true
```
Android VPN confirmation dialog does not always appear.

## Key Element IDs
| Element | Resource ID |
|---------|-------------|
| VPN toggle button | `com.unplugged.vpn:id/vpn_toggle_btn` |
| Settings icon | `com.unplugged.vpn:id/settings_iv` |
| Close settings | `com.unplugged.vpn:id/close_tv` |
| Subscription label | `com.unplugged.vpn:id/subscription_tv` |
| Selected site | `com.unplugged.vpn:id/selected_site_tv` |
| Download stats | `com.unplugged.vpn:id/stats_download_value` |
| Upload stats | `com.unplugged.vpn:id/stats_upload_value` |
| Connection timer | `com.unplugged.vpn:id/connection_time_tv` |
| Visible location | `com.unplugged.vpn:id/visible_location_tv` |

## Server-Connecting Tests (WireGuard / OpenVPN / Liberty Mode)

### Pattern for each server block
```yaml
- tapOn:
    id: "com.unplugged.vpn:id/vpn_site_wrapper"
- waitForAnimationToEnd
- tapOn:
    id: "com.unplugged.vpn:id/rb_reality"   # rb_wireguard / rb_openvpn / rb_reality
- waitForAnimationToEnd
- scrollUntilVisible:
    element:
      text: "Country, City"
    direction: DOWN
- tapOn: "Country, City"
- waitForAnimationToEnd
- tapOn:
    id: "com.unplugged.vpn:id/vpn_toggle_btn"   # ID only — never add text: qualifier
- waitForAnimationToEnd
- tapOn:
    text: "OK"
    optional: true
- waitForAnimationToEnd
- waitForAnimationToEnd
- waitForAnimationToEnd
- assertVisible: "Connected"
- assertVisible:
    id: "com.unplugged.vpn:id/visible_location_tv"
- swipe:
    start: "540, 50"
    end: "540, 900"
    duration: 400
- waitForAnimationToEnd
- assertVisible: "VPN"
- pressKey: Back
- waitForAnimationToEnd
- tapOn:
    id: "com.unplugged.vpn:id/vpn_toggle_btn"
- waitForAnimationToEnd
- assertVisible: "Disconnected"
```

Key rules:
- Toggle tap: **ID only** — never add `text: "Disconnected"` or `text: "Connected"` qualifier
- Notification: assert `"VPN"` only — never assert dynamic body text like `"Connected: Brazil, Sao Paulo"`
- Swipe: always `start: "540, 50"` — Y=10 or Y=5 triggers home gesture on UP Phone
- Liberty Mode needs 3× `waitForAnimationToEnd` after optional OK before asserting Connected (slower protocol)
- `timeout:` on `assertVisible` is NOT supported in Maestro 2.5.1

### Protocol radio button IDs
| Protocol | ID |
|----------|-----|
| WireGuard | `com.unplugged.vpn:id/rb_wireguard` |
| OpenVPN | `com.unplugged.vpn:id/rb_openvpn` |
| Liberty Mode | `com.unplugged.vpn:id/rb_reality` |

### Test files for server connection tests
- WireGuard: `7a` through `7e` (~5 servers each)
- OpenVPN: `8_vpn_all_openvpn_servers.yaml`
- Liberty Mode: `9a` through `9e` (~5 servers each)

### Login / Logout pattern (Account Manager)
Each server test starts with a logout-first + fresh login block:
```yaml
# Ensure logged out first (handles case where previous test failed mid-run)
- launchApp:
    appId: com.unplugged.account
- waitForAnimationToEnd
- swipe:
   direction: UP
- tapOn:
    text: "Logout"
    optional: true
- tapOn:
    text: "LOGOUT"
    optional: true
- waitForAnimationToEnd
- stopApp: com.unplugged.account
- pressKey: Home

# Login fresh
- launchApp:
    appId: com.unplugged.account
- waitForAnimationToEnd
- tapOn:
    text: "Login"
    optional: true
- waitForAnimationToEnd
- tapOn:
    id: "com.unplugged.account:id/username_input"
- inputText: "tstupl639"
- tapOn:
    id: "com.unplugged.account:id/password_input"
- inputText: "Lilach123!"
- hideKeyboard
- tapOn:
    id: "com.unplugged.account:id/login_btn"
- waitForAnimationToEnd
- tapOn:
    text: "NO THANKS"
    optional: true
- waitForAnimationToEnd
- stopApp: com.unplugged.account
- pressKey: Home
```

Note: `adb shell pm clear com.unplugged.account` does NOT reset login state — Android AccountManager credentials persist. The logout-first YAML block handles it instead.

### Batch file pattern for server tests
Each batch file must clear BOTH apps before running:
```bat
adb shell pm clear com.unplugged.vpn
adb shell pm clear com.unplugged.account
call maestro test "%YAML_FILE%"
```

## Known Device Behavior (UP Phone)
- No Safe Mode available — use `adb pm clear` for state isolation
- `clearState` Maestro command does NOT work — batch files use `adb shell pm clear com.unplugged.vpn` before each test
- ALLOW permission dialog rarely appears (already granted in most runs) — always mark optional
- OK VPN dialog rarely appears — always mark optional
- Swipe from Y=5 triggers home gesture — use Y=50 to open notification shade
- ADB connection can drop briefly when device establishes VPN — intermittent, retry the test
