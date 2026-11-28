# language-benchmarking

1부터 100,000,000까지의 합을 구하고 반복문의 경과 시간을 초 단위로 측정한다.

각 구현은 같은 방식으로 합을 구한다. 매 반복에서 현재 정수를 잔여 합에 더한다. 잔여 합이 1조 이상이면 1조를 빼고 완료 합에 1조를 더한다. 마지막에 두 값을 더하면 `5000000050000000`이 된다. 이 누적 방식은 반복문이 단순한 상수 합계로 치환되는 것을 피하기 위해 사용한다.

## 빌드와 측정

PowerShell에서 프로젝트 루트의 스크립트를 실행한다. 빌드는 도구 설치와 소스 준비 및 컴파일을 수행한다. 모든 이미지가 준비되면 컨테이너를 한 번에 하나씩 실행해 측정하고, 합계와 시간을 검증한 다음 `result/`와 [벤치마크 결과 표](./docs/index.html)를 갱신한다. 보고서 생성에는 Node.js가 필요하다.

```powershell
.\build-docker.ps1  # 런타임 이미지 준비
.\run-docker.ps1    # 준비된 이미지로 새로 측정
```

스크립트는 `wslc`가 설치돼 있으면 이를 사용하고, 그 외에는 `docker`를 사용한다. 명령을 직접 고르려면 `-Engine docker` 또는 `-Engine wslc`를 지정한다.

개별 구현은 Dockerfile의 스테이지 이름으로 빌드한 뒤 실행할 수 있다. 다음 명령은 Julia 측정 결과를 표준 출력에 표시한다.

```bash
docker build --file dockerfile --target julia -t language-benchmarking:julia .
docker run --rm language-benchmarking:julia
```

![결과](./resource/clip20230106_1322_51_228.png)  

# docker run -it -v $(pwd)/kotlin:/kotlin --rm zenika/kotlin bash

docker build -t sample1 -f dockerfile1 .
docker run -it --rm sample1 bash
docker run -it -v $pwd/kotlin:/kotlin --rm sample1 bash

javac -d bin app.java && jar -cvmf manifest.txt aa.jar -C bin . && java -jar aa.jar


docker cp sources.list language-benchmarking:/etc/apt/sources.list
