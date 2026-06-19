# ⚙️ 설치 & 실행 가이드 (Setup & Run Guide)

> DrugRadar를 **처음부터 끝까지** 로컬에서 띄우는 방법입니다.
> 빠르게 보고 싶다면 아래 [⚡ 30초 요약](#-30초-요약-tldr)만 따라 해도 됩니다.
>
> _A complete, copy-paste setup guide. Jump to the [30-second TL;DR](#-30초-요약-tldr) if you're in a hurry._

---

## ⚡ 30초 요약 (TL;DR)

```bash
git clone https://github.com/Jinseok2419342/DrugRadar_BigDataProject.git
cd DrugRadar_BigDataProject

python -m venv venv                 # 가상환경 생성
# Windows:  .\venv\Scripts\Activate.ps1
# macOS/Linux:  source venv/bin/activate

pip install -r requirements.txt
streamlit run app.py                # → http://localhost:8501
```

LLM(Ollama/OpenAI)이 없어도 **규칙 기반 폴백**으로 모든 기능이 동작합니다. 데이터도
다운로드돼 있지 않으면 자동으로 **데모 샘플**로 대체되므로, 위 4줄이면 바로 실행됩니다.

### OpenAI API를 사용하고 싶은 경우 - `.env.example`을 `.env`로 복사하고 실제 키를 넣습니다(`.env`는 git에 커밋되지 않음).

<br>

---

## 0. 사전 준비물 (Prerequisites)

| 항목 | 권장 | 비고 |
|---|---|---|
| **Python** | 3.10 이상 | 로컬은 3.13, 배포(Streamlit Cloud)는 3.14에서 동작 확인 |
| **Git** | 최신 | 저장소 클론용 |
| **(선택) Ollama** | 최신 | 로컬·무료 LLM. 미설치 시 자동으로 OpenAI→규칙 기반으로 대체 |
| **(선택) OpenAI API Key** | — | LLM 백업용. 없으면 규칙 기반으로 대체 |

> 💡 **Ollama·OpenAI는 전부 선택 사항입니다.** 둘 다 없어도 앱은 완전히 동작합니다
> (LLM이 필요한 부분만 데이터 기반 규칙 답변으로 자동 전환됩니다).

---

## 1. 저장소 클론 (Clone)

```bash
git clone https://github.com/Jinseok2419342/DrugRadar_BigDataProject.git
cd DrugRadar_BigDataProject
```

> 이후 **모든 명령은 이 폴더(`DrugRadar_BigDataProject/`) 안에서** 실행합니다.
> (`app.py`, `requirements.txt`가 보이는 위치입니다.)

---

## 2. 가상환경 생성 & 활성화 (Virtual environment)

시스템 파이썬과 의존성이 섞이지 않도록 프로젝트 전용 가상환경을 만듭니다.
이 저장소는 가상환경 폴더(`venv/`)를 git에서 제외(`.gitignore`)하므로 마음껏 만들어도 됩니다.

### Windows (PowerShell)

```powershell
python -m venv venv
# 실행 정책 때문에 활성화가 막히면(최초 1회만):
# Set-ExecutionPolicy -Scope Process RemoteSigned
.\venv\Scripts\Activate.ps1
```

### Windows (cmd)

```bat
python -m venv venv
venv\Scripts\activate.bat
```

### macOS / Linux (bash/zsh)

```bash
python3 -m venv venv
source venv/bin/activate
```

활성화되면 프롬프트 앞에 `(venv)`가 표시됩니다. 종료는 `deactivate`.

> 📌 이 프로젝트는 원래 수업의 다른 과제들과 한 폴더에 묶여 있던 것을 분리한 **독립 저장소**입니다.
> 예전 안내문에 나오는 상위 폴더 공용 가상환경(`..\venv`)은 더 이상 필요 없고, 위처럼
> **프로젝트 안에 `venv/`** 를 만드는 방식을 권장합니다.

---

## 3. 의존성 설치 (Install dependencies)

```bash
pip install -r requirements.txt
```

설치되는 핵심 패키지: `streamlit`, `pandas`, `numpy`, `scikit-learn`, `plotly`,
`matplotlib`, `seaborn`, `kagglehub`, `ollama`, `openai`, `python-dotenv`,
`pillow`, `jupyterlab`, `pytest`. (전체 목록·버전은 [`requirements.txt`](requirements.txt))

---

## 4. 앱 실행 (Run the dashboard)

```bash
streamlit run app.py
```

브라우저가 자동으로 `http://localhost:8501` 을 엽니다. 사이드바에서 5개 페이지
(EDA · 시각화 · 모델 서비스 · 데이터 조회 · AI 챗봇)를 오갈 수 있습니다.

### Windows 편의 스크립트 (선택)

헤드리스 모드로 포트를 지정해 백그라운드 실행하려면:

```powershell
.\run_streamlit.ps1               # 기본 8501 포트
.\run_streamlit.ps1 -Port 8502    # 포트 지정
```

실행 로그는 `streamlit.run.log`에 기록됩니다. (이 스크립트는 프로젝트 내 `venv/` →
레거시 `..\venv` → 시스템 PATH 순으로 streamlit 실행 파일을 찾습니다.)

---

## 5. (선택) Jupyter 노트북 실행 (R&D notebook)

EDA·전처리·특성 엔지니어링 전 과정을 정리한 노트북이
[`notebooks/EDA_and_Preprocessing_Analysis.ipynb`](notebooks/EDA_and_Preprocessing_Analysis.ipynb)에 있습니다.
앱과 **완전히 동일한 `src/` 모듈**을 사용하므로 노트북과 앱의 결과가 일치합니다.

```bash
jupyter lab
# 또는 특정 노트북 바로 열기:
jupyter lab notebooks/EDA_and_Preprocessing_Analysis.ipynb
```

JupyterLab이 열리면 상단 메뉴 **Run → Run All Cells** 로 전체를 재현할 수 있습니다
(전체 데이터 적재·모델 비교 포함 약 1~2분). 커널은 위에서 만든 `venv` Python이어야
`src/` import가 됩니다.

---

## 6. (선택) LLM 백엔드 설정 (LLM backends)

모델 서비스 페이지와 AI 챗봇은 사이드바에서 답변 엔진을 고를 수 있습니다.
우선순위/폴백 로직은 [`src/llm_helper.py`](src/llm_helper.py)의 `route_chat()`에 있습니다.

```
로컬 Ollama (gemma3)  →  OpenAI (gpt-4o-mini, 키 있을 때)  →  규칙 기반 (항상 동작)
```

> 💡 **라이브 데모와의 차이 (왜 로컬 실행이 필요한가)** — 배포된 데모는 Streamlit Cloud에서 돌아가는데,
> 클라우드에는 로컬 전용 엔진인 **Ollama를 설치할 수 없어** OpenAI 키 하나에만 의존합니다. 그 키의 크레딧이
> 소진되면 데모의 LLM 답변은 규칙 기반으로 대체됩니다. **생성형 LLM(챗봇·심층 리포트)을 제대로 체험·테스트하려면
> 아래처럼 로컬에서 Ollama나 본인 OpenAI 키로 실행하세요.**

### 6-A. 로컬 Ollama (무료·오프라인, 권장)

1. [ollama.com](https://ollama.com)에서 Ollama를 설치합니다.
2. 모델을 받습니다(텍스트+비전 겸용):
   ```bash
   ollama pull gemma3
   ```
3. Ollama가 백그라운드에서 실행 중이면 앱이 자동으로 사용합니다.

### 6-B. OpenAI API (백업)

`.env.example`을 `.env`로 복사하고 실제 키를 넣습니다(`.env`는 git에 커밋되지 않음).

```powershell
# Windows
Copy-Item .env.example .env
```
```bash
# macOS / Linux
cp .env.example .env
```

그런 다음 `.env` 안의 값을 교체합니다:

```
OPENAI_API_KEY=sk-...실제키...
```

키 탐색 순서: `.streamlit/secrets.toml`의 `OPENAI_API_KEY` → `.env`/환경변수.

### 6-C. 오프라인 (규칙 기반)

아무것도 설정하지 않아도 됩니다. 사이드바에서 **오프라인(규칙 기반)** 을 고르거나,
Ollama/OpenAI 호출이 실패하면 리뷰 데이터 통계 기반 답변으로 **자동 대체**됩니다.

---

## 7. 데이터 준비 (Data)

앱은 아래 **4단계 순서**로 데이터를 찾으며, 네트워크가 없어도 절대 멈추지 않습니다.

1. `data/` 폴더의 로컬 CSV
2. 이미 받아둔 KaggleHub 캐시(`.kagglehub_cache/`) — 네트워크 없이 직접 읽음
3. KaggleHub 네트워크 다운로드 (최초 1회)
4. 내장 데모 샘플 (위가 모두 실패할 때)

로컬 CSV를 쓰려면 아래 파일명 중 하나로 `data/`에 넣으면 자동 인식됩니다:
`drugsComTrain_raw.csv`, `drugsComTest_raw.csv`, `drug_reviews.csv`,
`uci_drug_reviews.csv`, `kuc_drug_reviews.csv`.

> 데이터셋은 라이선스(비상업·재배포 제한)와 용량 때문에 저장소에 포함하지 않습니다.
> 출처: Kaggle [`jessicali9530/kuc-hackathon-winter-2018`](https://www.kaggle.com/datasets/jessicali9530/kuc-hackathon-winter-2018).
> 자세한 라이선스는 [README](README.md) 하단 "프로젝트 맥락" 섹션 참고.

---

## 8. 테스트 (Tests)

LLM 라우팅·폴백 로직 단위 테스트:

```bash
pytest -q
# 특정 파일만:
pytest tests/test_llm_routing.py -q
```

> 가상환경을 활성화하지 않았다면 `python -m pytest -q` 로 실행하세요
> (`src/` import에 venv가 필요합니다).

---

## 9. 문제 해결 (Troubleshooting)

| 증상 | 해결 |
|---|---|
| **계속 데모 샘플만 보임** | 실행 중인 Streamlit을 끄고 다시 실행. 그래도 같으면 앱 우측 상단 메뉴 → **Clear cache** 후 재실행 |
| **PowerShell 활성화가 막힘** | `Set-ExecutionPolicy -Scope Process RemoteSigned` 실행 후 다시 활성화 |
| **포트 8501 사용 중** | `streamlit run app.py --server.port 8502` 처럼 다른 포트 지정 |
| **`src` import 오류** | 가상환경 활성화 여부 확인. 미활성 시 `.\venv\Scripts\python.exe -m streamlit run app.py` |
| **Ollama 호출 실패** | `ollama pull gemma3` 로 모델이 받아져 있는지, Ollama 서비스가 켜져 있는지 확인 (실패해도 앱은 규칙 기반으로 계속 동작) |
| **KaggleHub 다운로드 실패** | 네트워크 문제일 수 있음. 앱은 캐시→데모로 자동 대체되므로 실행에는 지장 없음 |

---

문제가 계속되면 [README](README.md)의 기능 설명이나
[`docs/`](docs/) 폴더의 상세 문서를 참고하세요.
