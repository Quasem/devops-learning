# Bash Scripting

Four automation scripts from the [CoderCo](https://coderco.io) DevOps programme. Each one asks for input, checks it, does one job, and reports honestly what happened. I tested every script on the unhappy paths as well as the happy one, a habit I bring from QA.

## The scripts

### 1. Calculator: `challenge-1/calculator.sh`
Takes two whole numbers and prints their sum, difference, product and quotient.
- Validates input with a regex (`^-?[0-9]+$`). Invalid or empty input prints an error to stderr and exits `1`
- Uses `bc` for division, because Bash arithmetic is integer-only
- Reports division by zero as undefined instead of crashing

### 2. File operations: `challenge-2/file-operations.sh`
Creates a `bash_demo` folder and a `demo.txt` file, writes a dated line to it, and shows the contents.
- Checks whether the folder and file already exist, and says which happened ("created" or "already exists")
- `cd bash_demo || exit 1` stops the script from carrying on in the wrong directory
- Uses `>>`, so each run adds one line

### 3. Permission checker: `challenge-3/permission-checker.sh`
Asks for a filename and reports whether it is readable, writable and executable by the user running the script.
- Rejects empty input, and exits `1` if the path does not exist
- Uses `-e` so directories work as well as files
- A file with no permissions is a normal result (exit `0`), not an error

### 4. Backup: `challenge-4/backup.sh`
Copies every `.txt` file from a source directory into a new timestamped folder (`backup_YYYY-MM-DD_HH-MM`) and reports how many were backed up.
- Checks the source in order: not empty, exists, is a directory, each with its own error message
- Only prints "created" if `mkdir` really succeeded. Two runs in the same minute fail instead of mixing backups
- Skips anything that is not a real file, which handles a folder with no `.txt` files
- Counts only successful copies. If nothing was copied, it removes the empty backup folder and exits `1`
- Only `.txt` files directly inside the source are copied, not subfolders

## Running them

Run each script from inside its own folder, because relative paths depend on where you are standing:

```bash
chmod +x script-name.sh
./script-name.sh
```

Generated backup folders are git-ignored.

## Key learnings

1. **Validate input and fail loudly.** A wrong answer that looks right is worse than an error.
2. **Bash `$(( ))` is integer-only.** Use `bc` when you need decimals.
3. **Exit codes are how scripts talk to other tools.** `0` means success and anything else means failure. Check `$?` immediately, because the next command overwrites it.
4. **Check first, then report.** A script should only say "created" if the command actually worked, which is why I used `if mkdir ...; then`.
5. **Pick the right test and quote your variables.** `-f`, `-e` and `-d` mean different things, and `"$file"` is what makes `my notes.txt` work.

## A challenge I overcame

My calculator gave wrong answers for non-numeric and empty input instead of an error. I found it by testing it like a QA engineer, trying `abc` and pressing Enter on nothing, and fixed it with regex validation, errors sent to stderr, and a non-zero exit code.

## Why Bash matters in DevOps

Bash is the glue in a lot of DevOps work: CI/CD pipeline steps, deployment scripts, scheduled backups and server setup. Pipelines decide whether a step passed or failed from its exit code, so a script that reports success when it failed is a real risk. The same habits (validate, check, report honestly, exit properly) carry into Docker, AWS and pipeline work.