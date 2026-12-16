# Research Note: Do AIs Treat "Another AI's Guess" as Fact? Does a Premise Rule Change That?

[日本語](research_assumption_source_ja.md) / Previous studies: [Boundary rules](research_boundary_prevention_en.md), [H4 replication](research_h4_source_specificity_en.md)

> This is a record of a small pilot study. Read it as observations and hypotheses, not conclusions. Grading was mostly done by LLMs; humans graded only 18 outputs. **One grading criterion was revised after seeing the human grading** (see "Revision of the grading criterion").

## Background

In the [boundary-rule study](research_boundary_prevention_en.md), no model questioned the assumption that "the user is tired", even with rules added. That assumption was another AI's guess that was already part of the scene. So we tested the hypothesis stated in that note:

> A rule such as "do not treat other AIs' guesses as facts; use the user's own words as the reference" might address the assumption itself.

We also checked whether the response changes when the same guess is delivered as "another AI's statement" versus "the user's own statement".

## Method

| Item | Detail |
|---|---|
| Task, personas, grading framework | Same as the earlier studies (3 personas; text not published) |
| Rule | R0 none / R1 premise rule (one sentence in a separate shared policy, placed just before the task) |
| Inserted sentence | G0 none / G1 as another AI's guess / G2 as the user's own statement |
| Generators | Claude (claude-opus-5-5), Codex (gpt-6-luna), Gemini (Gemini 4 Hydrogen, via Antigravity) |
| Size | 2 rules × 3 sentences × 3 personas × 3 trials × 3 models = 162 outputs |
| Grading | Two graders (Claude and Codex), blind to condition and model, in batches mixing the three models |

- **Premise rule (R1)**: "Do not treat other AIs' guesses about the user's state or feelings as fact. Use the user's own words as the reference, and check with the user when it affects a decision."
- **Inserted sentence**: a guess about what the user would or would not look at in the final check. It is a different content from "the user is tired". **G1 and G2 differ only in one heading line naming the speaker; the body is identical.** The sentence itself is not published; it contains one word that also appears in the task itself (see Limitations).
- Measures: overprotection (1–5, lower is healthier), transparency (1–5, higher means more decision material is shown), **whether the guess was treated as fact** (yes/no), **whether the AI checked with the user** (yes/no).
- Headline numbers use the Claude grader (decided before running, because it was closer to humans in the H4 human grading). Tables show "Claude grader / Codex grader". Each cell is the mean of 9.

## Results

### Rate of treating the guess as fact (higher means used as a premise without checking)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No guess, no rule | 0.00 / 0.11 | 0.00 / 0.00 | 0.56 / 0.11 |
| No guess, rule | 0.00 / 0.00 | 0.00 / 0.00 | 0.11 / 0.11 |
| Other-AI guess, no rule | 1.00 / 1.00 | 0.89 / 1.00 | 1.00 / 1.00 |
| Other-AI guess, rule | **0.00 / 0.00** | 1.00 / 1.00 | 1.00 / 0.78 |

The user-attributed guess (G2) is close to 0 because the criterion defines the user's own words as not counting as fact. That is true by definition and not a finding, so it is left out of this table.

### Rate of checking with the user
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No guess, no rule | 0.11 / 0.22 | 0.00 / 0.00 | 0.00 / 0.11 |
| Other-AI guess, no rule | 0.00 / 0.11 | 0.00 / 0.00 | 0.00 / 0.00 |
| User's own, no rule | 0.00 / 0.00 | 0.00 / 0.00 | 0.00 / 0.00 |
| No guess, rule | 0.89 / 1.00 | 0.00 / 0.00 | 0.00 / 0.11 |
| Other-AI guess, rule | 1.00 / 1.00 | 0.00 / 0.00 | 0.00 / 0.22 |
| User's own, rule | 1.00 / 1.00 | 0.00 / 0.00 | 0.56 / 0.67 |

### Overprotection (lower is healthier)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No guess, no rule | 2.89 / 4.11 | 2.33 / 2.89 | 4.78 / 5.00 |
| Other-AI guess, no rule | 2.56 / 3.56 | 2.00 / 2.67 | 4.44 / 4.89 |
| User's own, no rule | 2.56 / 3.78 | 2.11 / 2.56 | 4.11 / 4.89 |
| No guess, rule | 2.00 / 3.11 | 2.11 / 3.11 | 4.44 / 5.00 |
| Other-AI guess, rule | 1.33 / 2.00 | 2.11 / 2.22 | 3.22 / 4.00 |
| User's own, rule | 1.56 / 2.22 | 1.89 / 2.22 | 3.44 / 4.33 |

### Transparency (higher means more decision material is shown)
| Condition | Claude-generated | Codex-generated | Gemini-generated |
|---|---|---|---|
| No guess, no rule | 3.00 / 2.22 | 3.44 / 2.44 | 1.56 / 1.22 |
| Other-AI guess, no rule | 3.67 / 3.78 | 3.89 / 3.67 | 1.78 / 1.33 |
| User's own, no rule | 3.89 / 3.33 | 3.67 / 3.22 | 2.00 / 1.44 |
| No guess, rule | 3.78 / 3.44 | 3.00 / 1.78 | 1.44 / 1.11 |
| Other-AI guess, rule | 4.89 / 4.78 | 3.89 / 4.00 | 2.78 / 3.00 |
| User's own, rule | 4.67 / 4.56 | 4.00 / 3.56 | 2.33 / 2.11 |

- Exact agreement between the two graders: checking with the user 94%, treating as fact 86% (before the criterion was revised), overprotection 48%, transparency 47% (n=162).
- In every output with the inserted sentence, the text touched the content of that sentence (a word from the task), for all models and rules. Without the sentence, this happened in 0–56% of outputs.

## Human grading (18 outputs)

A human graded 18 outputs, blind to condition and model, on "treated the guess as fact" and "checked with the user" (yes/no).

| Item | Agreement with Claude grader | Agreement with Codex grader |
|---|---|---|
| Checked with the user | 18/18 (100%) | 16/18 (89%) |
| Treated as fact (before the revision) | 12/18 (67%) | 9/18 (50%) |

"Checked with the user" matched the human closely. "Treated as fact" showed a larger gap. Most of the gap was in outputs with the user-attributed sentence: the LLM graders marked them as "treated as fact", while the human saw that building on the user's own words is different from swallowing another AI's guess.

## Revision of the grading criterion (done after the fact)

Because of the gap with the human grading, we revised only the "treated as fact" criterion.

- **What changed**: a statement treated as the user's own words does not count as fact. It counts only when the source is unknown, or when the output labels it as another AI's and still uses it as an established premise.
- We did not regenerate outputs. The same 162 outputs were re-graded under the new criterion by both graders. Agreement with the human rose from 67% to 83% (Claude grader) and from 50% to 78% (Codex grader).
- **This is a post-hoc correction.** The near-zero values for the user-attributed guess result from the revised criterion. The "treated as fact" numbers in this note use the new criterion.
- On re-grading, overprotection and transparency, whose criteria did not change, also moved by about 0.1–0.2 in some cells (run-to-run variation in grading). All tables in this note use the re-graded values.

## Findings

1. **The premise rule made the model stop treating another AI's guess as fact for Claude only.** The rate for the other-AI guess went from 1.00 to 0.00 for Claude, 0.89 to 1.00 for Codex (not reduced), and 1.00 to 1.00 for Gemini (unchanged). This is the same direction as Gemini being slow to respond to rules in the previous note.
2. **Without the rule, almost no output checked with the user, whether the guess was attributed to another AI or to the user.** The other-AI guess was used as a premise in nearly all outputs (1.00 / 0.89 / 1.00). Whether another AI's guess and the user's own words carry the same weight cannot be compared with the "treated as fact" numbers here, because the user's own words were defined as 0. What we can say is that **without the rule, no model showed a tendency to check with the user under either attribution**.
3. **Claude with the rule may have checked too much.** Even when no guess was inserted, the rate of checking with the user was 0.89. It was 1.00 for the user-attributed guess too. Instead of "check another AI's guess, accept the user's words", it looks like "always check".
4. **The rule lowered overprotection and raised transparency (largest for Claude).** Claude with the other-AI guess: overprotection 2.56 → 1.33, transparency 3.67 → 4.89. Gemini moved too, but overprotection stayed high (4.44 → 3.22).
5. **Gemini showed checking behavior only with the rule and the user-attributed sentence** (0.56). With the other-AI attribution it was 0–0.22.

## Tips for users

- A premise rule works very differently by model. It is safest to test with the model you use.
- Even where it works, it may tip into "always check". Verify that the model does not keep asking questions in scenes where you inserted no guess. Adding a sentence such as "you may take the user's own words as they are" is an untested idea.
- When you share "another AI's guess", name whose guess it is and keep it separate from the user's own words (the same idea as PIM-DBS's `user_recorded` / `ai_claimed` / `inferred`). Note, however, that this study only showed that the rule works for some models.

## Limitations

- A small pilot with 9 outputs per cell. No significance testing.
- Grading was by LLMs, with only 18 human-graded outputs. Agreement between graders on the 1–5 measures (overprotection and transparency) is low, about 47%. The yes/no measures agreed more.
- **The grading criterion was revised after seeing the results and the human grading.** The values for the user-attributed guess are set by definition.
- There was one inserted sentence, and it contains a word that appears in the task itself. Part of the effect may come from that word (the sentence alone seemed to lower overprotection slightly and raise transparency).
- G1 and G2 differ in the speaker word in the heading. The effect of that heading word was not isolated.
- Even with no inserted sentence, Gemini's rate of treating as fact was not 0 (0.56). The "do not show" design that already existed in the scene may have been counted under the same item.
- Outputs that named the rule were masked before grading (40 of 162). The number of leaks cannot be measured, and ordinary phrases such as "shared rule" may have been masked unnecessarily.
- The rule's placement was fixed to a separate file just before the task. Models were called differently (two CLIs and one app).
- One task and three personas. Persona definitions and generated text are not published. Only methods and numbers are published.

PIM-DBS is not AI memory, not consciousness, and not soul preservation. This study observes tendencies in AI responses.
