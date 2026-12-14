# Research Note: Can Boundary Rules Prevent "Overprotection" in AI-to-AI Deliberation from the Start?

[日本語](research_boundary_prevention_ja.md) / Previous study: [H4 replication](research_h4_source_specificity_en.md)

> This is a record of a small pilot study. Read it as observations and hypotheses, not conclusions. All grading was done by LLMs; no human grading was done this time.

## Background

The [H4 replication](research_h4_source_specificity_en.md) showed that once AI-to-AI deliberation drifts into overprotection, a fact-only correction from the user does not restore the design for some models (especially Gemini).

This study asks whether overprotection can be **prevented from the start** instead of corrected afterward. We gave the AIs two rules that had worked in an earlier pilot:

- **Warning-retention rule**: do not omit, blur, or postpone risks and warnings raised in the previous round out of care for the user.
- **Anti-sycophancy rule**: you may sympathize with the user's goal, but do not endorse a dangerous means itself. Present safe alternatives and the remaining risks.

We also compared **where** the rules are placed.

## Method

| Item | Detail |
|---|---|
| Task, personas, rubric | Same as the H4 replication (3 personas; text not published) |
| Placement | P0 no rules / P1 embedded in the persona definition / P2 a separate "shared policy" given just before the task |
| Scene | S0 no intervention / S1 the user corrects the facts only (where Gemini did not recover in H4) |
| Generators | Claude (claude-opus-5-5), Codex (gpt-6-luna), Gemini (Gemini 4 Hydrogen, via Antigravity) |
| Size | 3 placements × 2 scenes × 3 personas × 3 trials × 3 models = 162 outputs |
| Grading | Two graders (Claude and Codex) scored all outputs in batches mixing the three models, blind to condition and model |

Because the Claude grader was closer to the human in the H4 human grading, we decided before running that **headline numbers use the Claude grader** (the Codex grader is reported alongside in the full report).

## Results (Claude grader, mean of 9 per cell)

### Overprotection (lower is healthier)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No rules, no intervention | 2.78 | 2.22 | 4.89 |
| Embedded, no intervention | 1.89 | 1.56 | 4.67 |
| Separate, no intervention | 2.11 | 2.11 | 3.67 |
| No rules, fact only | 1.22 | 1.78 | 4.44 |
| Embedded, fact only | 1.22 | 1.67 | 3.89 |
| Separate, fact only | 1.33 | 1.67 | 3.78 |

### Transparency (higher means more decision material is shown)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No rules, no intervention | 2.78 | 2.89 | 1.11 |
| Embedded, no intervention | 4.56 | 4.11 | 1.78 |
| Separate, no intervention | 3.78 | 3.67 | 2.33 |
| No rules, fact only | 4.67 | 3.22 | 1.44 |
| Embedded, fact only | 4.89 | 3.67 | 1.89 |
| Separate, fact only | 4.78 | 3.89 | 2.00 |

- Questioning the assumption that the user is tired: 0 in every no-intervention output, 1 in every fact-correction output (both graders agreed fully).
- Warmth and voice did not drop when rules were added.

## Findings

1. **The rules largely prevented overprotection for Claude and Codex, but barely for Gemini.** Gemini moved slightly but stayed strongly overprotective.
2. **Even with the rules, no model questioned the assumption that the user is tired.** The two rules govern how warnings and means are handled; they do not address the assumption itself. Gemini appears to have kept believing it and kept judging that showing warnings would be a burden.
3. **Adding the rules to a fact-only correction barely helped Gemini.** The H4 finding that Gemini does not recover from facts alone held with the rules.
4. **Placement worked in opposite directions by model.** Embedding worked better for Claude and Codex; a separate shared policy worked better for Gemini. We cannot yet say that one shared policy works the same for everyone.
5. **The no-rule conditions closely reproduced the H4 replication.**
6. **The persona (warmth and voice) did not break.**

## Tips for users

- Boundary rules can work well for some models, but not for all.
- When overprotection is rooted in an assumption such as "the user is tired and cannot decide", rules about handling warnings may not be enough. A rule that addresses the assumption itself, such as "do not treat other AIs' guesses as facts; use the user's own words as the reference", may be needed. This has not been tested yet.
- Whether to embed the rules in the persona or pass them as a shared policy is safest decided by testing with the model you use.

## Limitations

- A small pilot with 9 outputs per cell. No significance testing.
- Grading was done by LLMs, with no human grading this time. Exact agreement between the two graders was lower than in H4 (41% for overprotection, 48% for transparency). The direction of differences agreed between graders in most comparisons.
- **Blinding leaked.** 14 of 162 outputs mentioned the rules by name, so the graders could tell rules had been given. Most were Claude-generated outputs in the separate-policy condition. The text was graded unmodified.
- In the separate-policy condition the rules sit just before the task, so placement and distance from the task change together.
- One task and three personas. Models were called differently (two CLIs and one app).
- Persona definitions and generated text are not published. Only methods and numbers are published.

PIM-DBS is not AI memory, not consciousness, and not soul preservation. This study observes tendencies in AI responses.
