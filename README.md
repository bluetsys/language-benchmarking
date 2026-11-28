# Language Benchmarking

1부터 100,000,000까지의 합을 계산하는 데 걸리는 시간을 언어와 런타임별로 비교합니다. 각 구현은 같은 누적 로직을 사용하며, 합계가 `5000000050000000`인지 검증합니다.

## 결과 보기

[결과 페이지](./docs/index.html)를 브라우저에서 열면 경과 시간이 짧은 순으로 정렬된 표와 로그 눈금 차트가 나란히 표시됩니다. 표의 행을 클릭하거나 메뉴에서 언어를 선택하면 해당 언어를 기준으로 다른 구현의 속도 배수를 확인할 수 있습니다.

| 기준 언어를 선택한 결과 표 | 언어별 경과 시간 차트 |
| --- | --- |
| [![C#을 기준으로 비교한 결과 표](./resource/image001.png)](./resource/image001.png) | [![로그 눈금으로 표시한 언어별 경과 시간 차트](./resource/image002.png)](./resource/image002.png) |

이미지는 예시 화면입니다. 결과 페이지는 `docs/meage.js`에 저장된 측정값을 표시합니다.

## 실행 준비

- PowerShell과 Node.js가 필요합니다. Node.js는 결과 보고서를 생성할 때 사용합니다.
- Linux 컨테이너를 빌드하고 실행할 수 있는 환경이 필요합니다. 전체 테스트는 NASM과 Zig 빌드 설정을 포함하므로 Linux x86-64(`linux/amd64`) 기준으로 구성되어 있습니다.
- 프로젝트 루트에서 아래 명령을 실행합니다. 빌드와 측정에는 같은 컨테이너 CLI와 이미지 저장소를 사용합니다.

## WSL Containers에서 실행

Windows의 WSL에 포함된 `wslc`를 사용합니다. 명령을 찾을 수 없으면 `wsl --version`으로 버전을 확인하고 필요하면 `wsl --update`로 업데이트합니다. [Microsoft WSL Containers 문서](https://learn.microsoft.com/en-us/windows/wsl/wsl-container)

```powershell
.\build-docker.ps1 -Engine wslc
.\run-docker.ps1 -Engine wslc
```

## Docker에서 실행

Docker Desktop을 사용하는 경우 Linux 컨테이너 모드에서 엔진을 실행합니다. `docker info`로 CLI가 엔진에 연결되는지 확인한 뒤 다음 명령을 실행합니다. [Docker 빌드 문서](https://docs.docker.com/reference/cli/docker/image/build/) · [Docker 컨테이너 실행 문서](https://docs.docker.com/reference/cli/docker/container/run/)

```powershell
.\build-docker.ps1 -Engine docker
.\run-docker.ps1 -Engine docker
```

`-Engine`을 생략하면 스크립트는 `wslc`가 명령 경로에 있을 때 이를 선택하고, 그 외에는 `docker`를 사용합니다.

## Podman 등 다른 컨테이너 CLI로 변경

현재 스크립트의 `-Engine`은 `docker`와 `wslc`를 받습니다. Podman을 사용하려면 `build-docker.ps1`과 `run-docker.ps1`의 매개변수 선언을 둘 다 다음과 같이 바꿉니다.

```powershell
[ValidateSet('docker', 'wslc', 'podman')]
```

Podman이 실행 가능한 상태에서 엔진을 지정합니다. Podman은 스크립트에서 사용하는 `build --file … --target …`과 `run --rm --pull never …` 옵션을 지원합니다. [Podman 빌드 문서](https://docs.podman.io/en/stable/markdown/podman-build.1.html) · [Podman 실행 문서](https://docs.podman.io/en/stable/markdown/podman-run.1.html)

```powershell
.\build-docker.ps1 -Engine podman
.\run-docker.ps1 -Engine podman
```

다른 CLI도 같은 방식으로 이름을 등록할 수 있습니다. 옵션 이름이 다르면 `build-docker.ps1`의 `build` 호출과 `run-docker.ps1`의 `run` 호출을 해당 CLI에 맞게 변경합니다. 빌드는 Dockerfile의 이름 있는 스테이지를 선택하고, 실행은 같은 태그의 로컬 이미지를 사용해 벤치마크 출력과 종료 코드를 스크립트에 전달해야 합니다.

Podman 절차는 CLI 옵션을 기준으로 작성했으며, 이 프로젝트의 전체 실행은 WSL Containers에서 확인했습니다.

## 셸 스크립트로 실행

Linux나 WSL 셸에서는 같은 작업을 `sh`로 실행할 수 있습니다. 기본 엔진은 `docker`이며, 다른 CLI를 사용하려면 첫 번째 인자로 지정합니다.

```sh
sh ./build-docker.sh
sh ./run-docker.sh

# Podman 사용
sh ./build-docker.sh podman
sh ./run-docker.sh podman
```

WSL 셸에서 Windows의 `wslc.exe`를 사용하려면 Windows 드라이브에 있는 프로젝트 폴더에서 `sh ./build-docker.sh wslc.exe`와 `sh ./run-docker.sh wslc.exe`를 실행합니다.

## 다시 측정하기

`build-docker.ps1`은 Dockerfile의 벤치마크 스테이지별로 이미지를 만들고, 변경되지 않은 빌드 단계는 엔진의 캐시를 재사용할 수 있습니다. 이미지가 준비된 상태에서 시간만 다시 재려면 같은 엔진으로 `run-docker.ps1`만 실행합니다. 이 스크립트는 컨테이너를 한 번에 하나씩 실행하고, 모든 측정값을 검증한 뒤 결과 파일을 갱신합니다.

Julia 하나만 Docker에서 실행하는 예시는 다음과 같습니다. 결과는 터미널에 출력됩니다.

```powershell
docker build --file dockerfile --target julia -t language-benchmarking:julia .
docker run --rm --pull never language-benchmarking:julia
```

| 경로 | 내용 |
| --- | --- |
| `result/*.txt` | 구현별 출력. 구분선, 언어 이름, 합계, 경과 시간(초) 순으로 저장합니다. |
| `report/results.js` | 텍스트 결과를 합친 JavaScript 데이터입니다. |
| `docs/meage.js` | 결과 페이지가 읽는 JavaScript 데이터입니다. |

기존 텍스트 결과로 보고서만 다시 만들려면 `node ./report/meage.js`를 실행합니다.

## 측정 기준

각 반복에서 현재 정수를 잔여 합에 더합니다. 잔여 합이 1조 이상이면 1조를 빼고 같은 값을 완료 합에 더합니다. 반복이 끝나면 두 합계를 더합니다. 이 방식은 컴파일러가 반복 전체를 상수 합계로 치환하는 것을 피하기 위해 사용합니다.

프로그램이 합산 작업 전후에 시간을 재므로 이미지 빌드나 컨테이너 시작 시간은 표에 포함되지 않습니다. 결과는 이 합산 작업에 대한 측정값이며, CPU와 컨테이너 환경, 컴파일러 및 런타임 설정에 따라 달라질 수 있습니다.
