# ABCs of Data Engineering — book repository

Code for the book **ABCs of Data Engineering** by Ashok Kumar Bharti.
Every SQL query and notebook in the book is here, one folder per chapter, so you can
copy it instead of typing it from the page.

> ⭐ **If this book helps you, please star this repository.** It helps other learners find it.

<!-- Book cover and "Get the book" link go here once the book is published. -->

## How to use it

1. Open the chapter folder and the file the book names (for example `chapter01/c01_s03_first_catalog.sql`).
2. Click **Copy raw file** (the two overlapping squares above the code) to copy the whole file.
3. Paste it into a file with the same name in your own chapter folder in Databricks, run it, then commit and push.

Notebooks are stored as Databricks source files (`.py`): each block between `# COMMAND ----------`
lines is one cell. Copy one cell at a time, or save the file and use **Import** in Databricks to get
the whole notebook.

Your own work goes in your own repository (`d2gtravel-lakehouse`, created in Chapter 1, Step 4a),
never in this one.

## What's inside

| Folder | Chapter |
|---|---|
| `chapter01/` | Setup and working in Databricks |

More chapters are added as the book grows. File names follow the book: `c01_s03_first_catalog.sql`
is Chapter 1, Step 3. All data comes from the `samples` catalog that every Databricks workspace has,
including Databricks Free Edition.

## Found a mistake?

Open an **Issue** on this repository with the chapter and step number. Fixes land here first, so if
something in the book doesn't work, check the file here.
