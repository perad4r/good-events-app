# Backend Request: Huỷ cuộc gọi đến khi bên gọi (A) bị tắt app / mất kết nối

> Tài liệu dành cho Backend agent. Mô tả vấn đề, hiện trạng phía app (Flutter), và các việc Backend cần làm.
> Ngày soạn: 2026-12-22. Phía app: repo `GoodEventApp` (Flutter, GetX).

---

## 0. Yêu cầu gốc (nguyên văn từ product owner)

> hiện tại app chưa có tính năng khi bên A gọi bên B mà bên A tắt máy thì bên B sẽ hủy thông báo cuộc gọi theo, bạn có thể scan context và lên kế hoạch cho tính năng này ở app và báo cho mình Backend cần gì ko

Diễn giải: khi A gọi B, nếu A **tắt app / kill app / mất kết nối** trước khi B nhấc máy, thì thông báo cuộc gọi đến trên máy B (chuông, CallKit, heads-up notification) phải **tự biến mất**, và cuộc gọi phải được đóng ở phía server.

---

## 1. Vấn đề cốt lõi

Khi A **force-kill app** (vuốt khỏi recents, hết pin, crash, mất mạng, force-stop):

- App A **không kịp** gọi `POST /calls/{id}/end` hay `/leave`. Mọi timer phía client (kể cả timer "lone participant 30s") chết cùng process.
- Backend không nhận được tín hiệu nào => call vẫn ở `status = ringing` => **không ai gửi `call_ended`** cho B => B đổ chuông cho tới khi hết timeout cục bộ.

**Kết luận: chỉ Backend mới phát hiện đáng tin cậy được A đã biến mất.** Client chỉ làm được best-effort (xem mục 6), không thay thế được.

Phía app **đã sẵn sàng nhận** `call_ended` (xem mục 3). Cái thiếu là Backend chủ động tạo ra sự kiện đó.

---

## 2. Hợp đồng API hiện tại (app đang dùng)

Đây là những gì app biết/đang gọi. Backend vui lòng xác nhận hoặc chỉnh lại nếu sai.

### Endpoint

| Method | Path | Ghi chú |
|---|---|---|
| POST | `/chat/threads/{threadId}/calls` | A tạo cuộc gọi. Body: `type` (`audio`), `invited_user_ids` |
| GET | `/chat/threads/{threadId}/calls/active` | Lấy call đang active/ringing của thread (app dùng để reconcile) |
| POST | `/calls/{callId}/join` | Trả `call` + `credentials` Agora. Cũng được dùng để renew token |
| POST | `/calls/{callId}/leave` | Rời cuộc gọi |
| POST | `/calls/{callId}/decline` | Từ chối |
| POST | `/calls/{callId}/end` | Initiator kết thúc |
| POST | `/push-devices` | Đăng ký thiết bị: `device_id`, `platform` (`ios`/`android`), `fcm_token`, `voip_token` (iOS) |
| DELETE | `/push-devices/{deviceId}` | Huỷ đăng ký khi logout |

App xử lý các status code `403 / 404 / 409` từ call endpoint như "call không còn khả dụng" (xoá state cục bộ, không báo lỗi). **Hãy giữ hành vi này**: gọi `end/leave/decline` trên call đã ended phải trả 404/409 chứ không 500.

### Model `call` (JSON app parse)

```json
{
  "id": "string",
  "thread_id": 123,
  "type": "audio | video",
  "status": "ringing | active | ended",
  "initiator": { "id": 1, "name": "...", "avatar": "..." },
  "invited_users": [{ "id": 2, "name": "...", "avatar": "...", "status": "pending | accepted | declined" }],
  "participants": [{ "id": 1, "name": "...", "avatar": "...", "joined_at": "ISO8601" }],
  "started_at": "ISO8601",
  "ended_at": "ISO8601",
  "expires_at": "ISO8601"
}
```

`credentials` (từ `join` / `create`): `app_id`, `channel`, `uid` (int), `token`, `expires_in`, `expires_at`.

> Lưu ý: app so sánh `initiator.id` với `credentials.uid` (`call_coordinator.dart:764`), tức là **đang giả định Agora `uid` == user id**. Backend xác nhận điều này đúng, vì nó quyết định cách map webhook Agora về user.

### Realtime (Pusher)

- Channel `private-thread.{threadId}`, event `CallUpdated`, payload `{ "call": <call model> }`.
- Khi `call.status == "ended"` app đóng cuộc gọi, tắt chuông, huỷ notification.

### Push (FCM data message)

`incoming_call` (hiện app đọc): `type`, `call_id`, `thread_id`, `initiator_name`.

`call_ended` (app **đã xử lý**): `type = "call_ended"`, `call_id`.

---

## 3. Hiện trạng phía app khi nhận `call_ended`

| Trạng thái B | Cơ chế | Kết quả |
|---|---|---|
| Android, app kill / background | `firebaseMessagingBackgroundHandler` nhận data `type=call_ended` -> `AndroidCallkitService.endCall(callId)` | Tắt CallKit/notification |
| Android, foreground | `FirebaseMessaging.onMessage` -> `handleCallEnded` | Tắt + cập nhật state |
| iOS (mọi trạng thái) | **VoIP push** `type=call_ended` -> `AppDelegate.didReceiveIncomingPushWith` -> `endCall(.remoteEnded)` | Tắt CallKit |
| Đang mở chat thread | Pusher `CallUpdated` `status=ended` | Đóng call UI |
| Không nhận được gì | Android CallKit tự timeout 60s | Chuông tắt sau 60s (chậm) |

=> Backend chỉ cần **phát đúng tín hiệu**, không cần app đổi hợp đồng cho trường hợp cơ bản.

---

## 4. Việc Backend cần làm

### 4.1 Tự phát hiện A mất kết nối (BẮT BUỘC)

Đề xuất **2 lớp**:

**Lớp 1 — Agora Notifications (NCS webhook)** *(khuyến nghị làm chính)*

- Bật Notifications trong Agora Console, cấu hình endpoint webhook của Backend, lấy secret để verify chữ ký (`Agora-Signature` HMAC). Trả HTTP 200 nhanh (< vài giây).
- Subscribe sự kiện channel: user rời channel (đặc biệt reason **timeout** — khi client bị kill, SDK không gửi leave, Agora tự báo rời sau ~10–20 giây) và channel bị huỷ.
- Map `channelName` -> `call`, `uid` -> user (xem giả định uid == user id ở mục 2).
- Logic khi nhận "user rời channel":
  - Nếu user là `initiator` **và** call còn `ringing` (chưa ai khác join) -> **end call**, `end_reason = caller_disconnected`.
  - Nếu call `active`: bỏ user khỏi `participants`; nếu còn **≤ 1** participant -> end call.
- **Idempotent**: webhook có thể trùng / đến sai thứ tự / đến muộn sau khi call đã ended. Không được lỗi, không được gửi `call_ended` lần 2.
- ⚠️ Mã event number và schema payload cụ thể: **đối chiếu tài liệu Agora NCS hiện hành**, phía app chưa kiểm chứng.

**Lớp 2 — TTL ringing (lưới an toàn, độc lập Agora)**

- Dùng `expires_at` (model đã có field này). Scheduler/job định kỳ (vd mỗi 5–10s) quét call `status = ringing` quá hạn (đề xuất **45–60s** tính từ lúc tạo) -> end với `end_reason = timeout` (hiển thị là cuộc gọi nhỡ).
- Lớp này đảm bảo call không bao giờ "treo ringing" kể cả khi webhook lỡ.

**Phương án thay thế nếu không dùng được Agora webhook:** heartbeat — app A gọi `POST /calls/{id}/heartbeat` mỗi ~10s khi đang ringing/connected; Backend end call nếu > 25–30s không có heartbeat. Cần Backend báo lại để app bổ sung. (Không khuyến nghị làm chính vì iOS background chỉ có `voip`, không có `audio` background mode nên timer có thể bị đình chỉ.)

### 4.2 Khi end call, gửi đủ 3 kênh

1. **Pusher** `CallUpdated` với `call.status = "ended"` (đã có).
2. **FCM** `call_ended` tới **mọi device** của các user còn `pending` (và mọi device khác của user đã nhận chuông):
   - Phải là **data-only message, KHÔNG có khối `notification`**. Nếu có khối `notification`, handler lúc app bị kill/background trên Android sẽ **không chạy** và chuông không tắt.
   - Android priority: `high`.
3. **VoIP push iOS** `call_ended` (APNs `apns-push-type: voip`, topic `<bundle_id>.voip`, priority 10) gửi tới `voip_token` của các device iOS liên quan.

Payload `call_ended` (đề xuất, backward-compatible — app hiện chỉ cần `type` + `call_id`):

```json
{
  "type": "call_ended",
  "call_id": "…",
  "thread_id": "…",
  "end_reason": "caller_cancelled | caller_disconnected | timeout | declined | answered_elsewhere | completed",
  "ended_at": "ISO8601"
}
```

- **`end_reason` là field mới** — app sẽ đọc để hiển thị "Cuộc gọi nhỡ" thay vì "Cuộc gọi đã kết thúc". Cũng nên có trong `call` model của `CallUpdated`/`active`.
- Giá trị của `thread_id`: gửi dạng string hoặc int đều được, nhưng **giữ nhất quán** với `incoming_call`.

### 4.3 Chống chuông muộn / call đã chết vẫn đổ chuông

- Đặt **TTL cho push `incoming_call`** bằng thời gian chuông: FCM `time_to_live` (~45–60s), APNs `apns-expiration`. Tránh trường hợp máy B offline rồi online lại và nhận `incoming_call` của cuộc gọi đã kết thúc từ lâu.
- **Thêm `expires_at` (ISO8601) vào payload `incoming_call`** để app tự bỏ qua nếu đã quá hạn.
- Race: `call_ended` có thể đến **trước** `incoming_call`. Phía app sẽ tự xử lý bằng danh sách call_id đã ended; Backend chỉ cần đảm bảo `call_id` nhất quán giữa 2 loại push.

### 4.4 Tin nhắn "cuộc gọi nhỡ" trong thread

App ghi nhận message loại `call` được **tạo bởi Backend** (app không tự tạo). Khi call kết thúc vì `caller_disconnected` / `timeout`, hãy tạo call-summary message tương tự các trường hợp end khác (kèm trạng thái nhỡ) để B thấy trong lịch sử chat.

### 4.5 Nice-to-have

- **Nhiều thiết bị**: khi B nhấc máy ở thiết bị 1, gửi `call_ended` với `end_reason = answered_elsewhere` cho các thiết bị còn lại của B để tắt chuông.
- Khi Backend tự end call, **dọn state participant** và, nếu cần, thu hồi/ngừng cấp token Agora mới cho call đó (`join` trên call ended trả 409).

---

## 5. Tiêu chí nghiệm thu (Backend)

1. A gọi B -> A force-kill app (vuốt khỏi recents) -> trong **≤ ~25s** B nhận `call_ended`, chuông/CallKit tắt, **ở cả Android (app killed) và iOS (app killed)**.
2. Call trong DB chuyển `ended`, `end_reason = caller_disconnected`, có `ended_at`; chỉ gửi **đúng 1** lần `call_ended` / device.
3. Webhook Agora gửi trùng hoặc sau khi call đã end -> không lỗi, không push lần 2.
4. A gọi B, không ai làm gì, Agora webhook không đến -> job TTL vẫn end call sau 45–60s (`end_reason = timeout`) và push `call_ended`.
5. `POST end/leave/decline/join` trên call đã ended trả 404/409 (không 500).
6. `call_ended` FCM là data-only, high priority; VoIP push iOS gửi được tới `voip_token`.
7. Có message "cuộc gọi nhỡ" trong thread cho 2 trường hợp trên.

---

## 6. Phía app sẽ làm (để Backend biết phối hợp)

Không cần Backend chờ; phần này app tự làm:

- **Phase 1**
  - iOS: xử lý `call_ended` khi không có CallKit call tương ứng — Apple yêu cầu **mọi VoIP push phải report CallKit**; hiện nhánh này gọi `completion()` mà không report, có thể bị hệ thống giảm/kill. Sẽ report-rồi-end ngay.
  - Lưu danh sách `call_id` đã ended (có hạn) để bỏ qua `incoming_call` đến muộn; dùng `expires_at` trong payload (khi Backend thêm) để quyết định thời lượng chuông thay cho hằng số 60s.
  - Đọc `end_reason` để hiện "Cuộc gọi nhỡ".
- **Phase 2 (tuỳ chọn, best-effort)**: Android `CallAudioForegroundService.onTaskRemoved` gọi native HTTP `end/leave` ngay khi A vuốt app, để B tắt chuông tức thì thay vì chờ ~10–20s của Agora. Không thay thế được Backend (force-stop, hết pin, mất mạng, crash vẫn không có callback; iOS không có callback đáng tin).

---

## 7. Cần Backend phản hồi

1. Agora `uid` có đúng là user id không?
2. Dùng được Agora NCS webhook không (project Agora đã bật chưa)? Nếu không -> chuyển sang heartbeat.
3. Ring timeout mong muốn là bao nhiêu giây (đề xuất 45–60s) và `expires_at` hiện đang tính thế nào?
4. Xác nhận `call_ended` FCM hiện đang gửi data-only hay có khối `notification`; iOS đang gửi qua VoIP push hay APNs thường.
5. Chốt tên field `end_reason` và tập giá trị ở mục 4.2.
