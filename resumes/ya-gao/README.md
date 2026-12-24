# Ya Gao — editable resume workspace

[master.md](master.md) is the complete, editable CV converted from [source/original.pdf](source/original.pdf). Edit it in any text editor or Markdown editor. The original PDF is retained for comparison. This conversion preserves the source's claims, dates, metrics, author lists and publication statuses; it does not independently verify them.

## Files

- `master.md`: complete source of truth; keep all experience here.
- `source/original.pdf`: unchanged uploaded resume.
- `versions/`: job-specific CVs and their matching notes.
- `tailoring-template.md`: reusable job-posting and evidence worksheet.

## Create a job-specific version

1. Copy `master.md` to `versions/company-role-cv.md`.
2. Copy `tailoring-template.md` to `versions/company-role-notes.md` and record the posting URL, requirements, timing and supporting evidence.
3. Tailor the opening research focus, project order, bullet length, selected publications and skills to the posting. Keep the master complete; shorten only the job-specific copy.
4. Check every claim against the master. Preserve exact metrics, attribution and publication status. A job's requested skill is not evidence that you have it.
5. For internships, retain 2027 availability and current PhD status. For permanent roles, replace the internship availability line with a confirmed start date or omit it; do not assume immediate availability. Flag any completed-PhD requirement.
6. Review contact details, links and layout before exporting or submitting. Markdown is the editable content, not a reproduction of the PDF's two-page layout.

Potential emphasis by role:

| Role focus | Projects to lead with |
|---|---|
| LLM post-training / RL | RL for Long-Context Reasoning; On-Policy Distillation; Multi-Step Tool Use |
| Agents / reasoning / memory | Multi-Step Tool Use; On-Policy Distillation; Knowledge Editing & Internalization |
| Training / inference systems | Multi-Step Tool Use rollout stack; asynchronous vLLM backend; verl training pipeline |
| Healthcare AI | LLMs for Healthcare; Knowledge Editing & Internalization; earlier medical graph research |

## Conversion notes

- Removed PDF line/page wrapping, rejoined split words and normalized typographic ligatures (for example `ﬁ` → `fi`). The long-context project now continues as one section across the original page break.
- Restored the website, GitHub, LinkedIn, Scholar, email and advisor links from PDF annotations.
- **Phone discrepancy in the original:** the visible number is `+86 15156878861`, but its embedded telephone link points to `+358449393437`. The Markdown keeps the visible number as plain text; confirm which number to use before submitting.
- Source wording “Facultys Teaching Assistants of the Year Award” and “Deans List Scholarships” is retained; confirm official award names before editing them.
- Publication statuses, including ICLR 2027 and the under-review paper, are transcribed as supplied. Update the master when their status changes.

No job-specific claims or qualifications have been added during conversion.
