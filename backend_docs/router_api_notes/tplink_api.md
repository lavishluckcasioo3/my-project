# TP-Link Router API Notes

## Authentication Flow
1. POST `/cgi-bin/luci/api/xlogin` with JSON body
2. Receive `stok` token in response
3. All subsequent requests use `/stok=TOKEN/ds` path prefix

## Key Endpoints
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/cgi-bin/luci/api/xlogin` | POST | Admin login |
| `/stok=TOKEN/ds` | POST | General data endpoint |
| `/cgi-bin/luci/admin/status` | GET | Router status |
| `/cgi-bin/luci/admin/reboot` | POST | Reboot router |

## JSON Request Format
```json
{
  "method": "get/set/add/delete/do",
  "wireless": {
    "table": "wireless",
    "para": {
      "ssid": "NewSSID"
    }
  }
}
```

## Password Encoding
- TP-Link uses Base64(`username:password`) format
- Some models use RSA encryption for password

## Data Tables
- `wireless` - WiFi settings
- `host_info` - Connected devices list
- `blocked_list` - Blocked MAC addresses
- `filter_mode` - Access control settings

## Older Models (Basic Auth)
- Use HTTP Basic Auth header
- Cookie: `Authorization=Basic BASE64`
- No stok token system

## Common Issues
- stok token expires after ~10 minutes of inactivity
- Some models use different port (8080)
- HTTPS may use self-signed certificates
