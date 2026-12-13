<p align="center">
  <a href="https://github.com/SurfacePHP/surface"><img src="docs/banner.svg" alt="SurfacePHP Network" width="100%"></a>
</p>

<p align="center"><strong>Check the active connection before starting a transfer.</strong></p>

<p align="center">
  <a href="https://packagist.org/packages/surfacephp/network"><img alt="Packagist downloads" src="https://img.shields.io/packagist/dt/surfacephp/network?style=flat-square&amp;logo=packagist"></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#usage">Usage</a> ·
  <a href="src/Network.php">PHP API</a> ·
  <a href="https://github.com/SurfacePHP/surface/blob/main/docs/plugins.md">Plugin guide</a> ·
  <a href="LICENSE">MIT</a> ·
  <a href="#sponsors">Sponsors</a>
</p>

## Installation

```sh
composer require surfacephp/network
```

Rebuild your app. [Platform support](https://github.com/SurfacePHP/surface/blob/main/docs/plugin-platforms.md)

## Usage

On Android, check whether the system has validated internet access:

```php
use Surface\Network\Network;

Network::status()->then(function (array $status): void {
    echo $status['validated'] ? 'Internet available' : 'Not verified';
});
```

<details>
<summary>API notes and limitations</summary>

Returns a `Surface\NativeRequest` resolving to `connected` (active network capabilities available), `internet` (network advertises Internet capability), `validated` (Android validated Internet connectivity), `metered` (boolean or `null` when no active network), and `transports` (array of known transport names). This is a snapshot, not a guarantee that an endpoint is reachable. Requires the normal `android.permission.ACCESS_NETWORK_STATE` permission declared by the plugin.

</details>

## Sponsors

**Fully funded by [Layeron](https://layeron.dev).** · [Open Collective](https://opencollective.com/surfacephp) · [Become a sponsor](https://github.com/SurfacePHP/surface#sponsors)
