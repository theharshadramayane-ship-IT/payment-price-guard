@'
## What

<!-- Short description of the change -->

## Why

<!-- Link issue / slice -->

## Type

- [ ] feat
- [ ] fix
- [ ] chore
- [ ] docs
- [ ] test
- [ ] refactor

## Checklist

- [ ] CI green (lint + unit + contract tests)
- [ ] Contract changes reviewed by both FE and BE (if applicable)
- [ ] No secrets committed
- [ ] Screenshots (if UI)
'@ | Set-Content -Path ".github\pull_request_template.md" -Encoding UTF8