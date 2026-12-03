# SurfacePHP Network

Optional Android plugin (`surfacephp/network`, MIT).

```php
use Surface\Network\Network;

Network::status()->then(fn (array $status) => null);
```

Returns a `Surface\NativeRequest` resolving to `connected` (active network capabilities available), `internet` (network advertises Internet capability), `validated` (Android validated Internet connectivity), `metered` (boolean or `null` when no active network), and `transports` (array of known transport names). This is a snapshot, not a guarantee that an endpoint is reachable. Requires the normal `android.permission.ACCESS_NETWORK_STATE` permission declared by the plugin.
