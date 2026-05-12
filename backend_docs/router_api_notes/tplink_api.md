# TP-Link Router API Notes

## Authentication Flow
1. POST `/cgi-bin/luci/api/xlogin` with JSON body
2. Receive `stok` token in response
3. All subsequent requests use `/stok=TOKEN/ds` path

## Key Endpoints
| Endpoint | Method | Description |
|----------|--------|-------------|
| `/cgi-bin/luci/api/xlogin` | POST | Admin login |
| `/stok=TOKEN/ds` | POST | General data endpoint |
| `/cgi-bin/luci/admin/reboot` | POST | Reboot router |

## JSON Request Format
```json
{
  "method": "get/set/add/delete/do",
  "wireless": {
    "table": "wireless",
    "para": { "ssid": "NewSSID" }
  }
}
```

## Password Encoding
- Base64(`username:password`) format
- Some models use RSA encryption

## Data Tables
- `wireless` - WiFi settings
- `host_info` - Connected devices
- `blocked_list` - Blocked MAC addresses

## Common Issues
- stok token expires after ~10 minutes
- Some models use different port (8080)
