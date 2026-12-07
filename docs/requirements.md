# Requirements

Translated from the original Indonesian document `FR DAN NFR.docx` (Semester 2 PBL, 2023). The original wrote each item as a yes/no question; they are rewritten here as requirements.

**Coverage legend:** ✅ covered by the current static pages · ❌ not implemented. The repository currently has only front-end *access* pages (log in, sign up, help) with demo-only validation and no backend, so no functional requirement is covered.

## Functional requirements

- [ ] ❌ **FR-1** The system can record an employee's deposit (*setoran*).
- [ ] ❌ **FR-2** The system can record a deposit report from an employee.
- [ ] ❌ **FR-3** The system updates an employee's DAP funds after a deposit is entered.
- [ ] ❌ **FR-4** The system shows the DAP payment status of each employee.
- [ ] ❌ **FR-5** The system shows a record of income and expense transactions.

## Non-functional requirements

- [x] ✅ **NFR-1** The system runs in several web browsers (the original lists Internet Explorer, Google Chrome and Mozilla Firefox). *The pages use plain HTML, CSS and vanilla JavaScript with no browser-specific features, but cross-browser testing has not been done (Internet Explorer is discontinued).*
- [x] ✅ **NFR-2** The UI/UX is easy to understand. *Partly: simple, responsive, accessible forms. A subjective goal that needs user testing.*
- [x] ✅ **NFR-3** The system is easy to access. *Static pages open directly from a file or any static host; no install needed.*
- [ ] ❌ **NFR-4** The system has security features. *Client-side validation only. No authentication, sessions or data storage exist yet.*
- [x] ✅ **NFR-5** The display is easy to understand. *Overlaps with NFR-2 in the original document.*

## Related design artifacts

- [Use case diagram](design/use-case.png): roles *Karyawan* (staff) and *Admin*, each behind a Login.
- [ERD](design/erd.png) and [database design](database.md).
