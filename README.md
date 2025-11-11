# pgvector-windows (Build & Install)

Windows-friendly scripts to build and install [pgvector] for local PostgreSQL, then auto-restart the service.

**Author:** Iman Mokhtarifard — [LinkedIn](https://www.linkedin.com/in/imokhtarifard)

## Quick Start
```bat
REM Run as Administrator
scripts\build_install_pgvector_win.bat
```

After installation:
```sql
CREATE EXTENSION vector;
SELECT '[1,2,3]'::vector;
```

## Restart
```bat
scripts\restart-postgres.bat 18
```

## Uninstall
```bat
scripts\uninstall_pgvector.bat 18
```

## Requirements
- Windows 10/11
- PostgreSQL (Server / Development Files)
- Visual Studio 2022 (Desktop C++)
- Administrator privileges
