<div align="center">

# 🩺 DrugRadar

### 환자 리뷰에서 **심각한 약물 부작용(ADE) 위험 신호**를 탐지하는 빅데이터 대시보드
**Detecting serious Adverse-Drug-Event risk signals from 215K real patient reviews**

UCI 약물 리뷰 **215,063건**을 분석해, 약물명·증상을 입력하면 위험도(%)를 예측하고
LLM이 근거 기반 상담까지 제공하는 Streamlit 멀티페이지 앱입니다.

<br>

[![▶ Live Demo](https://img.shields.io/badge/▶_Live_Demo-열기-FF4B4B?style=for-the-badge&logo=streamlit&logoColor=white)](https://bigdata-project-2026-kypjkymgmtjbceml5svv8g.streamlit.app/)

[![Python](https://img.shields.io/badge/Python-3.10+-3776AB?logo=python&logoColor=white)](https://www.python.org/)
[![Streamlit](https://img.shields.io/badge/Streamlit-multipage-FF4B4B?logo=streamlit&logoColor=white)](https://streamlit.io/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-RandomForest_+_HGB-F7931E?logo=scikitlearn&logoColor=white)](https://scikit-learn.org/)
[![LLM](https://img.shields.io/badge/LLM-Ollama_→_OpenAI_→_Rule--based-412991?logo=openai&logoColor=white)](#-2-회복탄력적-llm--3단-폴백-resilient-llm)
[![License](https://img.shields.io/badge/License-CC_BY--NC--SA_4.0-lightgrey)](#-라이선스--출처-license--credits)

<br>

<img src="docs/screenshots/eda.png" width="860" alt="DrugRadar EDA 대시보드 — 핵심 지표와 분포 그래프">

</div>

---

## 👀 한눈에 보기 (At a glance)

> **TL;DR (EN)** — DrugRadar turns 215K unlabeled patient drug reviews into an interactive
> risk-detection product: a transparent **weak-labeling** target, a **leakage-free**
> RandomForest classifier (honest **F1 0.90**, not a fake 0.996), a **3-tier fallback LLM**
> (Ollama → OpenAI → rule-based) that *never crashes*, a grounded chatbot, and a bonus
> multimodal pill-bottle reader — all sharing one notebook-proven `src/` core.

- 🎯 **무엇을** — 약물명 + 복용 후기/증상 텍스트를 넣으면 **"심각한 부작용 위험군"** 인지 위험도(%)로 예측
- 🧠 **어떻게** — 리뷰 원문 **TF-IDF + 비누수 수치 특성**으로 학습한 머신러닝 + 근거 기반 LLM 상담
- 🛟 **누구나 안전하게** — Ollama·OpenAI·데이터가 없어도 **규칙 기반/데모로 자동 대체**되어 항상 동작
- 🔬 **정직하게** — 흔한 함정인 **타깃 누수(target leakage)** 를 직접 찾아 제거 → 방어 가능한 성능 보고

> ⚠️ **라이브 데모의 LLM 동작 안내 (꼭 읽어주세요)**
>
> 라이브 데모는 **Streamlit Cloud**에서 실행됩니다. 클라우드에는 로컬 전용 엔진인 **Ollama를 설치할 수 없으므로**, 데모에서 LLM은 배포에 등록된 **OpenAI 키 하나로만** 작동합니다. 따라서 접속 시점에 따라 동작이 달라집니다:
>
> - 🟢 **크레딧이 남아 있을 때** — 챗봇과 모델 서비스의 심층 리포트가 **실제 LLM 답변**을 생성합니다.
> - 🟡 **OpenAI 크레딧이 소진됐을 때** — LLM 호출이 실패하면 **규칙 기반(리뷰 데이터 통계) 답변으로 자동 전환**됩니다. 앱은 멈추지 않지만, 이때 챗봇·리포트는 생성형 LLM이 아니라 데이터 기반 규칙 답변입니다. (클라우드에는 Ollama가 없어 OpenAI가 막히면 곧바로 규칙 기반으로 떨어집니다.)
> - ✅ **실제 LLM 기능을 직접 테스트하려면** — 저장소를 클론해 **로컬에서 실행**하고, 무료 **로컬 Ollama(`gemma3`)** 또는 **본인 OpenAI API 키**를 연결하세요. → [SETUP.md › 6. LLM 백엔드 설정](SETUP.md#6-선택-llm-백엔드-설정-llm-backends)
>
> 즉, 데모가 규칙 기반으로만 답하더라도 고장이 아니라 의도된 [**graceful degradation**](#-2-회복탄력적-llm--3단-폴백-resilient-llm)입니다. 생성형 LLM 품질은 로컬 실행으로 확인하시길 권장합니다.
> _(EN) The cloud demo can't run Ollama and relies on a single shared OpenAI key — once its credits are exhausted, LLM features gracefully fall back to rule-based answers. To experience the full generative LLM, run it locally with your own Ollama or OpenAI key (see [SETUP.md](SETUP.md))._

> 🩺 본 서비스의 예측은 **의학적 진단이 아니라 참고용 신호**입니다. 긴급 증상(호흡곤란·흉통·부종·자살사고·발작 등)은 즉시 의료기관에 상담하세요.

---

## 🖥️ 화면 둘러보기 (Quick Tour)

5개 페이지로 구성된 멀티페이지 대시보드입니다. _A 5-page Streamlit app._

| 1️⃣ EDA 대시보드 — *EDA Dashboard* | 2️⃣ 인사이트 시각화 — *Insight Visualization* |
|:---:|:---:|
| <img src="docs/screenshots/eda.png" alt="EDA 대시보드"> | <img src="docs/screenshots/visualization.png" alt="인사이트 시각화"> |
| 핵심 지표 + 결측/스키마 + 분포 그래프 + 특성 엔지니어링 탭 | 약물별 위험군 비율 Top20 · 평점 대비 위험 산점도 · IQR Box Plot |

| 3️⃣ 모델 서비스 — *Risk Prediction* | 4️⃣ 데이터 조회 — *Data Browser* |
|:---:|:---:|
| <img src="docs/screenshots/model_service.png" alt="모델 서비스"> | <img src="docs/screenshots/data_browser.png" alt="데이터 조회"> |
| 약물·증상 입력 → **위험도 % + AI 리포트** · 모델 비교 · 혼동행렬 | 키워드/약물 검색 · 컬럼 선택 · CSV 다운로드 |

| 5️⃣ AI 상담 챗봇 — *Grounded Chatbot* | ⭐ 보너스: 약통 이미지 인식 — *Multimodal* |
|:---:|:---:|
| <img src="docs/screenshots/chatbot.png" alt="AI 상담 챗봇"> | <img src="docs/screenshots/multimodal.png" alt="멀티모달 약통 인식"> |
| 선택 약물의 리뷰 통계·키워드에 **근거**해 부작용/주의사항 Q&A | 약통 사진 업로드 → 비전 LLM이 약물명 인식 (실패 시 파일명 매칭) |

<div align="center">

**👉 [지금 라이브 데모 열어보기 (Open the live demo)](https://bigdata-project-2026-kypjkymgmtjbceml5svv8g.streamlit.app/)**

</div>

---

## ✨ 핵심 특장점 (Key Features)

### 🧪 1. 정직한 머신러닝 — 타깃 누수를 직접 잡아내다 (Honest, leakage-free ML)

이 프로젝트의 가장 큰 차별점입니다. 원본 데이터에는 정답 ADE 라벨이 없어 **약한 라벨링**으로
target을 만드는데, 라벨을 *정의한* 컬럼을 그대로 학습에 넣으면 모델이 규칙을 암기해
**가짜 99.6% 정확도**가 나옵니다(타깃 누수). 이 함정을 상관분석으로 직접 발견하고
라벨 정의 컬럼을 학습에서 완전히 격리해, **방어 가능한 정직한 성능**으로 만들었습니다.

<table>
<tr>
<td width="50%" align="center">
<img src="eda_outputs/04_corr_heatmap.png" alt="상관 히트맵 — 누수 단서"><br>
<sub><b>① 단서 포착</b> — <code>severe_keyword_count</code>와 라벨의 상관 <b>0.64</b>.<br>라벨을 정의한 컬럼이라 누수 위험.</sub>
</td>
<td width="50%" align="center">
<img src="docs/screenshots/feature_importance.png" alt="누수 제거 후 특성 중요도"><br>
<sub><b>② 제거 후</b> — 모델이 <code>rating</code>·<code>hospital</code>·<code>er</code>·<code>swelling</code> 같은<br><b>진짜 위험 토큰</b>에 의존(규칙 암기 ❌).</sub>
</td>
</tr>
</table>

```
약한 라벨(target) = (심각 키워드 등장)  OR  (평점 ≤ 3  AND  증상 키워드 등장)   → 위험군 18.6%
학습 입력          = 리뷰 원문 TF-IDF(1~2gram·1,500차원)  +  비누수 수치 특성 10개
학습 제외(누수)    = severe_keyword_count · symptom_keyword_count · low_rating_flag
```

또한 **RandomForest(배포) / HistGradientBoosting(비교) / 단순 규칙(베이스라인)** 을 같은
검증셋에서 비교해, "ML이 단순 규칙을 실제로 이기는가"를 수치로 증명합니다 ([성능표](#-성능-performance)).

### 🤖 2. 회복탄력적 LLM — 3단 폴백 (Resilient LLM)

모든 LLM 호출은 단일 관문 `route_chat()`을 거치며, 각 단계가 실패하면 **조용히 다음 단계로
넘어가** 앱이 절대 죽지 않습니다. 이 폴백 체인은 **18개 단위 테스트**로 검증됩니다.

```mermaid
flowchart LR
    Q["사용자 질문 / 리뷰<br/>User input"] --> R{"route_chat()"}
    R -->|"1순위"| O["🖥️ 로컬 Ollama<br/>gemma3 · 무료·오프라인"]
    O -->|성공| ANS["✅ 답변"]
    O -->|"실패·미설치"| A["☁️ OpenAI<br/>gpt-4o-mini · 키 있을 때"]
    A -->|성공| ANS
    A -->|"실패·키 없음"| F["📊 규칙 기반<br/>리뷰 데이터 통계 · 항상 동작"]
    F --> ANS
```

### 💬 3. 근거 기반 챗봇 (Grounded Chatbot)

선택한 약물의 **리뷰 통계·부작용 키워드·대표 리뷰**를 컨텍스트로 주입해, 데이터에 근거한
답변만 하도록 설계했습니다. "데이터에 없으면 모른다"고 답하고, 긴급 증상은 의료기관 상담을 권합니다.

### 🖼️ 4. 멀티모달 보너스 — 약통 이미지 인식 (Decoupled Multimodal)

약통 사진을 올리면 비전 LLM(Ollama→OpenAI)이 약물명을 읽어 데이터셋과 매칭합니다.
**메인 파이프라인과 완전히 분리(decoupled)** 되어 있고, 비전 모델이 없으면 **파일명 기반
매칭**으로 자동 대체되므로 대시보드가 절대 깨지지 않습니다.

### 🧬 5. R&D ↔ Production 패리티 — 단일 진실 원천 (Single Source of Truth)

전처리·특성 엔지니어링 로직을 **Jupyter 노트북에서 정의·검증**하고, Streamlit 앱이
**동일한 `src/` 모듈을 그대로 재사용**합니다. 노트북과 앱의 데이터 형상·특성 값이 항상 일치합니다.

```mermaid
flowchart LR
    NB["📓 notebooks/<br/>R&D · 정의·검증"] --> CORE
    APP["🖥️ pages/ Streamlit<br/>Production · 실시간 서비스"] --> CORE
    CORE["⭐ src/ 공통 핵심 모듈<br/>load_drug_reviews → add_features → prepare_data"] --> OUT["동일한 shape · dtype · 특성값<br/>notebook ≡ app"]
```

### 🛟 6. 빅데이터 + 오프라인 우선 로딩 (Big data, offline-first)

215K행 데이터를 **로컬 CSV → KaggleHub 캐시 → 네트워크 다운로드 → 데모 샘플** 4단계로
적재해, 와이파이가 불안정해도 발표 시연이 멈추지 않습니다. 무거운 작업(로딩·특성 생성)은
**중앙 캐시 계층**에서 단 한 번만 실행되어 페이지 전환이 즉각적입니다.

---

## ⚙️ 동작 원리 (How It Works)

원본 7컬럼 → 정제 → 특성 13개 + TF-IDF → 약한 라벨 → **누수 격리** → 모델 → 서비스.

```mermaid
flowchart TB
    RAW["원본 7컬럼<br/>215,063 리뷰"] --> CLEAN["정제<br/>HTML 엔티티 복원 · 결측 보정"]
    CLEAN --> FEAT["특성 엔지니어링<br/>수치 13개 + 리뷰 TF-IDF"]
    FEAT --> LABEL["약한 라벨 build_target()<br/>severe OR (rating≤3 AND symptom)"]
    LABEL -. "라벨 정의 3개 제외<br/>🔒 타깃 누수 차단" .-> MODEL
    FEAT --> MODEL["RandomForest<br/>누수 제거 학습"]
    MODEL --> SVC["위험도 % + 규칙 리포트<br/>+ (선택) LLM 심층 리포트"]
```

### 📊 데이터가 말해준 것 (EDA highlights, 전체 215,063행)

| 평점은 J자형 — 만족/불만 양극단 | 위험군은 약 5건 중 1건 (18.7%) | 위험군이 갈수록 늘어나는 추세 |
|:---:|:---:|:---:|
| <img src="eda_outputs/01_rating_dist.png" alt="평점 J자형 분포"> | <img src="eda_outputs/03_label_balance.png" alt="라벨 균형 18.7%"> | <img src="eda_outputs/06_risk_trend.png" alt="월별 위험군 비율 추이"> |

- **평점 J자형** — 10점·1점 양극단에 집중(평균 6.99). 위험군 평점 중앙값 **2점** vs 안전군 **9점**으로 또렷이 분리.
- **불균형 데이터(위험군 18.6%)** — 그래서 Accuracy만이 아니라 **F1·Recall**을 함께 보고합니다.
- **약물 3,671종** — 분포가 제각각이라 "낮은 평점"을 **약물별 IQR 기준**으로 판정(`rating_iqr_low_outlier`).

### 🛠️ 원본 7컬럼에서 새로 만든 특성 (Feature Engineering)

<div align="center">
<img src="docs/screenshots/features_overview.png" width="780" alt="특성 엔지니어링 — 원본 컬럼에서 만든 특성과 누수 여부">
</div>

> 각 특성의 EDA 근거·계산식·누수 여부 전체 상세는 [`docs/특성_엔지니어링.md`](docs/특성_엔지니어링.md) 참고.

---

## 🏆 성능 (Performance)

40,000행 로딩 · 20,000 샘플 학습 · test 25% · **라벨 정의 특성 제외(누수 제거)** 기준:

| 모델 | Accuracy | Precision | Recall | F1 | ROC-AUC |
|---|:---:|:---:|:---:|:---:|:---:|
| **RandomForest** (배포) | 96.6% | 98.2% | 83.4% | **90.2%** | 0.983 |
| HistGradientBoosting (비교) | 99.0% | 100% | 94.9% | 97.4% | 0.988 |
| Baseline (rating ≤ 3 규칙) | 84.5% | 57.5% | 67.1% | 61.9% | — |

- ✅ 두 ML 모델 모두 **단순 규칙(F1 0.62)을 크게 능가** → 리뷰 텍스트에 실제 예측 신호가 있음을 증명.
- ✅ 배포 모델로 **RandomForest** 선택: 빠른 단건 추론 + `feature_importances_`로 **해석 가능**.
- ⚠️ 라벨 정의 특성(severe/symptom 키워드 수, low_rating_flag)을 포함하면 ~99.6%의 **무의미한 점수**가 나옵니다 — 그래서 학습에서 제외했습니다.

---

## 🧰 기술 스택 (Tech Stack)

| 영역 | 사용 기술 |
|---|---|
| **UI / 앱** | Streamlit (멀티페이지), Plotly |
| **머신러닝** | scikit-learn — RandomForest(배포) + HistGradientBoosting(비교), TF-IDF |
| **LLM** | 로컬 Ollama `gemma3` → OpenAI `gpt-4o-mini` → 오프라인 규칙 기반 (3단 폴백) |
| **멀티모달** | Ollama / OpenAI 비전 모델 (약통 이미지 → 약물명) |
| **R&D** | JupyterLab 노트북 (앱과 `src/` 공유) |
| **데이터** | UCI ML Drug Review (~215K행), KaggleHub 적재 + 오프라인 캐시 |
| **테스트** | pytest (LLM 라우팅·폴백 18개 단위 테스트) |

---

## 🚀 빠른 시작 (Quick Start)

### OpenAI API를 사용하고 싶은 경우 - `.env.example`을 `.env`로 복사하고 실제 키를 넣습니다(`.env`는 git에 커밋되지 않음).

```bash
git clone https://github.com/Jinseok2419342/DrugRadar_BigDataProject.git
cd DrugRadar_BigDataProject

python -m venv venv
# Windows:  .\venv\Scripts\Activate.ps1   |   macOS/Linux:  source venv/bin/activate

pip install -r requirements.txt
streamlit run app.py            # → http://localhost:8501
```

LLM·데이터가 없어도 **규칙 기반/데모 샘플**로 바로 실행됩니다.

> 📖 **가상환경·Ollama·OpenAI 키·노트북·테스트·문제 해결 등 자세한 설치 안내는
> → [SETUP.md](SETUP.md) 를 참고하세요.**

---

## 📂 프로젝트 구조 (Project Structure)

```
DrugRadar_BigDataProject/
├── app.py                  # Streamlit 진입점 (멀티페이지 네비게이션)
├── pages/                  # 5개 페이지 (EDA · 시각화 · 모델 서비스 · 데이터 조회 · 챗봇)
├── src/                    # ⭐ 단일 진실 원천 (Single Source of Truth)
│   ├── data_loader.py      #   load_drug_reviews() — 오프라인 우선 4단계 적재
│   ├── features.py         #   add_features() — 정제 + 13개 특성 + 약한 라벨
│   ├── data_cache.py       #   prepare_data() / get_prepared_data() — 중앙 캐시
│   ├── modeling.py         #   train_risk_model() — 누수 제거 RF/HGB/베이스라인
│   └── llm_helper.py       #   route_chat() — Ollama→OpenAI→규칙 3단 폴백
├── notebooks/              # R&D 노트북 (EDA·전처리·특성, src/ 공유)
├── eda_report.py           # 전체 데이터 통계 + 그림 저장(eda_outputs/)
├── tests/                  # LLM 라우팅·폴백 단위 테스트 (pytest)
├── docs/                   # 상세 문서 + 스크린샷
├── requirements.txt
├── SETUP.md                # 📖 상세 설치/실행 가이드
└── README.md               # 바로 이 문서
```

---

<details>
<summary><h2>📚 프로젝트 맥락 — 교수님 피드백 · 문서 인덱스 · 라이선스 (펼치기)</h2></summary>

<br>

> 본 프로젝트는 **빅데이터 분석 프로그래밍 기말 프로젝트**(장진석 / 20241499)이며,
> 아래는 학술적 맥락·문서·교수님 피드백 반영 내역입니다.

### 👨‍🏫 교수님 피드백 및 해결 (Professor's Feedback & Resolution)

| 구분 | 교수님 피드백 | 해결 내용 |
|---|---|---|
| **1. 타깃 라벨 & 노이즈** | "정답 라벨이 직접 들어 있지 않으므로 라벨 노이즈가 매우 커질 수 있습니다… 규칙 기반 약한 라벨(weak labeling)로 시작하는 편이 훨씬 현실적입니다." | 평점(≤3)과 부작용 키워드를 조합한 **데이터 기반 약한 라벨링**으로 target을 전면 재정의. |
| **2. 타깃 누수 발견·수정** | (모델 신뢰성·정확도 우려) | 정확도 99.6%의 **타깃 누수**를 자체 탐지 → 라벨 정의 변수를 학습에서 완전 격리, 정직한 성능(90~97%)으로 고도화. |
| **3. 범위 조정 (이미지)** | "핵심을 텍스트 기반 위험 탐지에 두고, 이미지 입력은 과감히 빼는 편이 안전합니다." | 텍스트 파이프라인·챗봇을 메인으로, 이미지 OCR은 **별도 보너스 탭으로 격리** + 미구동 시 폴백. |
| **4. 라이선스 명확화** | "UCI 원본 라이선스 설명은 일부 부정확할 가능성이 있습니다…" | UCI **Drug Review Dataset (Drugs.com)** (#462) 확인, UCI는 CC BY 4.0 / Kaggle 재배포본은 더 엄격한 CC BY-NC-SA 4.0 → **엄격한 쪽**을 따름. |

### 📑 문서 인덱스 (Documents)

| 문서 | 내용 |
|---|---|
| [보고서.md](보고서.md) | 최종 보고서 — 문제정의·EDA·특성·모델·결론·한계 |
| [문제정의.md](문제정의.md) | 1차 문제정의 (교수님 점검본) |
| [발표자료.md](발표자료.md) · [발표_슬라이드.html](발표_슬라이드.html) | 5분 발표 슬라이드 |
| [docs/특성_엔지니어링.md](docs/특성_엔지니어링.md) | EDA 발견 → 특성 매핑 상세표 |
| [docs/코드_워크스루.md](docs/코드_워크스루.md) | 파일·함수별 코드 설명 |
| [docs/발표_준비.md](docs/발표_준비.md) · [docs/발표_대본.md](docs/발표_대본.md) · [docs/발표_치트시트.md](docs/발표_치트시트.md) | 발표 준비·대본·치트시트 |

### 📜 라이선스 & 출처 (License & Credits)

- **데이터셋**: UCI **Drug Review Dataset (Drugs.com)** — UCI ML Repository #462 (Gräßer et al., 2018).
- **라이선스**: UCI 배포본은 **CC BY 4.0**, 사용본인 Kaggle 재배포본
  [`jessicali9530/kuc-hackathon-winter-2018`](https://www.kaggle.com/datasets/jessicali9530/kuc-hackathon-winter-2018)은
  더 엄격한 **CC BY-NC-SA 4.0**을 명시 → 본 프로젝트는 **엄격한 쪽을 따라 비상업·수업용**으로만 사용하며,
  원본 CSV는 저장소에 포함하지 않고 출처 URL만 표기합니다.
- **작성자**: 장진석 (20241499) — 빅데이터 분석 프로그래밍 기말 프로젝트.

</details>

---

<div align="center">
<sub>⚠️ 이 프로젝트는 수업용 데이터 분석 서비스이며, 예측 결과는 의학적 진단이 아닙니다.
실제 긴급 증상은 의료기관 상담이 우선입니다.</sub>
</div>
