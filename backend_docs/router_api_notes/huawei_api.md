# Huawei Router API Notes

## Authentication Flow
1. GET `/api/webserver/SesTokInfo` → Get SessionID + Token
2. POST `/api/system/user_login` with XML body + Token header
3. Save SessionID cookie and refresh Token for subsequent requests

## Key Endpoints
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/webserver/SesTokInfo` | GET | Get session & CSRF token |
| `/api/system/user_login` | POST | Admin login |
| `/api/monitoring/status` | GET | Router status |
| `/api/wlan/host-list` | GET | Connected devices |
| `/api/wlan/basic-settings` | GET/POST | WiFi SSID/channel |
| `/api/wlan/security-settings` | POST | WiFi password/encryption |
| `/api/wlan/mac-filter` | GET/POST | MAC filtering |
| `/api/device/control` | POST | Reboot router |

## Headers Required
- `__RequestVerificationToken`: CSRF token from SesTokInfo
- `Cookie`: SessionID from SesTokInfo
- `Content-Type`: application/x-www-form-urlencoded

## Password Encoding
- Huawei uses Base64 encoded password in login XML
- Some models use SHA256 + Base64

## XML Request Format
```xml
<?xml version="1.0" encoding="UTF-8"?>
<request>
  <Username>admin</Username>
  <Password>BASE64_ENCODED</Password>
  <password_type>4</password_type>
</request>
```

## Common Issues
- Token expires every ~5 minutes
- Must refresh token before each critical request
- Some firmwares limit concurrent sessions to 1
