# 🐾 PikaPlan AI — Total Intelligence Manifest
### Minimalist Offline Travel Budget + Cost-of-Living Intelligence System

[![Flutter](https://img.shields.io/badge/Flutter-v3.19+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![AI](https://img.shields.io/badge/AI-Llama%203.2-0A3D2E?logo=deepmind&logoColor=white)](#-super-reasoning-rag-pipeline)
[![Database](https://img.shields.io/badge/DB-SQLite%20FTS5-003B57?logo=sqlite&logoColor=white)](https://www.sqlite.org)
[![SaaS](https://img.shields.io/badge/SaaS-Ready-D4AF37)](#-saas-monetization--roadmap)

**PikaPlan AI** is a professional-grade, minimalist travel financial architect. It digitizes global cost-of-living intelligence into a sleek, offline-first ecosystem. 

---

## 🏛 System Architecture: The "Modular Intelligence" Stack

Pika is built on a **Decoupled Strategic Layering** model. This ensures that the AI can reason even when the UI is idling.

```mermaid
graph TD
    A[Kaggle CSV Data] -->|v2 CSV Ingestion| B(DataIngestionService)
    B -->|Atomic Write| C[SQLite Local Brain]
    D[User Chat / Input] -->|Keyword Extraction| E{RAGContextService}
    C -->|Index Retrieval| E
    E -->|Injected Knowledge| F[Llama 3.2 Neural Core]
    F -->|CoT Reasoning| G[Minimalist Dashboard]
    G -->|State Persistence| H[Riverpod TripProvider]
```

### 1. The Persistence Engine (SQLite FTS5)
Pika utilizes a custom-indexed SQLite database using **Full-Text Search (FTS5)** capabilities. Upon the first launch (during the Splash sequence), the app ingests 1,000+ city profiles from the `cost-of-living_v2.csv`. This data is stored with high atomic integrity, allowing for sub-millisecond lookups during the RAG phase.

### 2. State Management (Riverpod)
The application uses **Riverpod StateNotifiers** to handle the complex relationship between your budget, days, and survival score. 
- `TripProvider`: Maintains the global mission mission profile.
- `UserProvider`: Tracks the SaaS user tier (Pro vs. Standard).
- When a change occurs in the Plan screen, the AI's internal reasoning context is automatically invalidated and rebuilt to reflect new economic risks.

---

## 🧠 Super-Reasoning RAG Pipeline

### Semantic Context Injection
Unlike standard chatbots, Pika uses a **Contextual Knowledge Injector (CKI)**. When you ask: *"How hard is it to live here?"*, the pipeline performs these steps:
- **Index Identification**: Maps "live" to `x48-x54` (Rent & Utilities).
- **Macro Alignment**: Pulls the current city's specific values for those indices.
- **Prompt Augmentation**: Wraps these values into a Llama 3.2 System Header.
- **Chain-of-Thought (CoT)**: The model processes: *"User has \$1000. Rent is \$800. Survival probability < 20%."*

---

## 💎 Design Philosophy: Minimalist SaaS UX

We adhere to the **"Data-as-Interface"** principle.
- **1.5pt Tactical Outlines**: Every card uses a high-contrast outline (`#E8E8E8`) rather than shadows to ensure readability on low-brightness mobile screens.
- **The Forest Green Palette**: Green is used sparingly but meaningfully to highlight "Safe Capital" and "Tactical Advantages."
- **Negative Space Strategy**: We purposely use wide margins (24dp+) to prevent "Information Burnout," common in complex financial apps.

---

## 📊 Feature Intelligence Matrix (Tier Breakdown)

| Intelligence Module | Technical Logic | Free | Pro |
| :--- | :--- | :---: | :---: |
| **Mission Designer** | Geographic Budget Mapping | ✅ | ✅ |
| **Tactical Scanner** | Per-keystroke SQLite Search | ✅ | ✅ |
| **Pika AI Advisor** | Llama 3.2 Instruct Reasoning | ✅ | ✅ |
| **RAG Pipeline** | Dynamic CSV Context Injection | ✅ | ✅ |
| **Simulated Alerts** | In-system Market Notification Loop | ❌ | ✅ |
| **ML Runway** | Predictive Survival Forecasting | ❌ | ✅ |
| **Multi-Node Sync** | Real-time Supabase Data Merging | ❌ | ✅ |

---

## 📈 Detailed Data Schema (Index Category Map)

Pika indexes **55 critical variables (x1-x55)** per mission target. Knowing these indices allows for deep intelligence querying:
- **Market (x1-x8)**: Inexpensive meals, domestic beer, imports, and restaurant density.
- **Groceries (x9-x28)**: Milk (1L), bread, rice, eggs, cheese, and regional produce.
- **Transport (x29-x33)**: One-way tickets, monthly passes, and taxi start rates.
- **Utilities (x34-x38)**: Essential electricity, heating, water, and garbage burn.
- **Lifestyle (x39-x47)**: Fitness club memberships, cinema seats, and clothing indices.
- **Housing (x48-x55)**: 1br/3br rent city-center vs. outskirts.

---

## 🛠 Strategic Intelligence Walkthrough

1.  **Ignition**: Launch the app. The **DataIngestionService** ignites during the Typographic Splash.
2.  **Targeting**: Select your city in the **Mission Designer**. The `TripProvider` instantly calculates your baseline survival probability.
3.  **Scan**: Use **Price Intelligence** to drill down into specific indices (e.g., `x48` for rent).
4.  **Reason**: Open the **Pika AI Advisor**. The RAG pipeline performs an autonomous keyword scan of your chat to retrieve relevant context.

---

## 📦 Local AI Setup (Advanced Performance)

For optimal Llama 3.2 inference on Android (ARM64):
- Use **Q4_K_M quantization** to balance Reasoning Depth vs. Memory Burn.
- Ensure the `.gguf` file is placed in `Android/data/pikaplan/files/models/`.
- Pika automatically detects the header and switches to the **Super-Reasoning Profile.**

---

## 👨‍💻 Developer & SaaS Operations Guide

### Building the Project
```bash
# Clean & Refactor
flutter clean && flutter pub get

# Launch Minimalist UI (Chrome)
flutter run -d chrome

# Launch Intelligence Suite (Mobile)
flutter run
```

### Future Roadmap
- [ ] **Vector Embedding Mode**: Transition from keyword-RAG to pure semantic vector search using FFI.
- [ ] **Intelligence Notifications**: Background worker to notify users of cost changes.
- [ ] **Global Leaderboard**: Anonymous sharing of "Budget Survival Strategies."

---

## 📖 Complete Intelligence Index Glossary (x1 - x55)

To master the **RAG Retrieval Engine**, you must understand the underlying indices. Pika maps natural language concepts to these atomic CSV keys:

### 🍽️ Dining & Restaurants
- **x1**: Inexpensive Meal ($)
- **x2**: Mid-range Meal for 2 ($$)
- **x3**: McMeal at McDonalds
- **x4**: Domestic Beer (0.5L)
- **x5**: Imported Beer (0.33L)
- **x6**: Cappuccino (Regular)
- **x7**: Coke/Pepsi (0.33L)
- **x8**: Water (0.33L)

### 🛒 Market & Grocery Commodities
- **x9**: Milk (Regular, 1L)
- **x10**: Loaf of Fresh White Bread (500g)
- **x11**: Rice (White, 1kg)
- **x12**: Eggs (Regular, 12 count)
- **x13**: Local Cheese (1kg)
- **x14**: Chicken Fillets (1kg)
- **x15**: Beef Round (1kg)
- **x16**: Apples (1kg)
- **x17**: Banana (1kg)
- **x18**: Oranges (1kg)
- **x19**: Tomato (1kg)
- **x20**: Potato (1kg)
- **x21**: Onion (1kg)
- **x22**: Lettuce (1 head)
- **x23**: Water (1.5L bottle)
- **x24**: Bottle of Wine (Mid-range)
- **x25**: Domestic Beer (0.5L bottle)
- **x26**: Imported Beer (0.33L bottle)
- **x27**: Cigarettes 20 Pack (Marlboro)

### 🚆 Transportation & Mobility
- **x28**: One-way Ticket (Local Transport)
- **x29**: Monthly Pass (Regular Price)
- **x30**: Taxi Start (Normal Tariff)
- **x31**: Taxi 1km (Normal Tariff)
- **x32**: Taxi 1hour Waiting
- **x33**: Gasoline (1 liter)

### 💡 Monthly Utilities
- **x34**: Basic (Electricity, Heating, Cooling, Water, Garbage)
- **x35**: 1 min. of Prepaid Mobile Tariff Local
- **x36**: Internet (60 Mbps or More, Unlimited Data, Cable/ADSL)

### 🎾 Sports & Leisure
- **x37**: Fitness Club, Monthly Fee for 1 Adult
- **x38**: Tennis Court Rent (1 Hour on Weekend)
- **x39**: Cinema, International Release, 1 Seat

### 👗 Clothing & Shoes
- **x40**: 1 Pair of Jeans (Levis 501 Or Similar)
- **x41**: 1 Summer Dress in a Chain Store (Zara, H&M, ...)
- **x42**: 1 Pair of Nike Running Shoes (Mid-Range)
- **x43**: 1 Pair of Men Leather Business Shoes

### 🏠 Rent & Housing
- **x48**: Apartment (1 bedroom) in City Centre
- **x49**: Apartment (1 bedroom) Outside of Centre
- **x50**: Apartment (3 bedrooms) in City Centre
- **x51**: Apartment (3 bedrooms) Outside of Centre

### 🏦 Salaries & Financing
- **x54**: Average Monthly Net Salary (After Tax)
- **x55**: Mortgage Interest Rate in Percentages (%)

---

## 🔒 Operational Security & Privacy Manifest

1.  **Air-Gapped Reasoning**: PikaPlan AI is designed to function 100% without telemetry. All weights and SQLite tables reside in the application sandbox.
2.  **Stateless Inference**: Each chat session with Pika is stored purely in volatile memory or local SQLite. We do NOT use third-party logging or trackers.
3.  **Local Data Sanitization**: When a user updates their budget, previous mission profiles are overwritten or deleted per mission-end protocols.

---

## ⚙️ Performance Tuning for Mobile LLMs

- **Memory Limit**: For older Android devices, avoid Llama 3.2 3B. Stick to **Llama 3.2 1B** to prevent Out-of-Memory (OOM) exceptions.
- **Thread Optimization**: Pika uses `8 threads` by default for inference. On newer chipsets (Snapdragon 8 Gen 3+), you can increase this via `LocalLLMService`.
- **Database Indexing**: If search feels slow, run `VACUUM;` on the internal SQLite DB to defragment the FTS5 indices.

---

*Designed for the modern explorer. Built for the SaaS era. Mission Ready.* 🐾
