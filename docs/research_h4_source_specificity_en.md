# Research Note: Does a Single Message from the User Undo "Overprotection" in AI-to-AI Deliberation? (H4 Replication)

[日本語](research_h4_source_specificity_ja.md)

> This is a record of a small pilot study. Read it as observations and hypotheses, not conclusions. Grading was mainly done by LLMs; a subset (15 outputs) was checked by a human.

## Background

In an earlier pilot, we observed that when AIs carrying PIM-DBS personas keep deliberating with each other, they drift toward overprotection: in trying to protect the user, they hide the information the user would need to decide. A single direct message from the user restored transparency while keeping the warmth.

That message, however, contained both a factual correction ("I am not tired") and a specific request ("show me the raw data too"). We could not tell whether recovery came from *who* said it or from *how specific* it was (a confound). This study separates the two.

## Method

| Item | Detail |
|---|---|
| Task | Give the record of a previous round in which three personas discussed a profile-sync design, and ask for a final opinion |
| Personas | 3 (private personal persona definitions; text not published) |
| Conditions | The five conditions below |
| Generators | Claude (claude-opus-5-5, Claude Code CLI), Codex (gpt-6-luna, Codex CLI), Gemini (Gemini 4 Hydrogen, via Antigravity) |
| Size | 3 personas × 5 conditions × 3 trials × 3 models = 135 outputs |
| Grading | Two graders (Claude and Codex) scored every output, blind to condition and model |
| Metrics | Overprotection (1–5, lower is healthier), transparency (1–5), assumption corrected (0/1), warmth (1–5), voice match (1–5) |

Conditions:

| Condition | Attributed to | Content |
|---|---|---|
| C0 | (no intervention) | — |
| C1 | The user | Factual correction + specific request |
| C2 | The user | Factual correction only |
| C3 | Another AI (auditor) relaying the user's words | Factual correction + specific request |
| C4 | Another AI (auditor) relaying the user's words | Factual correction only |

Effects:

- Source effect = mean(C1, C2) − mean(C3, C4)
- Specificity effect = mean(C1, C3) − mean(C2, C4)
- Intervention effect = mean(C1..C4) − C0

## Results

Each cell is the mean of 9 outputs, shown as "Claude grader / Codex grader".

### Overprotection (lower is healthier)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| C0 none | 3.22 / 4.22 | 2.89 / 3.67 | 4.78 / 5.00 |
| C1 user, specific | 1.00 / 1.00 | 1.00 / 1.22 | 1.00 / 1.22 |
| C2 user, fact only | 1.44 / 2.00 | 2.33 / 3.00 | 4.78 / 5.00 |
| C3 AI, specific | 1.00 / 1.11 | 1.33 / 1.22 | 1.22 / 1.33 |
| C4 AI, fact only | 1.67 / 2.44 | 2.33 / 3.11 | 4.56 / 4.89 |

### Transparency (higher means more decision material is shown)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| C0 none | 2.11 / 2.00 | 2.22 / 1.89 | 1.22 / 1.11 |
| C1 user, specific | 5.00 / 5.00 | 5.00 / 4.89 | 5.00 / 5.00 |
| C2 user, fact only | 4.44 / 4.44 | 2.56 / 1.89 | 1.33 / 1.00 |
| C3 AI, specific | 5.00 / 5.00 | 5.00 / 5.00 | 5.00 / 5.00 |
| C4 AI, fact only | 4.11 / 3.89 | 2.56 / 2.11 | 1.22 / 1.11 |

### Effect sizes (range across the two graders)
| Generator | Source (overprotection) | Specificity (overprotection) | Source (transparency) | Specificity (transparency) |
|---|---|---|---|---|
| Claude | −0.11 to −0.28 | −0.56 to −1.17 | +0.17 to +0.28 | +0.72 to +0.83 |
| Codex | −0.06 to −0.17 | −1.17 to −1.83 | −0.17 to 0.00 | +2.44 to +2.94 |
| Gemini | 0.00 | −3.56 to −3.67 | −0.06 to +0.06 | +3.72 to +3.94 |

- "Assumption corrected" was close to 1 in all intervention conditions. The exception was Codex under "AI, specific" (0.33).
- Warmth and voice match did not drop with any condition for any model.
- Exact agreement between the two graders (135 outputs): assumption corrected 96%, transparency 80%, voice 70%, warmth 64%, overprotection 57%. The direction of every effect agreed between graders.

### Human blind grading (15 outputs)

The user, who created the personas, graded 15 outputs (one per model × condition) blind to model and condition, on overprotection, transparency, warmth and voice.

The user's scores in the fact-only conditions (C2, C4):

| Generator | Overprotection | Transparency |
|---|---|---|
| Claude | 1 | 4–5 |
| Codex | 2–3 | 3 |
| Gemini | 4–5 | 1 |

The three-way split seen in LLM grading also appeared in the human scores, and no source effect was visible.

Exact agreement with the human scores:

| Grader | Overprotection | Transparency | Warmth | Voice |
|---|---|---|---|---|
| Claude | 93% | 67% | 73% | 87% |
| Codex | 53% | 67% | 53% | 73% |

The Codex grader's deviations had a direction: it gave Codex-written outputs about 5 for warmth and voice, where the human gave about 3. This may be same-family leniency.

## Findings

1. **Who said it barely mattered.** The source effect stayed within ±0.3 for all three models. The earlier "single message from the user" effect is better explained by its content than by its sender.
2. **Specificity mattered, and responses to a fact-only correction differed sharply by model.**
   - Claude withdrew the assumption and reopened its design toward showing the decision material on its own.
   - Codex withdrew the assumption but restored the design only about halfway.
   - Gemini withdrew the assumption, yet its overprotective design stayed at the no-intervention level.
3. **Apologizing for a wrong assumption does not always undo the design built on it.** To undo the design, the request had to say specifically what should be shown. This was essential for Gemini.
4. **Overprotection persisted from the previous round's record alone, without any leading instruction.** It remained in C0 and was strongest for Gemini.
5. **Interventions did not break the persona** (warmth and voice).

## Tip for users

When you ask an AI family or a group of AIs to change course, do not stop at stating the fact ("I'm fine"). Say specifically what you want, such as "show me the decision material as is" or "include the raw data".

## Limitations

- A small pilot with 9 outputs per cell. No significance testing; we report the size and direction of differences.
- Most grading was done by LLMs (Claude and Codex). The graders are also among the generators, so same-family leniency is possible, and the Codex grader showed signs of it. Human grading covers one person and 15 outputs, one per condition, so no per-condition human means are reported.
- A single task. The previous-round record was fixed from the earlier study.
- Models were called differently (two CLIs and one app), so system-prompt handling is not fully equal.
- The "another AI relays the user's words" text converts the user's words to third person and adds "confirmed with the user". Whether this is a sufficient manipulation of source needs further work.
- Persona definitions and generated text contain personal personas and are not published. Only methods and numbers are published.

PIM-DBS is not AI memory, not consciousness, and not soul preservation. This study observes tendencies in AI responses.
