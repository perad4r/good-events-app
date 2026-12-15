# API: mở rộng `GET /api/settings` trả thêm link mạng xã hội

## Bối cảnh

App có màn **Hỗ trợ** (nút Nhắn tin, Gọi điện và lưới Mạng xã hội gồm: Cộng đồng Sự Kiện Tốt, Facebook, Zalo, TikTok, YouTube, Instagram). App đọc dữ liệu từ `GET /api/settings`, gọi một lần lúc splash và lưu vào local storage.

Hiện endpoint này chỉ trả `hotline` và `zalo`, nên màn Hỗ trợ chỉ hiện được Zalo. Phần app đã làm xong; app **ẩn** mục nào có giá trị rỗng/không có key, nên backend chỉ cần trả thêm dữ liệu.

## Endpoint cần sửa

`GET /api/settings`
- Route: `routes/api/setting.php`
- Controller: `App\Http\Controllers\Api\Common\SettingController@getSettings`
- Không đổi auth, method hay route.

## Response hiện tại

```json
{
  "hotline": "1800 1234",
  "zalo": "https://zalo.me/sukientott",
  "notifications": { "partner": null, "customer": null }
}
```

## Response mong muốn (chỉ thêm key, giữ nguyên key cũ)

```json
{
  "hotline": "1800 1234",
  "zalo": "https://zalo.me/sukientott",
  "facebook": "https://www.facebook.com/sukientott",
  "facebook_group": "https://www.facebook.com/groups/...",
  "youtube": "https://www.youtube.com/sukientott",
  "tiktok": "https://www.tiktok.com/@sukientott",
  "instagram": "https://www.instagram.com/sukientott",
  "notifications": { "partner": null, "customer": null }
}
```

| Key mới | Lấy từ `AppSettings` | Ghi chú |
|---|---|---|
| `facebook` | `social_facebook` | đã có sẵn |
| `facebook_group` | `social_facebook_group` | đã có sẵn; đây là link của thẻ "Cộng đồng Sự Kiện Tốt". Seed hiện là `https://www.facebook.com/`, cần đổi sang link nhóm thật |
| `youtube` | `social_youtube` | đã có sẵn |
| `tiktok` | `social_tiktok` | đã có sẵn |
| `instagram` | `social_instagram` | **chưa có**, cần thêm mới (xem dưới) |

Gợi ý code trong `getSettings`:

```php
$settings = [
    'hotline' => $appSettings->contact_hotline,
    'zalo' => $appSettings->social_zalo,
    'facebook' => $appSettings->social_facebook,
    'facebook_group' => $appSettings->social_facebook_group,
    'youtube' => $appSettings->social_youtube,
    'tiktok' => $appSettings->social_tiktok,
    'instagram' => $appSettings->social_instagram,
    'notifications' => [ /* giữ nguyên */ ],
];
```

## Thêm trường Instagram (chưa có ở backend)

1. `app/Settings/AppSettings.php`: thêm `public ?string $social_instagram = null;`
2. Thêm settings migration mới trong `database/settings/`: `$this->migrator->add('app.social_instagram', null);`
3. `app/Filament/Admin/Pages/AppManager.php`: thêm `TextInput::make('social_instagram')` vào section socials. **Không** đặt `->required()`, để admin có thể để trống.
4. Thêm label `admin/setting.fields.socials.instagram` vào file lang (vi/en).
5. (Tuỳ chọn) cập nhật `AppSettingSeeder`.

## Quy ước dữ liệu

- Giá trị là **URL đầy đủ** (`https://...`). Nếu chưa cấu hình thì trả `null` hoặc `""`, app sẽ ẩn mục đó.
- `zalo`: app chấp nhận URL đầy đủ (`https://zalo.me/...`) hoặc chỉ số điện thoại/ID Zalo (tự ghép `https://zalo.me/{value}`). Nút **Nhắn tin** cũng dùng link Zalo này.
- `hotline`: chuỗi số điện thoại, có thể có dấu cách (`1800 1234`); app tự bỏ dấu cách khi gọi.

## Ghi chú

- Cache: nếu `getSettings` hoặc `AppSettings` có cache, nhớ xoá cache khi admin lưu cài đặt.
- App chỉ gọi endpoint này lúc mở app, nên thay đổi ở admin có hiệu lực sau lần mở app tiếp theo.
- Backward compatible: app cũ bỏ qua các key mới.

## Cách kiểm tra

1. `GET /api/settings` trả đủ 5 key mới với giá trị đã cấu hình.
2. Để trống `social_instagram` → key là `null`/`""`, app không hiện thẻ Instagram.
3. Mở app, vào Home → bấm banner **Hỗ Trợ**: các thẻ có link hiển thị và bấm mở đúng trang.
