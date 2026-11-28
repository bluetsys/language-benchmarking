# language-benchmarking

1부터 100,000,000까지의 합을 구하고 반복문의 경과 시간을 초 단위로 측정한다.

각 구현은 같은 방식으로 합을 구한다. 매 반복에서 현재 정수를 잔여 합에 더한다. 잔여 합이 1조 이상이면 1조를 빼고 완료 합에 1조를 더한다. 마지막에 두 값을 더하면 `5000000050000000`이 된다. 이 누적 방식은 반복문이 단순한 상수 합계로 치환되는 것을 피하기 위해 사용한다.

## 빌드 docker
``` bash
docker build -t language-benchmarking .
```

[벤치마크 결과 표](./docs/index.html)


## 실행 docker
``` bash
docker run -it --name language-benchmarking --rm language-benchmarking bash
```

## docker에서 실행한 결과를 호스트로 복사
``` bash
docker cp language-benchmarking:/app/. ./result/
```

## 결과 파일 만들기
``` bash
node report/meage.js
```

![결과](./resource/clip20230106_1322_51_228.png)  

# docker run -it -v $(pwd)/kotlin:/kotlin --rm zenika/kotlin bash

docker build -t sample1 -f dockerfile1 .
docker run -it --rm sample1 bash
docker run -it -v $pwd/kotlin:/kotlin --rm sample1 bash

javac -d bin app.java && jar -cvmf manifest.txt aa.jar -C bin . && java -jar aa.jar


docker cp sources.list language-benchmarking:/etc/apt/sources.list
