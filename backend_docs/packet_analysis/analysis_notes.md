# Packet Analysis Notes

## Tools Used
- Wireshark (HTTP traffic capture)
- Charles Proxy (MITM for HTTPS)
- Browser DevTools (Network tab)

## Analysis Process
1. Connect to router WiFi
2. Open router admin page in browser
3. Capture HTTP requests during login
4. Capture requests for each feature (devices, wifi, etc.)
5. Document request/response format
6. Identify authentication mechanism

## Key Findings

### Authentication Patterns
1. **Form-based** (FiberHome, Tenda, ZTE)
   - POST with URL-encoded form data
   - Session maintained via cookies

2. **Token-based** (Huawei)
   - CSRF token required per request
   - XML request/response format
   - Token refreshed periodically

3. **JSON API** (TP-Link modern)
   - RESTful-like JSON endpoints
   - stok token in URL path
   - All data via single endpoint with method parameter

4. **Basic Auth** (TP-Link older)
   - HTTP Basic Authentication header
   - Base64 encoded credentials
   - Cookie-based session

### Response Formats
- Huawei: XML
- TP-Link: JSON
- FiberHome: HTML (requires parsing)
- Tenda: JSON
- ZTE: HTML/Custom format

### Session Timeouts
- Huawei: ~5 minutes
- TP-Link: ~10 minutes
- FiberHome: ~5 minutes
- Tenda: ~15 minutes
- ZTE: ~5 minutes

## Security Notes
- All communications are HTTP (not HTTPS) on local network
- Some routers use self-signed HTTPS certificates
- Password encoding varies by firmware version
- Rate limiting may be present on login attempts
