# Huawei Router API Notes

## Authentication Flow
1. GET `/api/webserver/SesTokInfo` -> Get SessionID + Token
2. POST `/api/system/user_login` with XML body + Token header
3. Save SessionID cookie and refresh Token

## Key Endpoints
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/webserver/SesTokInfo` | GET | Get session & CSRF token |
| `/api/system/user_login` | POST | Admin login |
| `/api/wlan/host-list` | GET | Connected devices |
| `/api/wlan/basic-settings` | GET/POST | WiFi SSID/channel |
| `/api/wlan/security-settings` | POST | WiFi password |
| `/api/wlan/mac-filter` | GET/POST | MAC filtering |
| `/api/device/control` | POST | Reboot router |

## Headers Required
- `__RequestVerificationToken`: CSRF token
- `Cookie`: SessionID
- `Content-Type`: application/x-www-form-urlencoded

## Password Encoding
- Base64 encoded password in login XML
- Some models use SHA256 + Base64

## Common Issues
- Token expires every ~5 minutes
- Must refresh token before critical requests
- Some firmwares limit concurrent sessions to 1
