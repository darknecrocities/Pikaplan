# 🐾 PikaPlan AI
### Minimalist Offline Travel Budget + Cost-of-Living Intelligence System

[![Flutter](https://img.shields.io/badge/Flutter-v3.19+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![AI](https://img.shields.io/badge/AI-Local%20LLM-0A3D2E?logo=deepmind&logoColor=white)](#-local-ai-setup-native-only)
[![Database](https://img.shields.io/badge/DB-SQLite-003B57?logo=sqlite&logoColor=white)](https://www.sqlite.org)
[![SaaS](https://img.shields.io/badge/SaaS-Ready-D4AF37)](#-saas-expansion-roadmap-active-development)

**PikaPlan AI** is a high-fidelity, minimalist travel financial architect. It digitizes global cost-of-living intelligence into a sleek, offline-first ecosystem designed for the modern explorer.

---

## 🏛 System Architecture

The following diagram illustrates the **Direct-to-Device Intelligence** flow that powers Pika’s offline reasoning:

```mermaid
graph TD
    A[Kaggle CSV Data] -->|Offline Ingestion| B(SQLite Local Brain)
    C[User Input] -->|Scenario Injection| D{Pika Intelligence Layer}
    B -->|Context Retrieval| D
    E[Local LLM - GGUF] -->|Deterministic Reasoning| D
    D -->|Strategic Plan| F[Minimalist UI Dashboard]
    F -->|Capital Logging| B
```

---

## 💎 Design Philosophy: Modern Minimalism

- **Whitespace as Intelligence**: We use negative space to prioritize critical financial data nodes.
- **Two-Tone Precision**: A strict relationship between **Forest Green** (Action/Data) and **Sand Cream** (Navigation/Background).
- **Surface Simplicity**: Outlined Bauhaus-inspired cards replace complex glassmorphism for maximum readability under any lighting.

---

## 📊 Feature Intelligence Matrix

| Feature | Strategic Purpose | Tier |
| :--- | :--- | :--- |
| **Mission Designer** | Geographic budget mapping | **Standard** |
| **Tactical Scanner** | Hyper-local price index lookup | **Standard** |
| **Pika AI Advisor** | LLM-driven financial reasoning | **Standard** |
| **Capital Tracker** | SQLite persistent expense logging | **Standard** |
| **Market Alerts** | Real-time global inflation tracking | **Pro** |
| **Predictive Runway** | ML-based survival forecasting | **Pro** |
| **Multi-Node Sync** | Collaborative budget management | **Pro** |

---

## 🛠 Strategic Intelligence Walkthrough

> [!IMPORTANT]
> **Pika Intelligence Protocol**: All reasoning is performed 100% on-device. No data ever leaves your hardware.

1.  **Define Target**: Launch the **Mission Designer** to select your target geography. Pika instantly maps the CSV indices to your budget constraints.
2.  **Run Simulation**: Use the **Budget Simulator** to identify your "Break-even" point.
3.  **Consult the Architect**: Open the **Pika AI Advisor**. Ask dynamic questions like *"What is my tactical advantage in Tokyo?"*.

---

## 🗺️ SaaS Expansion Roadmap

- **API Intelligence Gateway**: Real-time currency exchange rate integration.
- **Custom Dataset Ingestion**: Allow users to upload their own CSVs for hyper-local tracking.
- **Delta Sync**: Real-time synchronization across devices (Supabase/Firebase).

---

*Designed for the modern explorer. Built for the SaaS era. Mission Ready.* 🐾
