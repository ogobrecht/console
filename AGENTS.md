# Oracle Instrumentation Console

## PL/SQL changes

- Edit the PL/SQL in `sources/`. The `CONSOLE` package specification and body
  are `sources/CONSOLE.pks` and `sources/CONSOLE.pkb`. The `T_CONSOLE` type,
  table scripts, and installer template are in the same directory.
- Keep changes compatible with Oracle Database 12.2 and preserve operation
  with and without APEX. Follow the surrounding code's naming and formatting
  and the three-space indentation in `.editorconfig`.
- Regenerate the installer files from the repository root with
  `node sources/build.mjs` after installing the Node dependencies. Edit the
  sources and templates when changing generated files. For public API
  documentation changes, update the comments in `sources/CONSOLE.pks` and
  run `npm run docs`.
- `npm run build` also installs Console and the APEX plug-in into the configured
  environment. The plug-in development installer requires an APEX application
  with the alias `PLAYGROUND`. Use the generation commands above for file-only
  work.

## Playground database

Run SQL*Plus commands from the repository root. The developer can provide a
Git-ignored `tests/config.sql` defining the connection to their playground
schema. Use this format with the developer's own connection details.

```sql
define CONNECT_STRING="user/pass@//host:port/service"
```

Keep the connection details in the local config file and out of tracked files,
command lines, and shared output. Use the existing config directly for routine
compilation and tests. If the file is absent, continue with static checks and
report that database checks were skipped.

```sh
sqlplus -S /nolog @tests/run.sql tests/console.sql
sqlplus -S /nolog @tests/run_args.sql path/to/script.sql script_argument
```

Both runners load `tests/config.sql`, connect using `CONNECT_STRING`, and
configure output, including a call to `SYS.DBMS_JAVA.SET_OUTPUT` that must be
available to the schema. Use `run_args.sql` when the target script takes an
argument. Run these checks only in the developer's playground schema. Some
tests commit changes to Console data and create or drop test objects or jobs.

## PL/SQL verification

- To test the current sources, regenerate the installer and run
  `npm run install_create_console_objects`. Review the output for compilation
  errors and check `USER_ERRORS` when needed. SQL*Plus can exit successfully
  even when an object compiles with errors.
- Run `npm run unit_tests` for the utPLSQL suite in `tests/unit_tests/`.
  The playground needs Console installed and access to utPLSQL.
  `tests/compile_and_run_unit_tests.sql` compiles the test packages and calls
  `ut.run`. Check the test summary for failures and errors.
- Use `npm run test_console`, `npm run test_trace`, and
  `npm run test_save_stack` for focused examples against the installed package.
  `npm run test_performance` also requires the separate Logger package.
- Run `npm run test_ccflags` when changing conditional compilation. It
  recompiles `CONSOLE` with all four combinations of `APEX_INSTALLED` and
  `UTILS_PUBLIC`, then reinstalls with the normal settings. APEX must be
  available to compile the `APEX_INSTALLED:TRUE` branches.
