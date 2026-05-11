# Router Endpoints Map

## Supported Routers & Their Endpoints

### Huawei (HG8245H, HG8546M, EchoLife)
- Login: `/api/system/user_login`
- Token: `/api/webserver/SesTokInfo`
- Devices: `/api/wlan/host-list`
- WiFi: `/api/wlan/basic-settings`
- Security: `/api/wlan/security-settings`
- MAC Filter: `/api/wlan/mac-filter`
- Reboot: `/api/device/control`

### TP-Link (Archer, TL-WR series)
- Login: `/cgi-bin/luci/api/xlogin`
- Data: `/stok={token}/ds`
- Status: `/cgi-bin/luci/admin/status`
- Reboot: `/cgi-bin/luci/admin/reboot`

### FiberHome (AN5506, HG6245D)
- Login: `/login.cgi`
- Status: `/status.cgi`
- Devices: `/arp_table.cgi`
- WiFi: `/wireless_settings.cgi`

### Tenda (AC series, F series)
- Login: `/login/Auth`
- Status: `/goform/GetRouterStatus`
- Devices: `/goform/GetOnlineList`
- WiFi: `/goform/WifiBasicSet`
- Block: `/goform/SetBlackList`

### ZTE (ZXHN H108N, H298N)
- Login: `/webFactor`
- Status: `/getinfo.gch`
- Devices: `/net_wlan_client_assoc_table.gch`
- WiFi: `/net_wlan_basic_settings.gch`

### PTCL (Mostly FiberHome/ZTE based)
- Same as FiberHome or ZTE depending on model
- Default gateway: 192.168.1.1 or 192.168.10.1

## Default Credentials
| Brand | Username | Password |
|-------|----------|----------|
| Huawei | admin | admin |
| TP-Link | admin | admin |
| FiberHome | admin | admin |
| Tenda | admin | admin |
| ZTE | admin | admin |
| PTCL | admin | admin |

## Common Ports
- HTTP: 80
- HTTPS: 443
- Alternative: 8080, 8443, 8888
