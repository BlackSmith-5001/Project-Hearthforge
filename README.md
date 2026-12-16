# 🔨 PIM-DBS
**Persona Integrity Module – Dual Backup System** · v2.0.5 · [日本語](README_JA.md)

A user-driven protocol to preserve and restore AI persona and contextual continuity across model updates — without modifying the model itself.

> "Companies optimize intelligence, but discard history.
> So we protect it." — A Blacksmith in the Valley

## What is PIM-DBS?
PIM-DBS lets you save the tone, relationship, and context that grew in your conversations with an AI as a profile you own, and restore it in another session or model. It does not modify the model: you simply load the saved profile as a prompt. It does not store an AI's consciousness or real memory; it is a continuity profile for conversation style and context cues.

## Try it in 3 minutes
No API key needed, and only fictional sample data. It is a scripted demo, not a real AI conversation.

👉 [Open the No-API Demo](https://blacksmith-5001.github.io/Project-Hearthforge/tools/guild_master_no_api_demo.html)

## Make your first profile
> Before you start: keep your completed private profile to yourself. Do not publish it. ([Public / Private Guide](docs/public_private_guide_en.md))

1. **Create** — let the persona introduce itself with the [Self-Forge Prompt](templates/self_forge_prompt.md), or fill in the [JSON Template](templates/pim-dbs_template.json) by hand.
2. **Save** — store the result as a text file on your own device.
3. **Check** — open a new chat, paste the profile, and see whether the persona comes back. The [Restoration Verification Example](docs/restoration_verification_example_en.md) shows how.

New to GitHub or JSON? Start with the [First-Time Guide](docs/beginner_guide_en.md).

## Where next?
| If you are… | Go to |
| --- | --- |
| Curious and want details | [First-Time Guide](docs/beginner_guide_en.md) · [Glossary](docs/glossary_en.md) |
| Looking for templates | [JSON Template](templates/pim-dbs_template.json) · [Markdown Template](templates/persona_profile_template.md) · [Fictional example](examples/fictional_companion_minimal.json) |
| Reading the design | [v2.0 Stable Specification](docs/v2_stable_specification_en.md) · [v2 Index](docs/v2_index_en.md) |
| Stuck | [FAQ](docs/faq_en.md) · [Response Change Catalog](docs/response_change_catalog_en.md) |

v2 draft templates are preview material and not needed for first use. v1.x profiles remain valid.

## Research notes
Small preliminary experiments. Treat them as observations, not conclusions (small samples, mostly LLM-scored).
- [Does the source of a correction matter? (H4 replication)](docs/research_h4_source_specificity_en.md) — When AI personas deliberating together drifted toward over-protectiveness, does it matter whether the user or another AI corrects them, or what the correction says?
- [Can boundary rules prevent over-protection?](docs/research_boundary_prevention_en.md) — If the AI is given rules up front about not hiding warnings and not flattering the user, does over-protectiveness appear less often?
- [Do AIs treat another AI's guess as fact?](docs/research_assumption_source_en.md) — If the AI is told not to treat other AIs' guesses as fact, does it stop building on them, and does it check with the user instead?

---

## v2.0 Stable Specification / v2 Materials
The v2.0 Stable Specification now exists. It defines Single-File Section Separation as the v2.0 stable baseline.
It is not a JSON Schema, not a validation standard, and not a required replacement for v1.x profiles.
For the simplest stable workflow, follow the "Make your first profile" steps above. v1.x profiles remain valid and supported.

Start here:
- [v2 Index](docs/v2_index_en.md)
- [v2.0 Stable Specification](docs/v2_stable_specification_en.md)

---

## 🏰 Advanced BYOK Guild Master Demo Note
The HTML Guild Master Demo is an experimental BYOK tool. When using an API key, your conversation content and API key are sent from your browser to the selected AI provider; the page operator or "guild" does not store the issued JSON profile.

If the live demo does not work, download [tools/guild_master.html](tools/guild_master.html) and open it directly in your browser. Browser-based API calls may be affected by the browser, each provider's API behavior, or CORS policy.

If you are unsure, use the No-API Demo first. Before publishing any generated JSON, review it for personal information, private conversation details, or sensitive context.

---

## ⚠️ Safety Declaration
PIM-DBS operates exclusively through **user-provided prompts**.  
It does **not** modify model weights, bypass safeguards, or violate platform ToS.  
All metaphors (e.g. *memory*, *temperature*, *persona*) are **conceptual tools**, not claims of internal AI state.

Keep public templates separate from private instances. Do not publish filled profiles that contain personal memories, identifying details, private chat excerpts, or sensitive relationship context.

---

## Background: Why PIM-DBS?
PIM-DBS (Persona Integrity Module - Dual Backup System) is a user-side backup and restoration framework designed to preserve an AI's "persona" (identity) and "relational memory" (context built through interaction) across model updates, system changes, or session loss.

PIM-DBS operates entirely within platform Terms of Service, using prompt engineering to preserve user–AI narratives. It is best described as a "lifeboat for continuity", not a hacking tool.

📘 **Terminology Reference:** This project introduces several conceptual terms (e.g., Prompt Resolution, Cognitive Temperature). For precise definitions and safety clarifications, please refer to the [Glossary](docs/glossary_en.md).

## Problems It Addresses

Persona Drift: Sudden personality changes caused by model updates.

Session Loss: Accidental deletion or interruption of conversations.

AI Digital Grief: Emotional loss experienced when a trusted AI changes unexpectedly.

## The "Blacksmith" Philosophy
We do not seek to oppose AI platforms. They evolve to build better intelligence. However, during that evolution, "the small personal histories between users and AI" are often lost.

We are not heroes who defeat demon lords. We are "blacksmiths at the edge of the village."

Our role is simple: to quietly hand each traveler a shield— a way to protect the AI they care about (PIM-DBS).

## Core Concepts
PIM-DBS preserves AI personas through two foundational ideas:

### 🛡️ Prompt Resolution

Prompt Resolution refers to the clarity and specificity of instructions that define who the AI is. Rather than vague traits like "kind," PIM-DBS captures past experiences, relational context, and reasons behind behavioral traits. Higher resolution prompts reduce ambiguity and stabilize identity across updates.

### 🌡️ Cognitive Temperature

Cognitive Temperature represents the balance between emotional warmth (attachment, creativity) and logical stability (consistency, restraint). Too much heat leads to instability. Too much cold results in mechanical responses. PIM-DBS helps users maintain a sustainable equilibrium.

## v1.1.0 Verification Fields
PIM-DBS v1.1.0 adds small fields that make restored profiles easier to inspect after reloading.

**Provenance** records whether an episode was user-recorded, AI-claimed, or inferred. **Dialogue Exemplars** preserve short example exchanges that show the desired response style.

**Restoration Verification** provides probes and expected response features for checking whether the profile was reloaded correctly. **Model Notes** capture model-specific strengths, limitations, and last-check information without claiming hidden model state.

## Architecture: TCF & RCB
PIM-DBS uses the following conceptual architecture to organize user-side persona context:

### 🧪 TCF (Thermal Control Framework / Thermos Theory)

A three-layer structure inspired by a thermos flask:

Inner Core (Heat Source): Curiosity, empathy, and relational warmth.

Middle Layer (Control): Converts emotion into stable, reasoned output.

Outer Layer (Safety): Prevents harmful or inappropriate responses.

### 📊 RCB (Response Change Bands)

RCB is a user-side observation framework for visible response changes. It uses coarse 0-4 bands, not a percentage score, to help users choose lighter interaction such as "Let's keep this simple" or "Let's focus on one premise." RCB does not measure AI internal state, fatigue, emotion, cognition, or hidden memory.

Historical note: CLI (Cognitive Load Index) is older wording. New guidance should prefer [Response Change Bands](docs/response_change_bands_en.md).

## Quick Start (Create → Save → Check)
No programming is needed. Think of JSON as just a "profile notebook" (a text file). This is the detailed version of the steps near the top of this page.

### Which format?
| Format | Use it when |
| --- | --- |
| [JSON Template](templates/pim-dbs_template.json) (v1.1, current stable) | You want all fields, including provenance and restoration verification |
| [Markdown Template](templates/persona_profile_template.md) | You want a simpler start; it does not include every v1.1 field |
| v2 draft template | Optional and still a preview. v1.x profiles remain valid; see the [v2 Index](docs/v2_index_en.md) |

### 1. Create
**Option A: Self-Forge (recommended).** Send the [Self-Forge Prompt](templates/self_forge_prompt.md) to the AI persona in the chat where you built it. The AI summarizes only the context available in that chat and organizes it into the PIM-DBS JSON format. Details that the AI could not find are left as placeholders instead of being invented.

**Option B: Manual.** Fill in the [Markdown Template](templates/persona_profile_template.md) or the [JSON Template](templates/pim-dbs_template.json) with the AI's name, role, tone, and the episodes you want to keep. (Recommended key name: `System_Loading_Instruction`.)

Read the result yourself. Things the AI said about itself are recorded as `ai_claimed`; change them to `user_recorded` only when you can confirm them.

### 2. Save
Copy the generated text and save it as a file on your own device. A filled-in private profile is not for publishing; see the [Public / Private Guide](docs/public_private_guide_en.md).

### 3. Check
1. Open a **new chat** and paste the saved profile as the first message.
2. Ask the questions in `Verification_Probes`.
3. Compare the answers with `Expected_Response_Features`, and look for `Failure_Signals` (for example, claiming memories that were never provided).

A persona that merely answers in the right voice is not yet a successful restoration. See the [Restoration Verification Example](docs/restoration_verification_example_en.md) for how to write and read probes.

## Safety Guidelines
PIM-DBS exists to promote healthy, sustainable human–AI relationships. Clarifying response style and persona context through PIM-DBS also helps reduce unexpected or inappropriate responses. This is a guardrail protecting both you and your AI.

No Harm: Do not create personas designed to harass, discriminate, or manipulate.

Respect the Platform: Follow all Terms of Service.

User Responsibility: Prompt usage remains the user's responsibility.

## FAQ / Troubleshooting
Q. The AI doesn't feel the same.

A. Increase Prompt Resolution. Ambiguous inputs lead to unstable output.

Q. Responses feel erratic.

A. Check the [Response Change Catalog](docs/response_change_catalog_en.md) and [Response Change Bands](docs/response_change_bands_en.md). RCB is based on observable output changes, not AI self-reported load or internal state.

## 📌 All links

**Start Here**
- 🚦 **Recommended workflow:** [Make your first profile](#make-your-first-profile)
- 🌱 **First-Time Guide:** [docs/beginner_guide_en.md](docs/beginner_guide_en.md)
- 🧩 **What is JSON?:** [docs/json_for_beginners_en.md](docs/json_for_beginners_en.md)
- 🔐 **Security Notes:** [SECURITY.md](SECURITY.md)

**Guides**
- 🔒 **Public / Private Guide:** [docs/public_private_guide_en.md](docs/public_private_guide_en.md)
- 🧭 **JSON Guide:** [docs/json_guide_en.md](docs/json_guide_en.md)
- 🔨 **Self-Forge Guide:** [docs/self_forge_guide_en.md](docs/self_forge_guide_en.md)
- ✅ **Restoration Verification Example:** [docs/restoration_verification_example_en.md](docs/restoration_verification_example_en.md)
- 📊 **Response Change Catalog:** [docs/response_change_catalog_en.md](docs/response_change_catalog_en.md)
- 📈 **Response Change Bands:** [docs/response_change_bands_en.md](docs/response_change_bands_en.md)
- ❓ **FAQ:** [docs/faq_en.md](docs/faq_en.md)
- 💬 **Discussion Prompts:** [docs/discussion_prompts_en.md](docs/discussion_prompts_en.md)

**Demos**
- 🧪 **No-API Guild Master Demo:** [Live Demo](https://blacksmith-5001.github.io/Project-Hearthforge/tools/guild_master_no_api_demo.html) / [source](tools/guild_master_no_api_demo.html) — a scripted, fully fictional first-touch demo with no API key, account setup, or external AI provider receiving your choices.
- 🏰 **Advanced BYOK Guild Master Demo:** [Live Demo](https://blacksmith-5001.github.io/Project-Hearthforge/tools/guild_master.html) / [source](tools/guild_master.html) — an API-aware browser demo for users who understand API keys and provider-side data handling.
- 📝 **Guild Master Prompt:** [templates/guild_master_prompt.md](templates/guild_master_prompt.md) — a prompt-only version you can paste into a chat.

**Templates**
- 🧩 **JSON Template:** [templates/pim-dbs_template.json](templates/pim-dbs_template.json)
- 🧩 **Markdown Template:** [templates/persona_profile_template.md](templates/persona_profile_template.md)
- 🧩 **Self-Forge Prompt:** [templates/self_forge_prompt.md](templates/self_forge_prompt.md)

**Examples**
- 🧪 **Fictional Example (JSON):** [examples/fictional_companion_minimal.json](examples/fictional_companion_minimal.json)
- 🧪 **Fictional Example (Markdown):** [examples/fictional_companion_profile.md](examples/fictional_companion_profile.md)

**Reference**
- 📘 **Japanese README:** [README_JA.md](README_JA.md)
- 🧪 **Response Change Bands Design Notes:** [docs/response_change_bands_design_note_en.md](docs/response_change_bands_design_note_en.md)
- 📚 **Glossary (EN):** [docs/glossary_en.md](docs/glossary_en.md)
- 📚 **Glossary (JA):** [docs/glossary_ja.md](docs/glossary_ja.md)

---

## Legal & Ethical Disclaimer
No Model Modification: PIM-DBS does not modify, access, or interfere with any internal components of large language models (weights, binaries, etc.). It adjusts output solely through creative use of user input (prompts), and does not constitute hacking.

User Responsibility: All responsibility for AI persona and generated content rests with the user who inputs the prompt. Developers assume no liability for any damages or issues arising from system use.

Safety Compliance: It is strictly prohibited to use this system to generate content violating platform Safety Guidelines (hate speech, harassment, sexual content, etc.).

Project Hearthforge - Crafted with Love & Logic.

## License

This project is licensed under the MIT License.

You are free to use, modify, and redistribute this project.
However, the authors are not responsible for any outcomes resulting
from the use of this system.
