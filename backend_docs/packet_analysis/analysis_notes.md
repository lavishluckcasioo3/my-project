# Packet Analysis Notes

## Tools Used
- Wireshark (HTTP traffic capture)
- Browser DevTools (Network tab)

## Authentication Patterns
1. **Form-based** (FiberHome, Tenda, ZTE) - POST with URL-encoded form
2. **Token-based** (Huawei) - CSRF token + XML
3. **JSON API** (TP-Link modern) - RESTful JSON with stok token
4. **Basic Auth** (TP-Link older) - HTTP Basic Auth header

## Response Formats
- Huawei: XML
- TP-Link: JSON
- FiberHome: HTML (requires parsing)
- Tenda: JSON
- ZTE: HTML/Custom

## Session Timeouts
- Huawei: ~5 minutes
- TP-Link: ~10 minutes
- FiberHome: ~5 minutes
- Tenda: ~15 minutes
- ZTE: ~5 minutes
