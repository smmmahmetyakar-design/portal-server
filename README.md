# portal-server

UMH ofis sunucusunun giriş sayfası: `http://umhserver` (port 80).
Bütün araçlar kart olarak, canlı durumla; rehber bağlantıları ve kısa komutlar.

- `site/index.html` — sayfa. Araç eklemek için içindeki `GRUPLAR` listesine bir satır ekle.
- `site/umhserver_rehber.xlsx` — portaldan indirilen Excel rehber.
- `guncelle.sh` — GitHub'dan çeker; `portal` container'ı (nginx:alpine) `site/` klasörünü yayınlar.

## Sunucuda

```bash
cd /srv/apps/portal && bash guncelle.sh
```
