# Interview Practice

Ứng dụng Flutter giúp lập trình viên **luyện phỏng vấn kỹ thuật** theo ngôn ngữ, framework và vị trí (Mobile, Front-end, Back-end, Tester). Nội dung câu hỏi đóng gói sẵn trong app (chạy offline). Đăng nhập là tuỳ chọn và dùng để đồng bộ tiến độ lên Firebase. Kiếm tiền bằng gói Premium (RevenueCat) và quảng cáo AdMob cho gói miễn phí.

- **Nền tảng:** Android (ưu tiên), iOS
- **Giao diện:** chỉ dark mode, song ngữ Tiếng Việt / English
- **Nội dung:** 46 track (ngôn ngữ, framework, add-on), khoảng 4.300 câu hỏi, 4 level Fresher, Junior, Middle, Senior

---

## Mục lục

1. [Tính năng](#tính-năng)
2. [Công nghệ](#công-nghệ)
3. [Bắt đầu](#bắt-đầu)
4. [Lệnh thường dùng](#lệnh-thường-dùng)
5. [Cấu trúc thư mục](#cấu-trúc-thư-mục)
6. [Kiến trúc](#kiến-trúc)
7. [Sơ đồ dữ liệu](#sơ-đồ-dữ-liệu)
8. [Luồng chính](#luồng-chính)
9. [Premium và quảng cáo](#premium-và-quảng-cáo)
10. [Viết nội dung câu hỏi](#viết-nội-dung-câu-hỏi)
11. [Phát hành](#phát-hành)
12. [Quy ước code](#quy-ước-code)

---

## Tính năng

| Nhóm | Chi tiết |
|---|---|
| Khám phá | Thử thách hôm nay, lộ trình của bạn, công nghệ theo vị trí (thêm vào lộ trình hoặc làm thử 12 câu) |
| Lộ trình | Có sẵn theo vị trí (ví dụ Flutter + Dart + kiến thức chung), tự tạo nhiều ngôn ngữ, gắn thêm module add-on (Firebase, AWS, Redis, System Design…) |
| Luyện tập | Bộ đề theo level, ôn theo chủ đề, luyện nhanh 12 câu, thi thử có giờ |
| Phỏng vấn | **Phỏng vấn thử** 15 câu / 25 phút, **phỏng vấn đầy đủ** 30 câu / 45 phút theo level mục tiêu, tự chấm câu trình bày theo ý chính |
| Kết quả | Điểm theo chủ đề, đánh giá đạt hoặc chưa đạt level, chủ đề yếu cần ôn |
| Tiến bộ | Lịch sử phỏng vấn, biểu đồ điểm, gợi ý lên level sau 3 lần đạt liên tiếp |
| Ôn tập | Lặp lại ngắt quãng (1, 3, 7, 14, 30 ngày) dựa trên lịch sử trả lời |
| Nhắc nhở | Thông báo hằng ngày, chuỗi ngày học, đếm ngược tới ngày phỏng vấn |
| Tài khoản | Ẩn danh, liên kết Google hoặc Facebook, đồng bộ Firestore, xoá tài khoản có xác thực lại |
| Premium | Free 3 lượt/ngày; Premium 10 lượt/ngày, mở khoá Middle/Senior, ẩn quảng cáo; mua thêm lượt lẻ |

## Công nghệ

| Lĩnh vực | Thư viện |
|---|---|
| State | `flutter_bloc` (Cubit), `ValueNotifier` cho state cục bộ (không dùng `setState`) |
| DI | `get_it` + `injectable` |
| Điều hướng | `go_router` + typed routes (`@TypedGoRoute`) |
| Model | `freezed`, `json_serializable`, `equatable` (model cũ) |
| Lưu trữ | `hive_ce` (mỗi box lưu chuỗi JSON) |
| Đa ngôn ngữ | `i18n_extension` (`Strings.x.i18n`) |
| Kích thước | `sizer` (`.dsp`) |
| Firebase | Auth, Cloud Firestore, Analytics, Crashlytics, Hosting |
| Đăng nhập | `google_sign_in`, `flutter_facebook_auth` |
| Thanh toán | `purchases_flutter` (RevenueCat) |
| Quảng cáo | `google_mobile_ads` (kèm UMP consent) |
| Thông báo | `flutter_local_notifications`, `toastification` |
| iOS | Swift Package Manager (không dùng CocoaPods) |

## Bắt đầu

**Yêu cầu:** Flutter 3.50.x (Dart 3.14), Android Studio / Xcode, JDK 17.

```bash
flutter pub get
dart run build_runner build -d      # sinh *.g.dart, *.freezed.dart, DI, routes
flutter run
```

**Cấu hình bên ngoài:**

| File | Nội dung | Ghi chú |
|---|---|---|
| `android/app/google-services.json`, `ios/Runner/GoogleService-Info.plist` | Firebase | Thiếu file thì app vẫn chạy, chỉ tắt Firebase |
| `lib/core/constants/revenuecat_config.dart` | Public SDK key `goog_` / `appl_` | Không bao giờ để secret key `sk_` |
| `lib/core/constants/admob_config.dart` | Ad unit ID | Bản debug luôn dùng test ID của Google |
| `AndroidManifest.xml` / `Info.plist` | AdMob App ID | Hiện là ID mẫu, phải thay trước khi phát hành |
| `android/app/src/main/res/values/strings.xml` | Facebook App ID, client token | Không đưa App Secret vào app |
| `android/key.properties` + keystore | Ký bản release | Không commit; tạo bằng `tool/create_upload_keystore.sh` |

## Lệnh thường dùng

| Lệnh | Tác dụng |
|---|---|
| `make build-runner` | Sinh code, sort import, `dart fix` |
| `make format` | `dart analyze`, sort import, format `lib/` |
| `make pub-get` | `flutter clean` + `pub get` |
| `make generate-splash` / `make generate-icon` | Splash (Android 12+, iOS) / icon |
| `make index-all` | Sinh `index.dart` cho entities, screens, widgets, usecases |
| `dart run tool/validate_content.dart` | Kiểm tra toàn bộ nội dung câu hỏi |
| `flutter test` | Chạy test |
| `flutter build appbundle` | Build AAB để phát hành (đã bật R8) |
| `firebase deploy --only hosting` | Deploy trang chính sách và trang xoá tài khoản |

## Cấu trúc thư mục

```
lib/
├── core/                  # dùng chung: analytics, app (theme, i18n, application),
│                          # constants, injection, navigator, utils (widgets, sizer…)
├── features/
│   ├── ads/               # AdMob: banner, quảng cáo xen giữa
│   ├── app/               # widget gốc, cubit toàn app
│   ├── auth/              # Firebase Auth, Google/Facebook, xoá tài khoản
│   ├── catalog/           # Khám phá, lộ trình, chi tiết track/vị trí
│   ├── content/           # đọc và kiểm tra assets/content (catalog câu hỏi)
│   ├── practice/          # làm bài, chấm điểm, kết quả, ôn tập, phỏng vấn
│   ├── premium/           # RevenueCat, giới hạn lượt, paywall
│   ├── profile/           # onboarding, hồ sơ, cài đặt
│   ├── reminder/          # nhắc nhở hằng ngày
│   ├── sync/              # đồng bộ Firestore
│   └── theme/
└── gen/                   # flutter_gen (assets, fonts)

assets/content/            # tracks.json, positions.json, <track>/questions.json, sets.json
hosting/public/            # trang chính sách quyền riêng tư và xoá tài khoản
tool/                      # validate_content.dart, tạo keystore, in SHA
```

Mỗi feature chia 3 tầng:

```
features/<feature>/
├── data/          # datasources (Hive, Firebase, asset), models, repositories (impl)
├── domain/        # entities (+ enums/), repositories (interface), usecase
└── presentation/  # cubit (+ state), screens, widgets, extensions
```

## Kiến trúc

```mermaid
flowchart TB
  subgraph Presentation
    S[Screens / Widgets] --> C[Cubit]
  end
  subgraph Domain
    U[Use cases] --> RI[Repository interfaces]
    E[(Entities - freezed)]
  end
  subgraph Data
    RImpl[Repository impl] --> DS[Data sources]
  end
  C --> U
  RImpl -. implements .-> RI
  DS --> Hive[(Hive boxes)]
  DS --> Assets[(assets/content JSON)]
  DS --> FB[(Firebase Auth / Firestore)]
  DS --> RC[(RevenueCat)]
  DS --> Ads[(AdMob)]
  DI{{get_it + injectable}} -.-> C & U & RImpl
```

Quan hệ giữa các feature:

```mermaid
flowchart LR
  content[content<br/>ContentCatalog] --> catalog
  content --> practice
  practice --> catalog
  premium -->|PracticeGate| practice
  ads -->|ShouldShowAds| premium
  auth --> sync
  sync -->|snapshot| practice & profile & catalog & premium
  reminder --> practice
  profile --> catalog
```

## Sơ đồ dữ liệu

### Nội dung câu hỏi (`assets/content`)

```mermaid
erDiagram
  TRACK ||--o{ TOPIC : has
  TRACK ||--o{ QUESTION : contains
  TRACK ||--o{ QUIZ_SET : owns
  QUIZ_SET }o--o{ QUESTION : "questionIds"
  TOPIC ||--o{ QUESTION : groups
  POSITION ||--o{ POSITION_OPTION : offers
  POSITION_OPTION }o--o{ TRACK : "trackIds / addons"

  TRACK {
    string id PK
    LocalizedText name
    int order
    bool isAvailable
    string category "mobile | frontend | backend | addon..."
    list languages "framework: ngôn ngữ dùng"
    string runtime "framework: runtime (vd nodejs)"
  }
  TOPIC {
    string id PK
    LocalizedText name
    list roles "vị trí áp dụng, rỗng = mọi vị trí"
  }
  QUESTION {
    string id PK "<track>.<topic>.<NNN>"
    int contentVersion
    string trackId FK
    string topicId FK
    enum level "fresher | junior | middle | senior"
    enum type "multipleChoice | findBug | outputPrediction | selfExplain"
    LocalizedText prompt
    CodeSnippet code
    list options
    string answerId
    list keyPoints "selfExplain"
    LocalizedText explanation
  }
  QUIZ_SET {
    string id PK
    string trackId FK
    LocalizedText title
    list questionIds
    int durationMinutes "null = không giới hạn"
    string accessPlanId "premium = cần Premium"
    bool isGenerated
  }
  POSITION {
    string id PK "mobile | frontend | backend | tester"
    list coreTrackIds
  }
  POSITION_OPTION {
    string id PK
    list trackIds
    map topics "track -> topic giữ lại"
    list addons "module gợi ý"
  }
```

Các set **sinh tự động** khi nạp catalog (`ContentCatalog.withTopicSets`), không viết trong `sets.json`:

| Id | Nội dung |
|---|---|
| `<track>.topic.<topic>.<level>` | Ôn theo chủ đề, mọi câu tới level đó |
| `<track>.pool` | Toàn bộ câu của track (ôn tập, luyện nhanh) |
| `<track>.mock_interview` | Pool phỏng vấn thử 15 câu (25 phút) |
| `<track>.full_interview` | Pool phỏng vấn đầy đủ 30 câu (45 phút); mọi set loại này dùng chung **một** list gồm toàn bộ câu hỏi |
| `position.<pos>.<option>.<level>` | Thi thử theo vị trí |

Set phỏng vấn luôn được mở kèm danh sách câu đã chọn (`onlyQuestionIds`); `startSession` từ chối mở set phỏng vấn nếu thiếu danh sách này.

### Lưu trên máy (Hive)

| Box | Nội dung |
|---|---|
| `profile` | Hồ sơ (`LearnerProfile`), cờ đã onboarding |
| `practice-sessions` | Bài đang làm dở (`PracticeSession`) |
| `practice-results` | Kết quả đã nộp (`SessionResult`), được cache trong bộ nhớ |
| `saved-tracks` | Track đã lưu |
| `user-roadmaps` | Lộ trình (`UserRoadmap`) và lộ trình đang chọn |
| `practice-usage` | Số lượt đã dùng trong ngày, lượt mua thêm |
| `reminder` | Cài đặt nhắc nhở |
| `auth-box`, `user-box` | Trạng thái đăng nhập, cài đặt chung (ngôn ngữ) |

### Firestore (khi đã liên kết tài khoản)

```mermaid
erDiagram
  USERS ||--o{ RESULTS : "users/{uid}/results/{sessionId}"
  USERS {
    string uid PK "Firebase Auth uid"
    map profile "LearnerProfile, không có avatar"
    list roadmaps "UserRoadmap[] + selected"
    list savedTrackIds
    int extraSessionsUsed
    timestamp updatedAt
  }
  RESULTS {
    string sessionId PK
    string setId
    string trackId
    list items "questionId, contentVersion, status, selected, correct"
    datetime startedAt
    datetime submittedAt
    bool timedOut
  }
```

Quy tắc bảo mật nằm trong `firestore.rules`: mỗi uid chỉ đọc và ghi được dữ liệu của chính mình, và các field được giới hạn trong danh sách cho phép.

## Luồng chính

### Làm bài và chấm điểm

```mermaid
sequenceDiagram
  actor L as Learner
  participant UI as PracticeScreen
  participant G as PracticeGate (premium)
  participant P as PracticeRepository
  participant H as Hive
  participant A as Ads
  participant Sync as LearnerSync

  L->>UI: Bắt đầu (set + câu đã chọn)
  UI->>G: check(setId)
  G-->>UI: ok / hết lượt / cần Premium
  UI->>P: startSession(setId, onlyQuestionIds)
  P->>H: lưu PracticeSession
  L->>UI: trả lời, tự chấm câu trình bày
  UI->>P: submit(sessionId)
  P->>H: lưu SessionResult
  P-->>Sync: changes
  Sync->>Sync: đẩy lên Firestore (nếu đã liên kết)
  UI->>A: ShowInterstitialAfterSession (mỗi 3 bài, gói free)
  UI-->>L: ResultScreen (điểm, chủ đề yếu, đạt hoặc chưa đạt level)
```

### Chọn câu cho bài phỏng vấn (`PickMockInterview`)

```mermaid
flowchart LR
  A[Câu của track/lộ trình] --> B{Premium?}
  B -- không --> B1[Bỏ Middle/Senior]
  B -- có --> C
  B1 --> C[Xếp ưu tiên:<br/>chưa làm → từng sai → tự chấm → đã đúng<br/>ngẫu nhiên trong từng nhóm]
  C --> D[Chia level:<br/>50% level mục tiêu, 25% dưới, 25% trên]
  D --> E[Xoay vòng chủ đề, khoảng 30% câu trình bày]
  E --> F[Xếp dễ → khó, câu trình bày cuối mỗi level]
```

### Đăng nhập, đồng bộ và xoá tài khoản

```mermaid
sequenceDiagram
  actor L as Learner
  participant Auth as AuthRepository
  participant Sync as LearnerSync
  participant FS as Firestore

  Note over Auth: Mỗi lần cài app có sẵn 1 tài khoản ẩn danh
  L->>Auth: Đăng nhập Google / Facebook
  Auth->>Auth: link vào tài khoản ẩn danh, hoặc đăng nhập tài khoản đã có
  Auth-->>Sync: user mới
  Sync->>FS: pull + merge với dữ liệu trên máy (hỏi giữ hay bỏ dữ liệu khách)
  Sync->>FS: push khi có thay đổi (debounce)

  L->>Auth: Xoá tài khoản
  Auth->>L: xác thực lại bằng Google / Facebook
  Sync->>FS: xoá users/{uid} và results
  Auth->>Auth: user.delete(), tạo tài khoản ẩn danh mới
  Note over L: Xoá dữ liệu trên máy, ảnh đại diện, reset Analytics
```

## Premium và quảng cáo

| | Free | Premium (tháng/năm) | Gói lượt lẻ |
|---|---|---|---|
| Lượt luyện/ngày | 3 | 10 | cộng thêm lượt |
| Middle / Senior | ✗ | ✓ | ✗ |
| Quảng cáo | Banner + xen giữa (tối đa 1 lần / 3 bài) | Không | Như gói đang dùng |

- Quyền lợi Premium nằm ở entitlement `premium` trên RevenueCat. Người dùng phải liên kết tài khoản trước khi mua.
- Quảng cáo chỉ hiện sau khi UMP consent cho phép. Bản release chỉ hiện quảng cáo khi đã điền ad unit ID thật.

## Viết nội dung câu hỏi

- Mỗi track nằm trong `assets/content/<track>/` gồm `questions.json` và `sets.json`. Track mới cần khai báo trong `tracks.json` và trong `flutter: assets:` của `pubspec.yaml`.
- Câu hỏi luôn có đủ 2 ngôn ngữ `{ "vi": …, "en": … }`; id theo dạng `<track>.<topic>.<NNN>`.
- Set chứa câu Middle/Senior phải có `"accessPlanId": "premium"`.
- Với câu trắc nghiệm: chia đều đáp án a/b/c/d, các phương án dài gần bằng nhau, đáp án đúng không thường xuyên là phương án dài nhất.
- Chạy `dart run tool/validate_content.dart` trước khi commit.

## Phát hành

1. **Keystore:** chạy `tool/create_upload_keystore.sh`, tự nhập mật khẩu. Script tạo `android/key.properties` (không commit) và in ra SHA để khai báo với Firebase/Google.
2. **Build:** `flutter build appbundle` (R8 + shrink resources đã bật).
3. **Play Console:** tạo app, đưa lên kênh internal testing; tạo sản phẩm trên Play và nối với RevenueCat.
4. **AdMob:** thay App ID mẫu và điền ad unit ID thật.
5. **Chính sách:** điền thông tin còn trống trong `hosting/public/*`, chạy `firebase deploy --only hosting`, rồi dán link vào Play Console:
   - `https://<project>.web.app/privacy/`
   - `https://<project>.web.app/delete-account/`

## Quy ước code

- Mỗi feature có đủ 3 tầng data/domain/presentation; state của feature dùng **Cubit**; state cục bộ của widget dùng `ValueNotifier` + `ValueListenableBuilder`, **không dùng `setState`**.
- Data class mới (entity, model, state, kết quả của usecase) dùng **freezed**. Enum đặt trong `domain/entities/enums/`, mỗi enum một file, có `apiValue` + `fromApiValue`.
- Mọi text hiển thị đi qua `Strings` + `vietnamese.dart` / `english.dart`, dùng `.i18n`.
- Màn hình mới khai báo `@TypedGoRoute` trong `app_router.dart` và thêm path vào `app_routes.dart`.
- Kích thước dùng `.dsp`. Thông báo ngắn dùng `AppToast.success / error / info`.
- Sau khi đổi constructor, model hoặc route, chạy `make build-runner`.
- Chỉ commit file mình sửa, và stage từng file thay vì `git add -A`.
