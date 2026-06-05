---
title: general code style guidelines
version: 1.0.0
keywords: code-style
---

# General coding style guidelines

- Prefer clarity over cleverness.

- Prefer simple, direct solutions over overly generic abstractions.

- Prefer consistency with the existing codebase over introducing a new style.

- Make the smallest change that fully solves the problem.

- Keep functions, classes, and modules focused on one responsibility.

- Use descriptive names that explain intent.

- Avoid hidden side effects and surprising behavior.

- Be explicit at API, module, configuration, and IO boundaries.

- Optimize for readability first; optimize performance only when there is a clear reason.

- Do not introduce new dependencies unless they clearly reduce complexity.

- Handle errors deliberately; do not silently swallow failures.

- Write comments to explain why, not what.

- Prefer readable tests that describe behavior over tests that mirror implementation details.

- Do not refactor unrelated code just because it could be cleaner.

- Preserve existing public behavior unless the task explicitly requires changing it.

- When in doubt, follow the style and patterns already present in the surrounding code.

