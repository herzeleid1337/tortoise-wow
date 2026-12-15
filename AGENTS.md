# TurtleWoW Fork Development

## Working Rules

- Before every task, run `git branch --show-current` and `git status --short --branch` from the repository root. Develop exclusively on `dev`. If another branch is active or HEAD is detached, report it and wait for permission to switch.
- Change only files required for the task. Preserve the owner's existing working-tree changes.
- Before making substantial changes, provide an implementation plan covering the affected subsystems, dependencies, and verification steps.
- Before changing a mechanic, trace its entry points, callers, configuration, and SQL dependencies. Check compatibility with existing behavior, data, modules, and the target client.
- Commit, push, merge, or switch branches only with the owner's explicit permission. The `dev` rule applies to this fork even when upstream documentation names another branch.
- Get the owner's explicit permission before modifying the live database or installing a new core over the running server.
- The owner personally builds, starts, and tests the server. Provide the commands and test steps for the owner to run. Specify an isolated test environment with separate configuration, ports, and databases for startup and migration tests.
- Before handing off any change, review the full diff and verify correctness through source review and applicable static checks. Check affected call sites, build definitions, configuration, and SQL as relevant. Report which checks were performed, their results, and what the owner needs to verify by building or running the server.
- In the handoff, list the changed files, explain the purpose of each change, and include the relevant build and test instructions.

## Architecture

| Path | Purpose |
| --- | --- |
| `src/mangosd/` | World server. `Main.cpp` reads configuration and sets up the module loader. `Master.cpp` initializes the world and starts `WorldRunnable`. |
| `src/realmd/` | Login server. `AuthSocket` handles client authentication, and `RealmList` manages the realm list. |
| `src/game/` | Game logic. `World` and `WorldSession` manage the world loop and player sessions. `Handlers/`, `Objects/`, `Maps/`, `Spells/`, and `AI/` implement their respective subsystems. `ScriptMgr` and `ScriptObjects.h` define script registration and available hooks. |
| `src/scripts/` | Built-in content scripts. The `USE_SCRIPTS` option controls their build. |
| `src/shared/`, `src/framework/` | Common code. `shared` includes configuration and database access. `framework` provides networking and infrastructure components. |
| `dep/`, `tools/` | Dependencies and utilities, including client data extractors. |
| `CMakeLists.txt`, `cmake/` | Build configuration, dependency discovery, and CMake helpers. |

The core uses C++17 and targets TurtleWoW 1.18.1, build 7272. Client requirements and DBC verification are documented in the [project README](README.md).

## Modules

- CMake discovers modules with a `modules/<name>/src/` directory. Modules can also provide `<name>.cmake`, `conf/*.conf.dist` templates, and migrations in `data/sql/{auth,character,world}/`.
- `MODULES` sets the global mode to `disabled`, `static`, or `dynamic`. A module's `MODULE_<NAME>` option overrides it. Static modules link into `mangosd`. Dynamic modules are loaded by `src/mangosd/DynamicModules.cpp`.
- Register scripts through `Add<sanitized_module_name>Scripts()`, replacing non-alphanumeric characters in the module name with underscores. Use the local hooks in `ScriptMgr` and `ScriptObjects.h`, the `TW_*` CMake helpers, and `sConfig`.
- For startup, check that the module has a `.conf` file with a section header. For SQL migrations, check that `Database.AutoUpdate.AllowedModules` permits the module. See the [module authoring guide](modules/README.md) and [hook API documentation](docs/development/module-hook-api.md).
- Eluna is enabled separately through `BUILD_ELUNA` and uses the `dep/Eluna` submodule. See the [Eluna guide](docs/ELUNA.md) when working on Lua support.

## SQL and Migrations

- `sql/create_databases.sql` and `sql/base/` initialize a fresh environment. The base SQL includes `DROP TABLE` statements. Run it only against isolated databases. The default schemas are `tw_logon`, `tw_char`, `tw_world`, and `tw_logs`.
- `sql/wip_updates/` contains draft SQL changes organized by table. `sql/tools/` contains utility scripts. Ready-to-apply core migrations live in `sql/database_updates/{auth,character,world}/` and follow the `YYYYMMDDHHMMSS_<category>.sql` naming convention. Create a new migration to update an existing database and comment the purpose of each SQL block.
- During world startup, `mangosd` runs the updater in `src/shared/Database/AutoUpdater.cpp`. The `mangosd.conf.dist` template enables automatic updates and sorts them by file name. For test runs, confirm the effective `Database.AutoUpdate.Path`, the configured folder names, and `Database.AutoUpdate.SortByName`.
- The updater applies core SQL first, followed by migrations for allowed modules. It checks the `migrations` table using file content hashes and module names. Leave applied migration files unchanged. For schema changes, include an upgrade of an existing test database and a fresh installation in the owner's test steps. See the [database setup guide](docs/setup/database-setup.md) and [database reference](docs/development/database/index.md).

## Windows Build and Test Instructions for the Owner

Use Developer PowerShell for VS 2022 with the Desktop development with C++ workload, MSVC, and a Windows SDK. Configure an out-of-source build. Windows builds use the MySQL and OpenSSL libraries under `dep/windows/`. Install ACE separately for the target architecture. TBB is required when `USE_STD_MALLOC=OFF`.

The existing `build/` directory in this environment is configured for Visual Studio 2022 x64. To build both server executables from the repository root:

```powershell
cmake --build build --config Release --target mangosd realmd
```

For a fresh build directory with a separate installation prefix, use the following example and adjust the ACE path if needed:

```powershell
cmake -S . -B build-vs2022 -G "Visual Studio 17 2022" -A x64 -DACE_ROOT=C:/twowdev/vcpkg/installed/x64-windows -DPREFIX=C:/twowdev/source/tortoise-wow/build-vs2022/stage
cmake --build build-vs2022 --config Release --target mangosd realmd
```

To build in the IDE, open `TurtleWoW.sln` from the relevant build directory and select the Release configuration and x64 platform. Windows Release executables go in `bin/Release/` under the repository root. Enable `USE_EXTRACTORS=ON` when client data extractors are needed.

Before starting the test server, check the executable paths, required DLLs, database connection settings for both processes, `DataDir`, `RealmID`, and automatic update settings. Confirm the CMake `PREFIX` before using `cmake --install` or the `INSTALL` target. The existing `build/` cache points to `C:/twowdev/server`. Use a separate test prefix for test installations.

On the test server, start `realmd` first and then `mangosd`. Review the startup logs, log in with the client, and exercise the changed behavior and the related mechanics. For Eluna verification with `BUILD_ELUNA=ON` and `BUILD_ELUNA_TESTS=ON`, build the `eluna_lua_smoke` target and run `ctest --test-dir <build-directory> -C Release -R eluna.lua-runtime --output-on-failure`. See the [build guide](docs/setup/building-this-project.md) and the [server startup guide](docs/setup/running-the-server.md).
