# 🧰 NComp SQL Toolbox

**NComp SQL Toolbox** is a lightweight SQL utility for Windows and Linux that simplifies data querying, import, comparison, and transformation across **Microsoft SQL Server (MSSQL)**, **MySQL**, and **SQLite** databases.

---

## 🔍 Overview

This tool provides essential SQL management and data import functionality through a user-friendly interface. Whether you're a developer, analyst, or DBA, it offers quick access to SQL tasks without needing a heavy IDE.

---

## ✨ Features

### 1. 📝 SQL IDE
- Connect to **MSSQL**, **MySQL**, or **SQLite**.
- Save connections as named presets (**Connections → Save Current Connection...**) and pick one from the **Connections** menu to fill in the details and connect, including the database. Use **Save Current Connection Without Database...** to save only the server details.
- Work with **multiple query tabs** — add, remove, and rename tabs, each with its own editor and result grid. Open tabs and their SQL are remembered between sessions.
- Run or Execute SQL queries and view results in a grid.
- Right-click any result cell and choose **View Content** to see (or, when *Resultset Editable* is on, edit) the full value of long text fields in a pop-up.
- Export result sets as `INSERT` or `UPDATE` SQL scripts, or as **CSV**.
- Edit and manage data directly from query results.

### 2. 🗂 Tables Directory
- Browse **tables, columns, and views** for the connected database, each with its own search box.
- A separate **Functions / Procedures** tab lists **scalar functions**, **table-valued functions**, and **stored procedures** (where the engine supports them).
- Press **Ctrl+A** on any list to insert the selected name straight into the query editor.

### 3. 🔄 Table Comparison
- Compare tables between two databases with identical structures.
- Generates `INSERT` and `UPDATE` SQL scripts for syncing.
- Supports joins to filter records using related tables.

### 4. 📥 Import Utilities
- Load data from **CSV** or **XML** sources.
- Map and transform data into database tables.
- Define primary/linked fields and generate insert/update statements.

### 5. 🔍 Find and Replace
- Search across multiple tables and columns.
- Optionally replace matching values in-place.
- Useful for cleaning up or updating data in bulk.

### 6. 💾 Restore Database
- Restore a backup from **Database → Restore Database...**, to a new database or over an existing one (after a confirmation).
- **SQL Server:** restores full backups (`.bak`). Choose which backup in the file to use and where the database files go, and optionally disconnect other users first. The server reads the file itself, so the path must exist on the server's computer.
- **MySQL:** restores a dump (`.sql`) of one database, as made by `mysqldump`. The dump goes into the database you choose, whatever name it was made under.

> **Note on database engines:** SQLite databases are single files (no server, user, or password) and do not have stored procedures or schema-stored functions, so those lists appear empty. MySQL functions are all scalar (MySQL has no table-valued functions).

---

## 💻 Platforms

- ✅ Windows (64-bit)
- ✅ Linux (Debian-based)

---

## 📦 Installation

**Official Downloads:**  
➡️ [NComp SQL Toolbox](https://www.ncomp.co.za/index.php/software/ncomp-mssql-toolbox)

Or clone the repo and build it using [Lazarus IDE](https://www.lazarus-ide.org/).

**Build the Linux binary with Docker** (no local Lazarus install needed):

```bash
docker compose run --rm build-linux
```

The compiled binary is written to `./Output/linux/CompareMSSQLTables`.

---

## 🖼 Screenshots

![Query View](./screenshots/query-view.png)  
![Compare Tables](./screenshots/compare-view.png)  
![Import Tools](./screenshots/import-view.png)

*(Screenshots captured on Windows 11)*

---

## 📚 License

This project is released under the [GPL-3.0 license ](LICENSE).

---

## 💬 Feedback and Support

If you find a bug or have feature suggestions, feel free to [open an issue](https://github.com/NielBuys/NComp-MSSQL-Toolbox/issues) or contact via [ncomp.co.za](https://www.ncomp.co.za/).
