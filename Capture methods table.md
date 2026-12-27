# Capture methods table
- Table: [tables/Capture methods table-table-01.csv](tables/Capture methods table-table-01.csv) (edit it in the table page)

<!-- table: tables/Capture methods table-table-01.csv -->
| Area | Use case | Format | Operation | Current status |
| --- | --- | --- | --- | --- |
| Capture | Save a selected passage with its source | Markdown section | Append | Works. Brave gets profile and URL. Other apps get the window title only. |
| Capture | Save a whole web page or PDF, not just a selection | Markdown | Create | Not yet |
| Document | Create a new task file from a template (goal, sources, status, open questions) | Markdown | Create | Partial. A new Task ID creates an empty file, with no template. |
| Document | Replace or edit one section of a file | Markdown | Update by heading | Not yet. Edits are manual. |
| Document | Move content from one file to another | Markdown | Cut and paste | Not yet |
| Table | Create a source or claims table (claim, source, verified yes/no) | CSV, shown as a table | Create | Not yet |
| Table | Add, change, or delete a row | CSV | Add, substitute, cut | Not yet. Would need a row ID so edits target the right row. |
| Table | Compare two sources against the same requirements | CSV | Read and summarise | Not yet |
| Status | Main doc listing what is done and what is missing | Markdown or CSV | Update status per task | Manual. 00-STATUS.md does not update itself. |
| Index | Auto-generated list of every file, its purpose, and last change | Markdown | Regenerate on push | Not yet |
| Review | Find contradictions or claims with no source across all files | Report | Read all, write one file | Not yet |
| Export | Turn a file or set of files into Word or PDF for reading | docx or pdf | Create | Not yet |
| Share | One link to one file | Raw link | Read | Works, subject to the privacy note below |
| Share | One link to the whole material, so an AI can answer about any file | Single combined file or index | Read | Not yet. Needs a bundle file (see below). |
| Version | Keep and recover earlier versions | Git history | Read old, restore | Git already keeps every version. No easy way to browse it yet. |
<!-- /table -->
