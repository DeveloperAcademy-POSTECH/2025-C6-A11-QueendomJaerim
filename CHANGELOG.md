# Changelog

이 프로젝트의 중요한 변경 사항은 이 문서에 기록한다.

이 문서의 형식은 [Keep a Changelog](https://keepachangelog.com/en/1.1.0/)를 따르고,
이 프로젝트의 버저닝은 [Semantic Versioning](https://semver.org/spec/v2.0.0.html)를 기준으로 수행한다.

## [Unreleased]

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [1.3.0] - 2026-12-09

### Added

- 카메라 바구니에 촬영 비율 버튼 추가. 누를 때마다 4:3 → 16:9 → 1:1로 바뀌고 상단 비율 버튼과 함께 바뀐다

### Changed

- 16:9와 짧은 화면의 세로 가이드 툴을 새 시안 크기로 확대
- 16:9 비율에서 상태 안내 문구와 위쪽 레퍼런스를 바구니 줄 아래로 옮겨 위쪽 도구와 겹치지 않게 변경
- 촬영 비율(1:1·16:9)을 바꿔도 펜과 프레임이 그린 자리와 크기를 그대로 유지하도록 변경. 가이드를 4:3 영역 기준으로 그리고, 잘린 프레임은 만지면 프리뷰 안으로 들어오며, 펜 합성 저장도 같은 기준을 사용한다
- 촬영 비율을 바꾸면 작가·모델 화면의 프리뷰와 버튼이 부드럽게 바뀌도록 애니메이션 추가. 모델 화면은 전환 중 영상이 끊기지 않는다
- 연결 가능한 최소 앱 버전을 1.1.7에서 1.3.0으로 올림. 촬영 비율 신호를 모르는 1.3.0 미만 앱과는 연결되지 않고 업데이트 안내가 뜬다

### Deprecated

### Removed

### Fixed

- 가이드 툴의 버튼 사이나 여백을 누르면 뒤의 프리뷰에 초점이 잡히거나 펜 점이 찍히던 문제 수정

### Security

## [1.2.3] - 2026-11-15

### Added

- 기획자가 제공한 영어 번역 36개를 반영해 기기 연결·페어링 안내와 펜 가이드 저장 안내의 영어 지원 추가

### Changed

- `/qa` 확인용 빌드가 Archive 전에 앱 버전이 이미 심사에 제출됐는지 App Store Connect에서 확인하고, 제출됐으면 앱 버전의 마지막 자리를 올려 TestFlight에 올리도록 변경. 출시된 버전으로 올리다 Apple이 거부하던 문제를 막고, 실패 댓글에 실패 단계와 대처 안내를 추가했으며 성공 댓글에 앱 버전을 함께 표시한다. 배포 문서와 QA 이슈 템플릿도 새 규칙으로 정리

### Deprecated

### Removed

### Fixed

- `/qa` 워크플로의 커밋 제목과 에러 메시지에서 빌드 번호가 깨지는 문제 수정

### Security

## [1.2.2] - 2026-11-06

### Added

- 1:1·16:9 촬영 비율 추가. 상단 비율 버튼으로 4:3 → 16:9 → 1:1 순서로 바꾸면 프리뷰 영역이 그 비율로 바뀌고, 일반 사진과 Live Photo를 셔터를 누른 순간의 비율로 저장한다. `사진에 펜 가이드 함께 저장`으로 만든 합성본도 같은 비율과 위치로 저장한다. 작가가 바꾼 비율은 모델 화면과 모델이 받는 사진에도 반영되고, 연결 시작·역할 교환·재연결 때 두 기기가 같은 비율로 맞춰진다

### Changed

- 카메라 화면 배치를 새 디자인으로 변경. 프리뷰를 뒤에 깔고 상단 툴바와 하단 부품을 화면 가장자리에 고정하며, 16:9에서는 가이드 도구 모음을 프리뷰 안 세로 모음으로 표시하고 바구니 버튼을 상단 툴바 아래에 둔다. 짧은 화면에서도 버튼이 겹치지 않게 했다
- 새 기능에 쓰는 이벤트는 상대 앱 버전 확인을 통과한 뒤에만 보내도록 변경

### Deprecated

### Removed

### Fixed

- 앱을 처음 실행했을 때 Live Photo가 일반 사진으로 저장되고, LIVE를 나중에 켜면 소리가 녹음되지 않던 문제 수정
- 연속으로 Live Photo를 찍을 때 일부 영상이 실패하던 문제 수정. 앞 영상을 마무리하는 약 0.3~0.9초 동안 셔터를 잠그고, 그래도 영상이 실패하면 정지 사진을 일반 사진으로 저장한다
- Live Photo의 사진과 영상이 도착하는 순서와 관계없이 저장되도록 수정
- 여러 스레드가 동시에 기록할 때 로거가 크래시하던 문제 수정
- 두 번째 연결부터 상대 앱 버전 확인이 항상 통과 처리되던 문제 수정. 연결이 바뀔 때 확인 표시와 10초 알람을 함께 정리한다
- 재연결 중 `연결 취소하기`를 눌러도 연결 전 화면으로 돌아가지 않고 이전 화면에 머물던 문제 수정

### Security

## [1.2.1] - 2026-10-20

### Added

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [1.2.0] - 2026-10-16

### Added

- 확인용 빌드 워크플로 `/qa` 추가. `🧪 [QA]` 이슈에 `/qa` 코멘트를 달면 develop을 Archive해 TestFlight에 올린다. 버전은 올리지 않고 빌드 번호만 증가시키므로, 릴리즈 절차를 밟지 않고도 디자이너·PM에게 확인을 요청할 수 있다
- `🧪 [QA]` 이슈 템플릿 추가

### Changed

- 설정 화면의 `실험실` 섹션 레이블을 `촬영`으로 변경
- FAQ의 Instagram 문의 계정을 `@zzik.mg`로 변경하고 프로필 링크를 연결
- 연결 화면의 페어링 도움말과 역할별 페어링 가이드를 최신 디자인에 맞게 변경하고 이미지 플레이스홀더 제거

### Deprecated

### Removed

### Fixed

- 친구 연결 화면의 뒤로가기 버튼이 역할과 연결 시도를 초기화하고 역할 선택 화면으로 이동하도록 수정
- 친구 연결 화면에서 연결 완료 체크 표시의 우측 여백을 디자인과 동일한 28pt로 수정

### Security

## [1.1.12] - 2026-09-16

### Added

- 앱 업데이트 후 첫 실행 시 새 기능을 안내하는 릴리즈 노트 화면 추가
- CI 사전 검증 절차와 CD 작업 기준 문서 추가 (빌드 번호를 소모하지 않는 업로드 경로 검증 방법 포함)
- 역할 선택 화면 V2의 상태·레이아웃·전환·현지화 UI 단위 테스트 추가
- 친구 연결 화면 V2의 상태·콜백·레이아웃 UI 단위 테스트 추가

### Changed

- `actions/checkout`을 v7로 상향해 Node 20 deprecation 경고 제거
- 역할 선택 화면을 최신 Figma 디자인 기반 V2로 교체하고 기존 선택·전환 동작 유지
- 친구 연결 화면을 최신 Figma 디자인 기반 V2로 교체하고 페어링·연결 동작 유지

### Deprecated

### Removed

- 메인 앱 모듈의 친구 연결 화면 V2 UI 테스트 전용 진입점 제거

### Fixed

- `/testflight` 워크플로의 시작·성공·실패 댓글이 Checkout 이전에 저장소를 찾지 못해 실패하던 문제 수정
- `/testflight` Archive 실패 수정: fastlane 의존성 `multi_json` 선언, SwiftLint 플러그인 검증 건너뛰기, 빌드 설정 조회 타임아웃 상향, Archive 시점 서명을 export 단계로 이동, 러너 Xcode 선택 단계 추가
- 프로비저닝 프로파일을 Xcode 16 이후 경로에 설치하도록 수정

### Security

## [1.1.11] - 2026-09-01

### Added

- FAQ에 사진 서버에 보내지 않는다고 밝히는 내용 추가
- GitHub Actions와 Fastlane 기반 TestFlight 업로드 자동화 및 릴리즈 이슈의 `/testflight` 실행 명령 추가
- Wi-Fi Aware 페어링 기기의 발견 및 최근 연결 이력 저장 기능 추가

### Changed

- SwiftData 기반 `DeviceRepository` 구현을 `Network`와 동등한 `Repositories` 데이터 레이어로 분리하고 레이어 책임 및 의존성 가이드 추가
- 설정 화면의 펜 가이드 저장 옵션에 촬영자 설정 기준 안내 문구 추가
- 페어링 기기 목록을 신규 기기 우선, 이후 최근 연결 순으로 정렬

### Deprecated

### Removed

### Fixed

- 설정 - 실험실 패딩을 다자인에 맞게 수정

### Security

## [1.1.10] - 2026-07-28

### Added

- 셔터 이벤트에 이벤트 발행 시점의 주요 카메라 설정을 기록하는 Analytics 설정 컨텍스트 추가
- 설정 페이지에서 설정 변경 시 이전 값과 변경 값을 기록하는 `settings_changed` Analytics 이벤트 추가

### Changed

- 신규 설치 시 펜 가이드 함께 저장 설정의 기본값을 꺼짐으로 변경

### Deprecated

### Removed

### Fixed

### Security

## [1.1.9] - 2026-07-21

### Added

- 릴리즈 이슈 생성 스킬 사용법 문서 추가
### Changed

- 릴리즈 스킬을 워크플로우 실행 전 지정 양식의 이슈만 생성하도록 수정
### Deprecated

### Removed

### Fixed

### Security

## [1.1.8] - 2026-07-16

### Added

- 릴리즈 이슈와 `develop → main` PR 생성 스킬 추가
- 신규 GA 이벤트 추가 (`take_screenshot`, `take_video_capture`)
- 화면 전환 트래킹 인프라 구축 및 주요 뷰 적용 (인스턴스 기반 추적)
- 에이전트 작업 가이드 문서 추가
- Actor 격리와 `@MainActor` 적용 판단 가이드 추가
- Swift Modern Concurrency 우선 사용 가이드 추가
- 로깅과 공통 유틸 사용 가이드 추가
- 펜 가이드를 사진 저장 결과에 함께 합성하는 설정과 저장 기능 추가

### Changed

- 앱 호환 최소 버전 값을 xcconfig에서 관리하도록 변경
- 의견 보내기 URL을 xcconfig에서 관리하는 새 Google Forms 주소로 변경
- 에이전트 작업 정책을 토픽별 문서로 분리
- 펜 stroke 상태를 `GuidingStrokeRepository` 단일 출처로 재구성

### Deprecated

### Removed

### Fixed

### Security

## [1.1.7] - 2026-03-26

### Added

### Changed

### Deprecated

### Removed

### Fixed
- Frame concurrency 문제 해결

- 1.1.6 이후 MakeConnectionView에서 DeviceDiscoveryUI 이용한 기기 디스커버리
  안되는 이슈 발생
- 1.1.6 에서 연결 뷰 변경, 특히 NavigationStack 중첩으로 인한 사이드 이펙트로
  판단하나 정확한 원인 불명
- MainView 감싸는 NavigationStack의 위치를 조정하면 문제가 사라지는 것을 루크가
  발견하여 이렇게 일단 조치

### Security

## [1.1.6] - 2026-03-08

### Added

- 설정 페이지

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [1.1.5] - 2026-02-06

### Added

- WifiAware 미지원 기기 알럿 추가
- 연결 중 로딩 뷰를 누르면 연결을 중단하는 기능 추가

### Changed

- Transcoding 모듈의 버전을 명시 (1.0.1)
- 페어링 가이드 개편 (역할별로 최초 1회만 노출, 추가 페이지)

### Deprecated

### Removed

### Fixed

- 카메라뷰 썸네일 동기화 이슈 수정

### Security

## [1.1.4] - 2026-01-08

### Added

### Changed

- Dynamic Type을 일시적으로 지원하지 않음

### Deprecated

### Removed

### Fixed

- 재연결 상태에서 상단 바에서 연결 종료하기 버튼을 눌러도 재연결이 중단되지 않던 문제 수정

### Security

## [1.1.3] - 2025-12-29

### Added

- 역할 선택 시, 텍스트 레이블도 선택 가능하도록 구현

### Changed

- 사진 화질 개선

### Deprecated


### Removed


### Fixed
- 역할 바꾸기 시 펜 가이드라인 초기화 오류 수정

### Security


## [1.1.2] (2025-11-25)

### Added

- 재연결 관련 누락된 영어 번역 추가

### Changed

- 연결 및 페어링 가이딩 동영상 수정

### Deprecated


### Removed


### Fixed

- 가끔 iPhone에서 iPad용으로 조정된 뷰가 노출되는 문제
- 모델로 연결을 시작한 뒤, 작가로 역할을 바꿨을 때 촬영된 이미지를 전송하지 못하는 문제

### Security


## [1.1.1] (2025-11-25)

### Changed

- 일부 영문 번역 수정
- v1.1.0 QA 반영


### Fixed

- 모델 역할 선택 후 메인 화면으로 돌아오면 검은 화면이 출력되는 문제
- 연결 후 포토스 버튼 탭시 가이딩 툴 초기화 이슈 수정
- 같은 배율일때 자동으로 렌즈 전환되는 이슈 수정


## [1.1.0] (2025-11-21)

### Added

- 연결 후 버전 체크
- 라이브 포토로 설정하고 촬영시 시각적 표현 제공
- 역할 바꾸기 토스트 추가
- 연결 종료 토스트 추가
- 전면 촬영 시 모델 기기에서 스트리밍 플레이어를 좌우반전
- Version2 토스트 새롭게 추가 및 수정
- 레퍼런스 토스트 연결 상태 일때 조건 추가
- 저장된 프레임을 표시하는 FrameDisplayView 추가
- 영어 번역 추가
- 연결 가능한 최소 버전 설정 v1.1.0

### Changed

- 가이드 툴 정책 개편에 따른 상태 수정
- 개편된 가이드 툴에 따른 다른 기능과의 상호작용 변경
- 가이드 툴 레이어 중 프레임 레이어를 제일 위로 올림
- 사이드 서브 툴바 비활성화 이이콘 변경
- 레퍼런스 삭제 전 확인 얼럿 표시
- 권한 요청 스트링 더 짧게 변경
- 일반펜의 Undo 이력 조건 수정
- 레퍼런스 확대 상태에 따른 가이딩툴 초기화
- 프레임 2.0 기능 및 디자인 구현


### Removed
- 프레임 수정 시작 및 종료를 알려주는 frameInteracting 네트워크 이벤트 삭제

### Fixed

- 다른 상황에서 발생한 에러가 나중에 연결하기 뷰에서 Alert로 노출되는 문제 해결
- 레퍼런스 확대된 상태에서 모서리 위치 이동 금지
- 펜 가이드를 그릴때 Stroke가 번쩍이는 문제 해결
- 초기화 상태에서 레퍼런스 토스트가 노출되는 문제 해결
- 매직펜이 그려지는 상태에서 생성시간을 기준으로 사라지는 문제 해결
- 레퍼런스를 빠르게 탭하여 삭제 버튼이 노출되는 문제 해결
- 기기 연결하기 뷰에서, 연결 중 역할 바꾸기 버튼을 누르면 컨트롤이 사라지는 문제
- 펜툴 해제시 stroke 쓰레기통 비우기

## [1.0.2] (2025-11-18)

### Changed

- CameraView, ConnectionView를 iPad로 띄우면 레이아웃이 망가지는 문제

## [1.0.1] (2025-11-15)

### Changed

- 카메라, 마이크, 사진 보관함 요청 문구 수정

## [1.0.0] (2025-11-14)

### Added

- 타이포그라피 시스템 업데이트
- 페어링 및 연결 하이파이 디자인 적용
- 가이딩 관련 토스트 추가
- 따봉 버튼 기능 추가
- 레퍼런스에 애니메이션 추가
- 매직펜에 사라지는 애니메이션 추가
- Wi-Fi 기능이 꺼져있을 때 연결 뷰에서 사용자에게 얼럿을 노출

### Changed

- 가이딩 토글 버튼에 따른 비활성화 상태 변경
- Appearance를 Dark로 고정
- 디자인 세부 조정 (카메라 뷰, 재연결 뷰, 프레임 가이딩)
- `LocalEvent.browserStopped(let error)` / `LocalEvent.listenerStopped(let error)`에 대한 대응 방식 변경

### Removed

- "페어링이 왜 필요해요?" 레이블 숨김처리 (디자인 작업 완료 후 작업 예정)

### Fixed

- 연속 사진 촬영시 사진 저장 안되는 이슈 수정
- `v0.3.3`에서 에셋 이미지 일부 누락되었던 문제 수정
- `v0.3.3`에서의 디자인 QA 카메라, Photos 부분 수정
- 재연결시 이전 커넥션을 잘 정리하지 않았던 문제 수정
- 특정 디바이스에 연결 중인 상태에서 다른 디바이스 연결 버튼이 잘 작동하지 않았던 문제 수정


## [0.3.3] (2025-11-07)

### Added

- CameraView에서 화면이 꺼지지 않도록 수정

### Changed

- 화질 조정 관련 패러미터 수정
- 스프리밍 Unstable 판정이 조금 더 어렵게 수정

## [0.3.2] (2025-11-06)

### Fixed

- PreviewPlayerView 패딩으로 인해 모델 뷰 레이아웃이 깨지는 문제

## [0.3.1] (2025-11-06)

### Fixed

- PreviewPlayerView 주변 패딩 제거

## [0.3.0] (2025-11-06)

### Added

- 커스텀 로거 구현
- 앱 실행시 본인의 최근 이미지 썸네일로 설정
- 펜 수정 툴바(전체삭제, 실행 취소) 노출 및 활성화 조건 추가
- 매직펜 하이파이 디자인 추가(블러효과)
- 권한 거부에 따른 UI 추가
- 하드웨어 버튼을 통한 촬영
- 프레임 비율 조정 시, 프레임 내 그리드와 디밍 효과 추가
- 양방향 프레임의 수정 점유권에 따른 하이파이 구현
- 정상적으로 상대가 연결을 종료했을 때 오버레이 표시

### Changed

- 작가 2차 하이파이 구현
- 포토 디테일 뷰 하이 파이
- Encoder에서 2초마다 한 번 키프레임을 전송하도록 설정 수정
- 가이딩 선택 및 노출 조건 추가
- 펜과 매직펜 구분 프로퍼티 추가
- 화면 내 레퍼런스 위치 및 배치 수정
- 원본 이미지의 비율을 고려하여 레퍼런스 크기 조절
- 재연결 뷰 하이파이 디자인 적용
- 손가락 위치를 기준으로 핀치 제스처 작동
- Target에서 iPad, Mac 제외
- Orientation을 Portrait로 고정

### Removed

- FrameDisplayView
- Frame의 Color 프로퍼티
- NetworkStateModalView 제거하고, 시스템 기본 UI인 Menu로 대체

### Fixed

- 연결이 오래 지속되어 유실되었을 때, 작가만 재연결이 시도하고 모델은 재연결을 시도하지 않는 문제 해결
- PhotosPickerView에서 썸네일 이미지를 레퍼런스 이미지로 선택하면 정방형 이미지가 로드되던 문제
- PhotosPickerView와 PhotoDetailView 체크박스 상태 동기화 이슈 해결
- 레퍼런스 삭제시 PhotoPicker 초기화가 안된 문제 해결
-  프레임의 동시 수정 관련된 문제 해결
- SampleBufferDisplayView에서 매번 화질 관련 지표를 리셋하여 적응형 화질 매커니즘이 동작하지 않았던 문제

## [0.2.0] 테스트 플라이트 마일스톤 (2025-11-01)

### Added

- 프레임의 크기와 비율 변경 기능
- 스와이프를 이용한 사진 탐색 기능
- 갤러리에 있는 사진 확대/축소 제스처들 추가
- 펜과 매직펜 관련 이벤트(등록,업데이트,삭제) 송수신
- 역할 서로 바꾸기
- 가이드 숨김 기능 
- 커스텀 폰트 및 색상
- 기본 컴포넌트
- 상태 토스트

### Changed

- 펜 가이드라인 상대위치 반영 추가
- 프레임 비율과 크기 변경 네트워크 이벤트 추가
- 작가와 모델의 펜과 매직펜 구분 추가
- 생상자에게만 펜과 매직펜 수정 권한 부여 추가
- 연결 취소/유실 + 역할 바꾸기 시 가이딩(펜, 프레임, 레퍼런스) 초기화 추가
- 상단 툴바 디자인 적용
- 앱 아이콘 변경
- 디스플레이 네임 "찍자"로 변경
- 디스플레이 네임 "ZZikZZa"로 변경
- 이미지 비율에 따라 레퍼런스 크기 조절
- 작가 모델 1차 하이파이

### Fixed

- 카메라 전/후면 전환 후 라이브 포토 이슈 수정

## [0.1.0]

### Added

- 라이브 포토 재생 기능
- 핀치를 이용한 카메라 프리뷰 줌인, 줌아웃 기능
- 커넥션 헬스 체크
- Graceful Disconnection
- 레퍼런스의 이동 기능
- 사라지는 펜 기능
- 연결 유실 시 재연결

### Changed

- 카메라 프리뷰 스트리밍에 HEVC 코덱 적용
- 카메라 세팅 관련 로컬 저장 적용

### Fixed

- 접근 권한 거부에 따른 앱 크래시 나는 이슈 수정
- HEVC 코덱 적용 이후, 작가 재연결시 가끔 스트리밍이 안되었던 문제


## [0.0.1]

### Added

- 기본 프로젝트 구조
- 카메라 기본 기능 및 프리뷰 
- 네트워크 레이어
- 카메라 촬영에 설정할 수 있는 기능들
- 카메라 프리뷰 스트리밍
- 현재 네트워크 상태 모달
- 촬영한 사진 모델에게 전송
- 스트리밍 품질에 Very Low 단계 추가
- 포토 피커 및 촬영한 사진 확인할 수 있는 기능 추가
- 레퍼런스 기능
- 펜 가이드라인 작성
- 라이브 포토 모델에게 전송
- 프레임 가이드라인 작성
- 영어 로케일 추가
- 레퍼런스 이미지 관련 이벤트 (등록, 제거) 송수신
- 기기 회전 방향에 따른 이미지 저장
- 프레임 관련 이벤트 (등록, 업데이트, 제거) 송수신

### Changed

- 스트리밍 시작 화질 .high -> .medium
- .veryLow 화질 품질 조정
- 프레임 딜레이 판정 기준 1/8초 -> 1/3초로 완화
- 전송 FPS 고정 (30 frames / 1 second)
- 현재 프레임 화질을 표시하는 디버그용 오버레이 추가

### Fixed

- 연결이 끊겼는데도 카메라 프리뷰 캡쳐가 중단되지 않았던 문제
- Wi-Fi Aware 연결 후, 라이브 포토 촬영 시 앱이 크래시되는 문제
- 레퍼런스 삭제 후 재등록에 관한 상태 초기화 문제

[Unreleased]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.3.0...HEAD
[1.3.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.2.3...v1.3.0
[1.2.3]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.2.2...v1.2.3
[1.2.2]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.2.1...v1.2.2
[1.2.1]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.2.0...v1.2.1
[1.2.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.12...v1.2.0
[1.1.12]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.11...v1.1.12
[1.1.11]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.10...v1.1.11
[1.1.10]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.9...v1.1.10
[1.1.9]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.8...v1.1.9
[1.1.8]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.7...v1.1.8
[1.1.7]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.6...v1.1.7
[1.1.6]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.5...v1.1.6
[1.1.5]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.4...v1.1.5
[1.1.4]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.3...v1.1.4
[1.1.3]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.2...v1.1.3
[1.1.2]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.1...v1.1.2
[1.1.1]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.1.0...v1.1.1
[1.1.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.0.2...v1.1.0
[1.0.2]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.0.1...v1.0.2
[1.0.1]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v1.0.0...v1.0.1
[1.0.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.3.3...v1.0.0
[0.3.3]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.3.2...v0.3.3
[0.3.2]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.3.1...v0.3.2
[0.3.1]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.2.0...v0.3.0
[0.2.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.1.0...v0.2.0
[0.1.0]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/compare/v0.0.1...v0.1.0
[0.0.1]: https://github.com/DeveloperAcademy-POSTECH/2025-C6-A11-QueendomJaerim/releases/tag/v0.0.1
