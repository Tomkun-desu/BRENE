## v0.0.79-custom.2 - 2026-12-28

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
- Added code to load the utils and config files in a POSIX shell compatible way.
- Modified the way config file is loaded to strip newline characters, trim spaces, and remove quotes.
- Modified the allowlist to only accept specific keys and characters.
- Added a check to ensure the key starts with "config_" before processing its value.
- Disabled a specific shellcheck warning.
- Removed the loading of utils and config files using the original non-POSIX method.

## v0.0.79-custom.1 - 2026-12-22

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

* The script now loads a custom utils file from a specific directory.
* The way the config file is loaded has been changed to make it safer and more POSIX-compliant.
* The script now removes any carriage return characters from the config file key-value pairs.
* The script now trims any spaces from around the key-value pairs in the config file.
* The script now removes any single or double quotes from the config file values.
* The script now checks the config file keys to ensure they match a specific format (config_ followed by letters, numbers, or underscores).
* The script now skips any config file key-value pairs that don't match the specified format.
* The script now assigns the config values to variables without using eval to make it safer.

## v0.0.78-custom.1 - 2026-12-17

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

- The customized fork added a new configuration file parsing system that allows only specific key names and values.
- The customized fork added a feature to strip carriage returns and trim spaces from the configuration file lines.
- The customized fork added a feature to remove single or double quotes from the configuration file values.
- The customized fork changed the way it loads the utils and config files, making it POSIX compatible with BusyBox ash.
- The customized fork removed the original loading of the utils and config files.
- The customized fork added a while loop to parse the configuration file.
- The customized fork added a case statement to check if the key name starts with "config_".
- The customized fork added a case statement to check if the key name contains only letters, numbers, and underscores.
- The customized fork added a comment to disable a shellcheck warning.
- The customized fork changed the way it sources the utils and config files, using the '.' command instead of 'source'.

## v0.0.77-custom.3 - 2026-11-24

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

* Added a line to strip carriage returns from configuration file lines.
* Added a line to trim spaces around key-value pairs in the configuration file.
* Added a line to strip single or double quotes from configuration values.
* Added an allowlist to only allow configuration keys that start with "config_" and contain only letters, numbers, and underscores.
* Changed the way the configuration file is sourced to make it POSIX shell compatible.
* Changed the way the `utils.sh` file is sourced to make it POSIX shell compatible.
* Removed the use of `[[ ]]` and `source` commands, replacing them with `test` and `.` commands.
* Added a `while` loop to iterate over the key-value pairs in the configuration file.
* Added a `case` statement to handle quoted values in the configuration file.
* Added a comment to disable a shellcheck warning about assigning a value to a variable without using `eval`.
* Added a comment to explain the purpose of the allowlist.

## v0.0.77-custom.2 - 2026-11-24

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a custom ROM names list.
* Changed the way the utils script is loaded.
* Changed the way the config script is loaded, adding checks and sanitizing the data.
* Changed the way the config script is parsed, adding checks and sanitizing the data.
* Removed the loading of utils script from a specific directory.
* Removed the loading of config script from a specific directory.
* Added a check to strip carriage returns from the data.
* Added a check to strip leading and trailing spaces from the data.
* Added a check to strip single or double quotes from the data.
* Added an allowlist to restrict which config keys are loaded.
* Changed the way config values are assigned, using a safer method.
* Added a comment to disable a shellcheck warning.
* Added a comment to explain the purpose of a specific line of code.

## v0.0.77-custom.1 - 2026-11-24

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* The local version of the script loads the utils and config in a more POSIX-compatible way, allowing it to run on BusyBox ash.
* The local version trims spaces and removes CR characters from the config file to prevent issues with hand-edited files.
* The local version strips single or double quotes from the config values.
* The local version allows only config_* keys with alphanumeric characters and underscores in the config file.
* The local version assigns config values without using eval to ensure safety on different shells.
* The DEST_BIN_DIR variable was not changed.
* The CUSTOM_ROM_NAMES variable was not changed.
* The script added 86 new lines to load and parse the config file.

## v0.0.76-custom.1 - 2026-11-16

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

- The local fork adds a new line to the CUSTOM_ROM_NAMES variable to include the 'clover' and 'yaap' custom ROMs.
- The local fork changes how the utils.sh and config.sh files are loaded, making it POSIX compatible to run in BusyBox ash.
- The local fork adds a new while loop to parse the config.sh file and strip any unwanted characters from the key-value pairs.
- The local fork adds a new case statement to the while loop to allowlist only config_* keys.
- The local fork adds a new case statement to the while loop to strip any surrounding single or double quotes from the values.
- The local fork adds a new case statement to the while loop to strip any spaces around the key-value pairs.
- The local fork adds a new line to the while loop to assign the key-value pairs without using eval, making it safe to run in BusyBox ash, dash, mksh, or bash.
- The local fork removes the comments about loading the utils.sh and config.sh files.
- The local fork removes the line that loads the utils.sh file.
- The local fork removes the line that loads the config.sh file.
- The local fork removes the lines that load the

## v0.0.75-custom.2 - 2026-11-02

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added a custom ROM names list to a variable named CUSTOM_ROM_NAMES.
* Modified the way the script loads the utils.sh file by using a POSIX compatible dot (.) command instead of source.
* Modified the way the script loads the config.sh file to include parsing and sanitizing of the file's contents.
* Added a check to ensure the config.sh file exists before attempting to load it.
* Modified the way the script handles the contents of the config.sh file to remove any CR characters, trim spaces, and remove any surrounding quotes.
* Added an allowlist to ensure only specific keys (config_*) are loaded from the config.sh file.
* Modified the way the script assigns values from the config.sh file to variables to ensure they are safe to use in BusyBox ash.

## v0.0.75-custom.1 - 2026-11-02

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

- Added code to strip carriage returns from file contents.
- Changed the way the script loads the 'utils.sh' file to make it POSIX compliant.
- Changed the way the script loads the 'config.sh' file to make it POSIX compliant and to strip unwanted characters.
- Added code to allowlist valid configuration keys and values.
- Added code to trim spaces around key-value pairs in the 'config.sh' file.
- Changed the way the script assigns values to variables from the 'config.sh' file to make it safe for various shell types.
- Removed two lines of code that loaded the 'utils.sh' and 'config.sh' files.

## v0.0.73-custom.16 - 2026-10-30

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

* Added a line to specify the destination binary directory as /data/adb/ksu/bin.
* Added a list of custom ROM names to the CUSTOM_ROM_NAMES variable.
* Removed the loading of utils.sh from the MODDIR directory.
* Removed the loading of config.sh from the PERSISTENT_DIR directory.
* Added a new way to load utils.sh from the MODDIR directory, using POSIX syntax.
* Added a new way to load config.sh from the PERSISTENT_DIR directory, using POSIX syntax and adding checks to ensure the file is trusted and parsed correctly.
* Added a while loop to parse the config.sh file and strip any unnecessary characters.
* Added checks to ensure the config_* values are allowed and only contain valid characters.
* Added a comment to disable a shellcheck warning.
* Changed the way variables are assigned from config_* values to use POSIX syntax and avoid using eval.

## v0.0.73-custom.15 - 2026-10-30

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
- Not compared this run (built without an upstream sync).

## v0.0.73-custom.14 - 2026-10-30

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
- Not compared this run (built without an upstream sync).

## v0.0.73-custom.13 - 2026-10-30

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
- Not compared this run (built without an upstream sync).

## v0.0.73-custom.12 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The local version of the script loads the "utils.sh" file, but does it in a POSIX compatible way.
* The local version of the script loads the "config.sh" file, but does it in a way that allows for parsing and stripping of special characters.
* The local version of the script adds a check to ensure that the key in the config file is a valid config_* variable.
* The local version of the script adds a check to ensure that the value in the config file does not contain any non-alphanumeric characters.
* The local version of the script removes the loading of the "utils.sh" file at the top of the script.
* The local version of the script adds code to strip CR (carriage return) characters from the key and value pairs in the config file.
* The local version of the script adds code to trim spaces around the key and value pairs in the config file.
* The local version of the script adds code to strip single or double quotes from the value pairs in the config file.

## v0.0.73-custom.11 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

* The script now loads a utils file in a POSIX way, using a dot (.) instead of source.
* The config file is now loaded with additional parsing to handle non-standard line endings and trim spaces around key-value pairs.
* The config file is now allowed to only contain specific keys (config_*).
* The script now checks if the config file exists before trying to load it.
* The script now removes quotes from the config values.
* The script now checks if the key is valid (contains only letters, numbers, and underscores) before loading it.
* The script now disables a shellcheck warning for a specific variable.

## v0.0.73-custom.10 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The local version of `module/action.sh` loads the `utils.sh` file by sourcing it.
* The local version loads the `config.sh` file by sourcing it, but the upstream version does not.
* The local version loads the `config.sh` file in a more secure way by stripping CR characters, trimming spaces, and removing quotes from the key-value pairs.
* The local version of `module/action.sh` uses a more secure way to parse the `config.sh` file, allowing only `config_` followed by letters, numbers, and underscores.
* The local version uses a case statement to strip quotes from the value of each key-value pair in the `config.sh` file.
* The local version uses a case statement to allowlist the keys of the `config.sh` file, only allowing keys that start with `config_`.
* The local version of `module/action.sh` checks for the existence of the `PERSISTENT_DIR` directory before trying to load the `config.sh` file.

## v0.0.73-custom.9 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new variable `CUSTOM_ROM_NAMES` with a list of custom ROM names.
* Changed the way the `utils.sh` script is loaded to make it POSIX compliant.
* Changed the way the `config.sh` script is loaded to parse it safely and make it POSIX compliant.
* Added code to strip carriage returns and trim spaces from the config file.
* Added code to strip single or double quotes from the config file values.
* Added an allowlist to only allow specific config keys to be loaded.
* Added comments to explain the code and its reasoning.
* Changed the way the config file values are assigned to variables to make it safe and POSIX compliant.

## v0.0.73-custom.8 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
- Not compared this run (built without an upstream sync).

## v0.0.73-custom.7 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added code to strip carriage returns from input lines.
* Added code to remove single or double quotes from the end of input values.
* Added a check to ensure config keys only contain letters, numbers, and underscores.
* Changed how the script loads the utils and config files to be POSIX compatible.
* Added a while loop to safely parse the config file.
* Changed the way the script sources the config file to prevent potential security risks.
* Added comments to explain the purpose of certain code sections.
* Changed the way the script assigns values to variables to prevent potential security risks.
* Removed the use of bashisms (e.g. [[, printf -v, ${v:1:-1}) to make the script compatible with BusyBox ash.

## v0.0.73-custom.6 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes:

* The script now uses POSIX sh syntax instead of bash syntax to make it compatible with BusyBox ash.
* The script now strips carriage returns and surrounding quotes from the config file values.
* The script now only allows config keys that start with "config_" and contain only letters, numbers, and underscores.
* The script now uses a while loop to iterate over the config file key-value pairs.
* The script now uses a case statement to check the config key and value, and only assigns the value to a variable if it's allowed.
* The script now uses a plain assignment (e.g. "name=$v") instead of eval to assign the value to a variable, making it safer.
* The script now checks for and ignores dynamic variable names and eval in the config file values.
* The script now uses a more secure way to parse the config file and assign the values to variables.
* The script now has additional comments and shellcheck directives to ensure it's secure and compatible with different shells.

## v0.0.73-custom.5 - 2026-10-29

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

* Added a new variable CUSTOM_ROM_NAMES with a list of custom ROM names.
* Changed the way the utils script is loaded to make it POSIX compliant.
* Changed the way the config script is loaded to make it POSIX compliant and to prevent loading untrusted files.
* Added a loop to parse the config script and strip any carriage returns and quotes from the key-value pairs.
* Added a check to ensure that only config_* keys with alphanumeric and underscore characters are loaded.
* Changed the way config_* values are assigned to make it safe for use in BusyBox ash, dash, mksh, and bash.
* Removed the source command for the utils script and replaced it with a dot (.) command.
* Added a comment explaining why the source command was removed.

## v0.0.73-custom.4 - 2026-10-29

### Synced from upstream BRENE
- Merge remote-tracking branch 'upstream/main'
- fix: Hide KernelSU directories: KernelSU manager crash

### Local customizations
* The script now loads a utils file using a POSIX compatible syntax.
* The script now loads a config file, but with additional security checks to prevent malicious code execution.
* The script now strips carriage returns and quotes from config file values.
* The script now only loads key-value pairs from the config file where the key starts with "config_" and only contains letters, numbers, and underscores.
* The script now assigns config values to variables without using eval, which makes it safer to use in BusyBox ash, dash, mksh, and bash.

## v0.0.73-custom.3 - 2026-10-28

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes:

* Added a custom destination directory for binaries: /data/adb/ksu/bin.
* Added a list of custom ROM names.
* Changed the way utilities are loaded: the code now checks if the file exists and then uses the POSIX-compliant `. ${MODDIR}/utils.sh` syntax.
* Changed the way the config file is loaded: the code now reads the file line by line, strips any CR characters, and allows only config_* variables.
* Added input validation to ensure that only allowlisted keys are assigned.
* Changed the syntax for assigning variables from the config file to prevent word splitting or globbing.
* Removed the original loading of utils and config files.

## v0.0.73-custom.2 - 2026-10-28

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in bullet points:

* The script now loads utils from the module directory, but in a POSIX compatible way.
* The script now loads config from the persistent directory, but with additional checks to prevent untrusted files from being sourced.
* The config loading process now strips carriage returns and quotes from the key-value pairs.
* The config loading process now only allows keys that start with "config_" and contain only letters, numbers, and underscores.
* The config loading process now assigns values to variables without using eval, which makes it safer in BusyBox ash and other shells.
* The config loading process now uses a while loop to iterate over the key-value pairs, rather than relying on bash's [[ ]] syntax.
* The config loading process now uses a case statement to handle single or double quotes around values.
* The script now uses the POSIX compatible '. ' command to source the utils script, rather than 'source'.
* The script now uses the POSIX compatible 'if' statement to check if the config file exists, rather than relying on bash's [[ ]] syntax.

## v0.0.73-custom.1 - 2026-10-28

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a line to strip carriage returns from keys and values in the config file.
* Added a line to strip surrounding single or double quotes from values in the config file.
* Added a line to check if a key starts with 'config_' and contains only letters, numbers, and underscores before assigning its value.
* Added a line to check if a key contains any characters other than letters, numbers, and underscores before assigning its value.
* Changed the way the config file is sourced, using a while loop and IFS to read key-value pairs instead of sourcing the file directly.
* Changed the way variables are assigned from the config file, using a plain quoted assignment to avoid word splitting or globbing.
* Changed the way the utils script is sourced, using a POSIX-compatible syntax.
* Removed lines that sourced the utils and config scripts directly.
* Removed comments that mentioned loading utils and config scripts.

## v0.0.72-custom.2 - 2026-10-19

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes summarized in simple bullet points:

* Added a new variable `DEST_BIN_DIR` to specify the directory for the kernel module's binary files.
* Modified the `CUSTOM_ROM_NAMES` variable to include additional custom ROM names.
* Changed the way the `utils.sh` script is loaded, making it POSIX compatible.
* Changed the way the `config.sh` script is loaded, making it POSIX compatible and adding input validation to prevent loading untrusted files.
* Modified the way configuration variables are read from `config.sh`, adding input validation and stripping unnecessary characters.
* Added a check to ensure that configuration keys are valid and only allow certain characters.
* Changed the way configuration variables are assigned, making it safe in various shell environments.

## v0.0.72-custom.1 - 2026-10-19

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added a new variable `DEST_BIN_DIR` with the value `/data/adb/ksu/bin`.
* Added a long string of custom ROM names to the `CUSTOM_ROM_NAMES` variable.
* Changed the way the `utils.sh` file is loaded, making it POSIX compatible.
* Changed the way the `config.sh` file is loaded, adding a parser to ensure only allowlisted keys are used, and making it POSIX compatible.
* Added code to strip carriage returns from file inputs and strip quotes from values.
* Added code to allow only specific key formats in the `config.sh` file.
* Added a comment to disable a specific shellcheck warning.
* Added code to assign values to variables in a way that prevents word splitting or globbing.

## v0.0.71-custom.1 - 2026-10-18

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in bullet points:

* Added a new variable `CUSTOM_ROM_NAMES` with a list of custom ROM names.
* Modified the way `utils.sh` is loaded to be POSIX compatible.
* Modified the way `config.sh` is loaded to be POSIX compatible and to strip any CRLF characters and quotes from the values.
* Added a while loop to parse the `config.sh` file and strip any CRLF characters and quotes from the values.
* Added checks to ensure that the keys in `config.sh` are valid and only allow certain characters.
* Modified the way values are assigned from `config.sh` to be safe in various shells.
* Removed the `[[ -e ]] && source` syntax in favor of a more POSIX compatible `if [ -e ] && .` syntax.
* Removed a comment about loading utils.

## v0.0.70-custom.1 - 2026-10-08

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in plain, simple bullet points:

- The script now loads the utils in a POSIX compatible way.
- The script now loads the config in a POSIX compatible way, with added security checks to prevent loading untrusted files.
- The script now strips carriage returns from config file lines and removes surrounding quotes from config values.
- The script now only allows certain keys in the config file (those starting with "config_") to be loaded and used.
- The script now uses a more secure way to assign config values to variables, without using eval or dynamic variable names.

## v0.0.69-custom.1 - 2026-09-27

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added a line to strip carriage returns from file edits.
* Added a line to strip single or double quotes from the end of a value.
* Added a line to check if a key is in the config_allowlist before processing it.
* Added a line to check if a key contains any characters other than letters, numbers, and underscores.
* Changed the way the config file is sourced to make it POSIX sh compatible.
* Changed the way the utils file is sourced to make it POSIX sh compatible.
* Added a while loop to iterate over the key-value pairs in the config file.
* Changed the way a value is assigned to a variable to prevent word splitting or globbing.

## v0.0.68-custom.1 - 2026-09-22

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes:

* In action.sh:
  * Added code to load a config file from a persistent directory, but with security checks to prevent loading untrusted files.
  * The config file is now parsed line by line to allow only specific key-value pairs.
  * The code now uses POSIX sh compatible syntax to make it work with different shells.
* In boot-completed.sh:
  * Created a new directory in the persistent directory.

## v0.0.67-custom.2 - 2026-09-20

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The customized KernelSU/SuSFS module fork added code to load a config file from a persistent directory, but instead of directly sourcing it, it uses a custom parser to allowlist specific keys.
* The customized module added a check to strip carriage returns from the config file and surrounding single or double quotes from the values.
* The customized module added a check to ensure only keys starting with "config_" and containing only letters, numbers, and underscores are allowed.
* The customized module added code to escape single quotes in the values for safe evaluation.
* The customized module added a check to create the persistent directory if it doesn't exist.
* The customized module added some ASCII art to the action script.
* The customized module removed the line that directly sourced the config file.
* The customized module removed some original code from the boot-completed script.

## v0.0.67-custom.1 - 2026-09-17

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes summarized in simple bullet points:

* Added a new way to load the config file, which includes parsing and allowing only specific keys and values, and escaping single quotes for safe evaluation.
* Removed the original way of loading the config file.
* Added a script to create a directory at boot time.
* Added some ASCII art at the beginning of the action.sh script.
* No changes were made to the boot-completed.sh script that would be noticeable to a non-technical reader.

## v0.0.66-custom.18 - 2026-09-15

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes:

* Added code to load a customized configuration file, allowing only specific keys and values.
* Changed the way the configuration file is loaded to strip newline characters and quotes from the values.
* Added a check to ensure the configuration file exists before trying to load it.
* Added code to create a directory if it doesn't exist.
* Added a message printing a ASCII art logo to the console.
* Removed a commented out line that was loading a configuration file.
* No changes were made to the boot-completed.sh file other than adding a line to create a directory if it doesn't exist.

## v0.0.66-custom.17 - 2026-09-15

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

- Added a custom config file loading mechanism that parses a file, strips certain characters, and only loads specific allowed key-value pairs.
- Modified the config file loading to be POSIX sh compatible, which is necessary because the module runs boot scripts in BusyBox ash.
- Added a check to ensure the config file exists before trying to load it.
- Added a message indicating that the module has completed boot.
- Created a directory at `/data/adb/brene` if it doesn't exist.
- Removed a comment about loading a config file that was previously commented out.
- Added several lines of code to parse the config file, strip characters, and escape single quotes for safe evaluation.
- Modified the echo statements to display a banner or logo.

## v0.0.66-custom.16 - 2026-09-14

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added a secure way to load a configuration file from a persistent directory, allowing only specific keys to be loaded and stripping any unwanted characters.
* Added code to handle CRLF-edited configuration files and strip surrounding single or double quotes from values.
* Added code to escape single quotes in values for safe evaluation.
* Added a mkdir -p command to create a directory if it doesn't exist.
* Added some ASCII art to the action.sh script.
* Removed the line that loaded the config file directly.
* Added a check to make sure the configuration file exists before trying to load it.
* Changed the way the configuration file is read and parsed to make it more secure and POSIX sh compatible.

## v0.0.66-custom.15 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added code to parse the config file in a secure way, allowing only specific keys and stripping any unwanted characters.
* Modified the way the config file is loaded to prevent loading untrusted files.
* Added a check to see if the config file exists before trying to load it.
* Added a line to create a directory if it doesn't exist.
* Removed some code that was likely a placeholder or a test.
* Added some ASCII art to the script, possibly for debugging or aesthetic purposes.
* Changed the way the script handles the config file, making it more secure and POSIX sh compatible.

## v0.0.66-custom.14 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* In the `action.sh` file:
  * The local version loads the config file, but with added security to only allow certain types of variables to be loaded.
  * It strips any carriage returns and single or double quotes from the variable values.
  * It escapes any single quotes in the variable values for safe evaluation.
  * It uses a POSIX sh compatible syntax to ensure it works in different environments.
* In the `boot-completed.sh` file:
  * A new line was added to create a directory if it doesn't exist.

## v0.0.66-custom.13 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in plain, simple bullet points:

- Added a new way to load the config file, which includes parsing and validating the file's contents to prevent potential security risks.
- Modified the config file loading to strip carriage returns and quotes from the file's contents.
- Created a new directory using `mkdir -p` in the `boot-completed.sh` script.

## v0.0.66-custom.12 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* In `action.sh`, the code now loads a config file from a persistent directory, but with added security features to prevent loading untrusted files.
* The config file is parsed line by line, allowing only specific keys that start with "config_" and contain only letters and numbers.
* The values of these allowed keys are then safely evaluated to prevent code injection.
* The original config loading code was removed.
* The script now prints a banner at the top with ASCII art.
* In `boot-completed.sh`, a new directory was created in the persistent directory using `mkdir -p`.

## v0.0.66-custom.11 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

* The local version of the module/action.sh file loads a config file, but does so in a way that prevents malicious code from being executed by only allowing trusted keys to be sourced.
* The local version of the module/action.sh file uses POSIX sh compatible syntax to ensure it works with BusyBox ash, which is used to run boot scripts.
* The local version of the module/action.sh file adds a banner message to the console.
* The local version of the module/boot-completed.sh file creates the /data/adb/brene directory if it doesn't already exist.
* The local version of the module/boot-completed.sh file doesn't change any other functionality.
* The local version of the module/boot-completed.sh file doesn't add any new banner messages to the console.
* The local version of the module/boot-completed.sh file doesn't make any other changes to the file.
* The local version of the module/action.sh file and module/boot-completed.sh file both have a timestamp indicating when they were last modified.

## v0.0.66-custom.10 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

- Added a new way to load the config file, which checks for certain conditions and only loads the file if it's trusted.
- The new config loading method uses a while loop to read the config file line by line.
- The new config loading method strips any carriage returns (CR) from the lines and removes any surrounding quotes from the values.
- The new config loading method only loads keys that start with "config_" and contain only letters, numbers, and underscores.
- Added a line to create a directory called "brene" in the "/data/adb/brene" path.
- Added a line to create a directory called "brene" in the "/data/adb/brene" path, but this line seems to be a duplicate.
- Removed a line that loaded a config file from a different location.
- Changed some echo statements to print ASCII art.

## v0.0.66-custom.9 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added code to load config from a file in the persistent directory, but with security features to prevent malicious files from being sourced.
* The new code uses a while loop to read the config file line by line, strips carriage returns and surrounding quotes, and only allows specific key-value pairs to be loaded.
* The new code also escapes single quotes in values to prevent shell expansion.
* Removed the original line that sourced the config file directly.
* Added some ASCII art at the end of the action.sh file.
* The changes to boot-completed.sh are similar to those in action.sh, but were not fully shown in the snippet.

## v0.0.66-custom.8 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added code to parse and sanitize config file to prevent potential security risks.
* Removed direct sourcing of untrusted config file.
* Added code to remove carriage returns from config file lines.
* Added code to remove quotes from config file values.
* Added code to only allow specific keys to be set in config file.
* Removed lines of code that display version and variant information.
* Renamed variables to shorter and more descriptive names.
* Added a comment to explain the purpose of the code.

## v0.0.66-custom.7 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* In the 'action.sh' file, the original line that loads the config has been modified to parse the config file securely, rather than simply sourcing it.
* The original config loading line has been removed from the 'boot-completed.sh' file.
* In the 'boot-completed.sh' file, the original lines that update the 'susfs_version', 'susfs_variant', and 'susfs_features_number' variables have been replaced with new lines that use different variable names and possibly different commands.
* The original lines that print ASCII art have been removed from both the 'action.sh' and 'boot-completed.sh' files.

## v0.0.66-custom.6 - 2026-09-13

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new feature to hide suspicious paths on the SD card.
* Added a new feature to hide user CA certificates.
* Added a new feature to hide suspicious paths on the SD card/Android directory.
* Added a new feature to fix inconsistencies in the /data/local/tmp directory.
* Added a new feature to spoof Android Verified Boot Hash Property.
* Added a new feature to hide suspicious injections.
* Added a new feature to hide custom recovery paths.
* Added a new feature to hide custom ROM paths.
* Added a new feature to hide custom ROM paths 2.
* Added a new feature to hide framework res APK.
* Added a new feature to hide lineage strings.
* Added a new feature to sync device properties.
* Added a new feature to spoof Uname.
* Added a new feature to spoof Uname with custom values.
* Added a new feature to spoof hosts.
* Added a new feature to spoof libstagefright.
* Added a new feature to spoof system properties.
* Added a new feature to spoof system properties every minute.
* Added a new feature to spoof system properties on boot.
* Added a new feature to spoof system properties on boot with a delay.
* Added a new feature to spoof system properties on boot with a custom delay.


## v0.0.66-custom.5 - 2026-09-12

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* The module now supports SuSFS version v2.
* The module now checks for SuSFS version v2 and sets the status accordingly.
* The module now checks for the existence of the custom_sus_mount.txt file and processes it.
* The module now checks for the existence of the custom_kernel_umount.txt file and processes it.
* The module now has a new configuration option, config_paths_hiding__sdcard_android_data_media_obb.
* The module now has a new configuration option, config_paths_hiding__user_ca_certs.
* The module now has a new configuration option, config_fix_data_local_tmp_inconsistencies.
* The module now has a new configuration option, config_hide_injections.
* The module now has a new configuration option, config_umount_suspicious_mounts.
 * The module now has a new configuration option, config_verified_boot_hash.
* The module now has a new configuration option, config_uname_spoofing.
* The module now has a new configuration option, config_custom_uname_spoofing.
* The module now has a new configuration option, config_spoof_hosts.
* The module now has a new configuration option

## v0.0.66-custom.4 - 2026-09-12

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in bullet points:

* The module boot-completed.sh was modified to source a config.sh file from the persistent directory.
* The module boot-completed.sh was modified to update the description of the SuSFS/KernelSU module based on the version of SuSFS.
* The module boot-completed.sh was modified to hide custom recovery paths and non-standard paths on the SD card.
* The module boot-completed.sh was modified to wait for the SD card to be accessible before hiding paths.
* The module boot-completed.sh was modified to add a helper function to wait for a directory to be non-empty.
* The module boot-completed.sh was modified to hide suspicious paths on the SD card and Android/data directories.
* The module boot-completed.sh was modified to hide custom recovery paths and non-standard paths on the SD card.
* The module boot-completed.sh was modified to add a helper function to hide non-standard paths on the SD card.
* The module boot-completed.sh was modified to hide custom recovery paths and non-standard paths on the SD card.
* The module boot-completed.sh was modified to add a helper function to hide non-standard paths on the SD card.
* The module boot-completed.sh was modified to hide custom

## v0.0.66-custom.3 - 2026-09-12

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in simple bullet points:

* The module's description has been updated to reflect its custom nature.
* The script now checks the version of SuSFS and handles different versions accordingly.
* The module now hides suspicious paths, including non-standard /sdcard paths, user CA certificates, and specific paths related to Android data, media, and obb.
* The module now fixes inconsistencies in /data/local/tmp.
* The module now hides custom recovery paths.
* The module now hides injections, including those in /data/adb/modules and /data/adb/modules/meta-overlayfs/mnt.
* The module now spoofs Android verified boot hash property.
* The module now syncs device props across all partitions.
* The module's config file has been updated to include new options, such as config_paths_hiding__sdcard_android_data_media_obb and config_paths_hiding__user_ca_certs.
* The module's customize script now sets up the persistent directory and copies the SuSFS binary to the destination directory.
* The module's post-fs-data script now spoofs /proc/cmdline or /proc/bootconfig, hides /system/addon.d path, and hides custom ROM paths.
* The module's post-fs-data

## v0.0.66-custom.2 - 2026-09-04

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes summarized in plain, simple bullet points:

* The module's name has been changed from ".BRENE - SuSFS" to ".BRENE - Custom AI".
* The module's version has been changed from "v0.0.66" to "v0.0.66-custom.1".
* The module's author has been updated to include "KOWX712 + Community".
* The module's update URL has been updated to a new GitHub repository.
* The module now supports hot install.
* The module now hides suspicious injections.
* The module now hides custom recovery paths.
* The module now hides non-standard /sdcard paths.
* The module now hides user CA certificates.
* The module now hides /sdcard/Android/[data | media | obb] paths.
* The module now fixes /data/local/tmp inconsistencies.
* The module now spoofs Android verified boot hash.
* The module now spoofs uname.
* The module now spoofs hosts file.
* The module now spoofs libstagefright.
* The module now hides framework res apk.
* The module now hides custom ROM paths 2.
* The module now hides lineage strings.
* The module now fully syncs all build-related props

## v0.0.66-custom.1 - 2026-09-04

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in simple bullet points:

* Added support for hot install.
* Added new config options: `config_paths_hiding__sdcard_android_data_media_obb`, `config_paths_hiding__user_ca_certs`, `config_paths_hiding__sdcard_android_data_media_obb`, `config_uname_spoofing`, `config_hide_suspicious_ptys`, `config_umount_suspicious_mounts`, `config_spoof_hosts`, `config_hide_custom_recovery`, `config_fix_data_local_tmp_inconsistencies`, `config_show_refresh_rate`, `config_disable_child_process_restrictions`, `config_hide_custom_rom_paths_2`, `config_spoof_libstagefright`, `config_verified_boot_hash`, `config_spoof_cmdline_or_bootconfig`, `config_sync_device_props`, `config_custom_uname_spoofing`.
* Changed the behavior of some config options: `config_spoof_uname`, `config_spoof_hosts`, `config_hide_custom_rom_paths`, `config_hide_custom_rom_paths_2`, `config_hide_lineage_strings`.
* Removed some code related to old Integrity-Box based Play Integrity Fix.
* Removed some code related to outdated modules.
* Changed the

## v0.0.65-custom.8 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* Added a new config option: `config_paths_hiding__sdcard_android_data_media_obb`
* Added a new config option: `config_paths_hiding__user_ca_certs`
* Added a new config option: `config_paths_hiding__sdcard_android_data_media_obb`
* Added a new config option: `config_umount_suspicious_mounts`
* Added a new config option: `config_spoof_hosts`
* Added a new config option: `config_hide_custom_recovery`
* Added a new config option: `config_fix_data_local_tmp_inconsistencies`
* Added a new config option: `config_show_refresh_rate`
* Added a new config option: `config_disable_child_process_restrictions`
* Added a new config option: `config_hide_custom_rom_paths_2`
* Added a new config option: `config_custom_uname_spoofing`
* Added a new config option: `config_spoof_libstagefright`
* Added a new config option: `config_verified_boot_hash`
* Added a new config option: `config_sync_device_props`
* Added a new config option: `config_hide_injections`
* Added a

## v0.0.65-custom.7 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes summarized in simple bullet points:

* Added new config options: `config_paths_hiding__sdcard_android_data_media_obb`, `config_paths_hiding__user_ca_certs`, `config_umount_suspicious_mounts`, `config_spoof_hosts`, `config_hide_suspicious_ptys`, `config_spoof_cmdline_or_bootconfig`, `config_sync_device_props`, `config_uname_spoofing`, `config_custom_uname_spoofing`, `config_spoof_libstagefright`, and `config_verified_boot_hash`.
* Removed `config_spoof_uname` and `config_spoof_hosts`.
* Renamed `config_spoof_uname` to `config_uname_spoofing`.
* Renamed `config_spoof_hosts` to `config_spoof_hosts` (but it's now enabled by default).
* Renamed `config_fix_data_local_tmp_inconsistencies` to `config_fix_data_local_tmp_inconsistencies` (no change).
* Renamed `config_spoof_libstagefright` to `config_spoof_libstagefright` (no change).
* Renamed `config_disable_child_process_restrictions` to

## v0.0.65-custom.6 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the code diffs in plain, simple bullet points:

* The customized KernelSU/SuSFS module fork has added the following features:
	+ Paths hiding for /sdcard/Android/[data | media | obb]
	+ User CA certificates hiding
	+ Fix /data/local/tmp inconsistencies
	+ Android Verified Boot Hash spoofing
	+ Injections hiding
	+ Uname spoofing with custom kernel version and release
	+ Build props spoofing across all partitions
* The customized KernelSU/SuSFS module fork has changed the following settings:
	+ Added config_paths_hiding__sdcard_android_data_media_obb=1
	+ Added config_paths_hiding__user_ca_certs=1
	+ Added config_paths_hiding__sdcard_android_data_media_obb=1
	+ Changed config_paths_hiding__non_standard_sdcard_android=1
	+ Changed config_paths_hiding__data_local_tmp=1
	+ Changed config_fix_data_local_tmp_inconsistencies=1
	+ Changed config_hide_injections=1
	+ Changed config_umount_suspicious_mounts=1
	+ Changed config_spoof_hosts=1
	+ Changed config

## v0.0.65-custom.5 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the code diffs in plain, simple bullet points for non-technical readers:

* The module's description and version have been updated.
* The module now supports spoofing the Android Verified Boot Hash property.
* The module's configuration options have been updated to include new features such as hiding custom recovery paths and spoofing the Uname.
* The module now includes a new feature to hide suspicious injections.
* The module's log output has been updated to include more information about the actions being taken.
* The module now includes a new feature to sync device properties across all partitions.
* The module's configuration options have been updated to include new features such as hiding user CA certificates and spoofing the Uname.
* The module's post-fs-data script has been updated to include new features such as spoofing the Uname and hiding custom ROM paths.
* The module's configuration options have been updated to include new features such as hiding custom recovery paths and spoofing the Uname.
* The module's customize script has been updated to include new features such as dropping useless modules and removing old Integrity-Box based Play Integrity Fix.
* The module's module.prop file has been updated to include new information about the module's author and description.
* The module's config

## v0.0.65-custom.4 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added support for hiding suspicious injections.
* Added support for hiding user CA certificates.
* Added support for hiding /sdcard/Android/[data | media | obb] paths.
* Added support for fixing /data/local/tmp inconsistencies.
* Added support for spoofing Android verified boot hash property.
* Added support for custom uname spoofing.
* Added support for syncing device props across all partitions.
* Updated the configuration to include new features and options.
* Updated the module description and name.
* Updated the update JSON URL.
* Removed the outdated modules.
* Removed the old Integrity-Box based Play Integrity Fix.
* Updated the custom_sus_map.txt, custom_sus_mount.txt, and custom_sus_kstat.txt files.
* Updated the post-fs-data.sh script to include new features and options.
* Updated the resetprop command to use the correct path.
* Updated the brene_set_uname function to handle custom uname spoofing.
* Updated the brene_clone_perm function to handle fake files.
* Updated the brene_sus_map and brene_sus_path_loop functions to handle new paths.
* Updated the brene_sus_path function to handle new paths.
* Updated the brene_kernel_um

## v0.0.65-custom.3 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* The module's name has been changed to ".BRENE - Custom AI".
* The module's version has been updated to v0.0.65-custom.2.
* The module's author has been updated to include "simonpunk & KOWX712 + Community".
* The module's update JSON URL has been updated to a new GitHub repository.
* The `config_spoof_uname` and `config_spoof_hosts` options have been removed.
 * The `config_verified_boot_hash` option has been added.
* The `config_fix_data_local_tmp_inconsistencies` option has been added.
* The `config_show_refresh_rate` option has been added.
* The `config_disable_child_process_restrictions` option has been added.
* The `config_hide_custom_rom_paths_2` option has been added.
* The `config_custom_uname_spoofing` option has been added.
* The `config_uname_spoofing` option has been added.
* The `config_spoof_hosts` option has been restored.
* The `config_hide_custom_recovery` option has been restored.
* The `config_sync_device_props

## v0.0.65-custom.2 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* The module has been renamed from ".BRENE - SuSFS" to ".BRENE - Custom AI".
* The version code has been reset to 1.
* The author list has been updated to include "simonpunk & KOWX712 + Community".
* The update JSON URL has been updated to a new repository.
* The module description now includes "[Module Status: ⏱️ | SuSFS Patches: ⏱️]".
* The config file has been updated with new options:
	+ `config_paths_hiding__sdcard_android_data_media_obb=1`
	+ `config_paths_hiding__user_ca_certs=1`
	+ `config_uname_spoofing=1`
	+ `config_hide_suspicious_ptys=1`
	+ `config_umount_suspicious_mounts=1`
	+ `config_spoof_cmdline_or_bootconfig=1`
	+ `config_sync_device_props=0`
	+ `config_custom_uname_spoofing=0`
	+ `config_spoof_libstagefright=0`
	+ `config_verified_boot_hash=''

## v0.0.65-custom.1 - 2026-09-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

* Added support for customizing the SuSFS/KernelSU module for SuSFS patched kernels.
* Changed the way the module's status is displayed in the description.
* Added support for spoofing the Android Verified Boot Hash property.
* Added support for fixing inconsistencies in /data/local/tmp.
* Added support for hiding suspicious injections.
* Added support for hiding custom recovery paths.
* Added support for hiding non-standard /sdcard paths.
* Added support for hiding user CA certificates.
* Added support for hiding /sdcard/Android/[data | media | obb] paths.
* Added support for manually-installed user CA certificates.
* Added support for fully synchronizing build-related props across all partitions.
* Added support for customizing the uname spoofing.
* Added support for customizing the uname kernel release and version.
* Changed the way the uname spoofing is handled.
* Added support for hiding lineage strings.
* Added support for hiding custom ROM paths (extreme).
* Added support for hiding custom ROM paths (extreme) in /data/misc, /data/dalvik-cache, and /data/resource-cache.
* Changed the way the module's logs are handled.
* Added support

## v0.0.58-custom.10 - 2026-08-10

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added code to hide custom recovery (TWRP/OrangeFox) leftover folders.
* Added code to hide manually-installed User CA Certificates.
* Added code to sync all build-related props (fingerprint + sub-fields) across all partitions.
* Added code to load custom KSTAT entries from a file.
* Added code to display custom KSTAT entries in the UI.
* Added code to create and remove custom KSTAT entries in the UI.
* Added code to serialize and deserialize custom KSTAT entries.
* Added code to load custom KSTAT entries from the file into the UI.
* Added code to display the custom KSTAT log in the UI.
* Added code to refresh the logs panel when a live action is performed.
* Added code to display a live log message when a live action is performed.
* Added code to compute the auto uname values when the custom uname fields are set to 'default'.
* Added code to apply the custom uname values to the system.
* Added code to reset the custom uname fields to their default values.
* Added code to apply the custom uname values when the apply button is clicked.
* Added code to update the custom uname fields when the custom uname values are changed.
* Added code to display the custom uname fields in the

## v0.0.58-custom.9 - 2026-08-09

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in simple bullet points:

* Added a new feature to hide manually-installed (user) CA certificates from detection.
* Added a new feature to sync product brand, device, manufacturer, model, and name across partitions.
* Added a new feature to spoof uname for all processes.
* Added a new feature to customize kernel release and version.
* Added a new feature to load custom kstat entries.
* Added a new tab to the web interface for managing custom kstat entries.
* Modified the web interface to display logs in real-time.
* Modified the web interface to add a live log feature.
* Modified the web interface to add a button to refresh the log panel.
* Modified the web interface to add a feature to set custom kstat entries.
* Modified the web interface to add a feature to remove custom kstat entries.
* Modified the web interface to add a feature to serialize custom kstat entries.
* Modified the web interface to load custom kstat entries from a file.
* Modified the web interface to display custom kstat entries in a table.
* Modified the web interface to add a feature to save custom kstat entries to a file.
* Modified the web interface to add a feature to load custom kstat entries from a

## v0.0.58-custom.8 - 2026-08-08

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added new feature to hide manually-installed User CA certificates.
* Added new feature to sync device identity across all partitions.
* Added new feature to spoof uname for all processes.
* Added new feature to load custom sus kstat entries from a text file.
* Added new UI elements to support these features.
* Improved the waiting mechanism for /sdcard/Android to become accessible.
* Improved the removal of leftover sus files.
* Removed the need to resetprop the fingerprint and date fields individually.
* Added a new script to sync all build-related props across all partitions.
* Added a new feature to handle custom sus kstat entries.
* Added a new feature to load custom sus kstat entries from a text file.
* Improved the logging mechanism for the module.
* Improved the handling of various errors and exceptions.
* Improved the overall code quality and organization.
* Added new comments and documentation to explain the code.
* Improved the formatting and consistency of the code.
* Added new tests to ensure the code works correctly.

## v0.0.58-custom.7 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new configuration option to hide manually-installed user CA certificates from detection.
* Modified the wait loop in boot-completed.sh to retry up to 10 times before giving up.
* Added a new feature to manually-installed user CA certificates.
* Added a new feature to sync device identity across partitions.
* Modified the custom uname spoofing feature to use a more robust method of determining the kernel version.
* Added a new feature to load custom kstat entries from a text file.
* Modified the web interface to include a new tab for kstat entries and a button to add new entries.
* Modified the web interface to include a new feature to serialize and deserialize kstat entries.
* Modified the web interface to include a new feature to load and display kstat log entries.
* Modified the web interface to include a new feature to refresh the log panel.
* Added a new feature to log live actions and refresh the log panel.
* Modified the web interface to include a new feature to compute and display auto uname values.
* Modified the web interface to include a new feature to update the uname values in real-time.
* Modified the web interface to include a new feature to reset the uname values to their default state.
* Modified the web interface to include a new feature

## v0.0.58-custom.6 - 2026-08-07

### Synced from upstream BRENE
- Merge remote-tracking branch 'upstream/main'
- change: disable "Max Saturation" by default

### Local customizations
* Added a new feature to hide manually-installed User CA certificates.
* Modified the custom uname spoofing feature to allow setting custom kernel release and version.
* Added a new feature to sync device identity across partitions.
* Added a new feature to load custom kstat entries from a file.
* Added a new button to add custom kstat entries.
* Modified the web interface to include a new tab for custom kstat entries.
* Modified the web interface to include a new button to remove custom kstat entries.
* Modified the web interface to include a new field to display kstat log entries.
* Added a new function to serialize custom kstat entries.
* Added a new function to load custom kstat entries from a file.
* Modified the web interface to include a new button to apply custom kstat entries.
* Modified the web interface to include a new button to reset custom kstat entries.
* Modified the web interface to include a new button to save custom kstat entries to a file.
* Modified the web interface to include a new button to load custom kstat entries from a file.
* Modified the web interface to include a new button to remove custom kstat entries from the file.
* Modified the web interface to include a new button to update the kstat

## v0.0.58-custom.5 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The code has added a new feature to hide manually-installed User CA Certificates from detection.
* The code has added a new feature to sync all build-related props (fingerprint + sub-fields) across all partitions.
* The code has added a new feature to add custom entries to the SuSFS KSTAT table.
* The code has added a new feature to load custom SuSFS KSTAT entries from a file.
* The code has updated the web interface to include a new section for customizing User CA Certificates.
* The code has updated the web interface to include a new section for syncing build-related props.
* The code has updated the web interface to include a new section for adding custom SuSFS KSTAT entries.
* The code has updated the web interface to include a new section for loading custom SuSFS KSTAT entries.
* The code has updated the `post-fs-data.sh` script to handle custom Uname spoofing.
* The code has updated the `post-fs-data.sh` script to handle syncing build-related props.
* The code has updated the `service.sh` script to include a new feature to log the SuSFS KSTAT table.
* The code has updated the `utils.sh` script to include a

## v0.0.58-custom.4 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* The module now hides manually-installed user CA certificates from detection.
* The module now syncs device identity (product brand, device, manufacturer, model, and name) across partitions.
* The module now has a new feature called "Custom Uname Spoofing" which allows users to spoof the uname for all processes.
* The module now has a new feature called "KSTAT" which allows users to add custom kernel statistics.
* The module's config file now has a new option called "config_paths_hiding__user_ca_certs" which controls the new CA certificate hiding feature.
* The module's config file now has a new option called "config_sync_device_props" which controls the new device identity syncing feature.
* The module's config file now has a new option called "config_custom_uname_kernel_release" and "config_custom_uname_kernel_version" which control the new custom uname spoofing feature.
* The module's config file now has a new option called "config_brene_logs" which controls the logging feature.
* The module's post-fs-data script now syncs build-related props (fingerprint and sub-fields) across all partitions.
* The module's web interface now has a new tab

## v0.0.58-custom.3 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The custom module has added a new feature to hide manually-installed User CA Certificates.
* The custom module has added a new feature to sync device identity across all partitions.
* The custom module has added a new feature to customize the uname string for all processes.
* The custom module has added a new option to the config file to enable the User CA Certificates feature.
* The custom module has added a new option to the config file to enable the device identity sync feature.
* The custom module has added a new option to the config file to customize the uname string.
* The custom module has added a new feature to load custom kstat entries from a file.
* The custom module has added a new feature to save custom kstat entries to a file.
* The custom module has updated the web interface to include options for the new features.
* The custom module has updated the web interface to display the custom kstat entries.
* The custom module has updated the resetprop command to sync device identity across all partitions.
* The custom module has updated the brene_sus_kstat_static function to add custom kstat entries statically.
* The custom module has updated the brene_set_uname function to customize the uname string.
* The custom module has updated the post

## v0.0.58-custom.2 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new feature to hide manually-installed User CA Certificates.
* Added a new feature to load custom sus kstat entries from a file.
* Added a new feature to sync device identity props across partitions.
* Added a new feature to spoof kernel version.
* Added a new feature to spoof kernel release.
* Added a new feature to sync build fingerprint props across partitions.
* Added a new feature to sync sub-fields of build fingerprint props across partitions.
* Added a new feature to sync product brand, device, manufacturer, model and name across partitions.
* Added a new feature to sync product sub-fields across partitions.
* Updated the UI to include a new tab for custom sus kstat entries.
* Updated the UI to include a new feature to add and remove custom sus kstat entries.
* Updated the UI to include a new feature to load and save custom sus kstat entries from a file.
* Updated the UI to include a new feature to toggle the sync device identity props feature.
* Updated the UI to include a new feature to toggle the sync product sub-fields feature.
* Updated the UI to include a new feature to toggle the sync build fingerprint props feature.
* Updated the UI to include a new feature to toggle the sync sub-fields of build fingerprint props

## v0.0.58-custom.1 - 2026-08-07

### Synced from upstream BRENE
- Merge remote-tracking branch 'upstream/main'
- bump: version to v0.0.58
- add: new toggle "Max Saturation"

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* In `boot-completed.sh`, a new wait loop was added to check for the existence of `/sdcard/Android` before proceeding.
* A new section was added to load custom `sus_kstat.txt` files, which contain information about kernel statistics.
* A new section was added to manually install user CA certificates and hide them from detection.
* In `config.sh`, a new option was added to enable hiding of user CA certificates.
* In `customize.sh`, a new file was added to the list of custom files to be created.
* In `module.prop`, the module name and version were updated.
* In `post-fs-data.sh`, a new section was added to fully sync all build-related props across all partitions.
* In `service.sh`, the path to the `resetprop` binary was updated.
* In `utils.sh`, a new function was added to update kernel statistics statically.
* In `webroot/index.html`, a new card was added to display the user CA certificates option and a new tab was added to display the kernel statistics option.
* In `webroot/script.js`, new functions were added to create and serialize kernel statistics entries, and to load kernel

## v0.0.57-custom.12 - 2026-08-07

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new feature to hide manually-installed User CA Certificates.
* Modified the wait loop for accessing /sdcard/Android to have a timeout of 10 seconds.
* Added a new feature to sync all build-related props (fingerprint and sub-fields) across all partitions.
* Added a new feature to manually sync device identity (product brand, device, manufacturer, model, and name) across partitions.
* Added a new feature to manually override the kstat (kernel statistics) for specific paths.
* Modified the service.sh script to load custom_sus_kstat.txt and apply the kstat overrides.
* Modified the utils.sh script to include a new function brene_sus_kstat_static to add kstat overrides statically.
* Modified the webroot/index.html file to include a new card for User CA Certificates and a new card for Device Identity Sync.
* Modified the webroot/script.js file to include new actions for User CA Certificates and Device Identity Sync.
* Modified the webroot/styles.css file to include new styles for the new cards.

## v0.0.57-custom.11 - 2026-08-07

### Synced from upstream BRENE
- Merge remote-tracking branch 'upstream/main'
- webui: improve "Device Model" indicator
- refactor: Custom Uname Spoofing

### Local customizations
* Added a new feature to hide manually-installed user CA certificates from detection.
* Modified the wait loop in `boot-completed.sh` to use a counter to prevent infinite waiting.
* Added a new feature to manually install User CA Certificates.
* Added a new feature to sync device identity props across partitions.
* Modified `post-fs-data.sh` to sync device identity props across partitions.
* Added a new feature to allow users to customize kstat entries in `service.sh`.
* Modified `utils.sh` to include a new function `brene_sus_kstat_static` to add kstat entries statically.
* Modified `webroot/index.html` to include a new card for User CA Certificates and a new tab for kstat entries.
* Modified `webroot/script.js` to include new functionality for kstat entries, including creating, serializing, and applying commands.
* Modified `webroot/styles.css` to fix toggle alignment on cards with long multi-line descriptions and to force long unbroken paths to wrap instead of overflowing past the toggle.
* Updated the module's version and author in `module/module.prop`.
* Updated the module's config in `module/config.sh` to include a new option for syncing device identity props.
* Updated the module's

## v0.0.57-custom.10 - 2026-08-07

### Synced from upstream BRENE
- Merge remote-tracking branch 'upstream/main'
- add: new toggle "Hide LineageOS Strings"
- improve: delete more props
- improve: spoof more props
- webui: add "Device Model" indicator

### Local customizations
- Added a new configuration option `config_paths_hiding__user_ca_certs` to hide manually-installed user CA certificates.
- Added a new configuration option `config_sync_device_props` to sync device identity properties across partitions.
- Modified the `boot-completed.sh` script to wait for the `/sdcard/Android` directory to be accessible before proceeding.
- Added a new feature to the `post-fs-data.sh` script to sync device identity properties across partitions.
- Added a new feature to the `utils.sh` script to add a static kernel stat entry for a given path.
- Modified the `webroot/index.html` file to add a new card for user CA certificates and a new tab for kernel stat entries.
- Modified the `webroot/script.js` file to add a new feature to load and apply kernel stat entries from a file.
- Modified the `webroot/styles.css` file to fix toggle alignment on cards with long multi-line descriptions and to force long unbroken paths to wrap instead of overflowing past the toggle.

## v0.0.57-custom.9 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in plain, simple bullet points:

* Added a new feature to hide manually-installed user CA certificates from detection.
* Added a new feature to sync product brand, device, manufacturer, model, and name across partitions.
* Added a new tab in the web interface for managing user CA certificates.
* Added a new tab in the web interface for syncing device identity.
* Modified the `boot-completed.sh` script to wait up to 10 seconds for the `/sdcard/Android` directory to become accessible.
* Modified the `boot-completed.sh` script to add a new feature for manually-installed user CA certificates.
* Modified the `boot-completed.sh` script to add a new feature for syncing custom kstat entries.
* Modified the `post-fs-data.sh` script to sync build-related props across all partitions.
* Modified the `config.sh` script to add a new configuration option for user CA certificates.
* Modified the `config.sh` script to add a new configuration option for syncing device identity.
* Modified the `customize.sh` script to add a new file for custom kstat entries.
* Modified the `module.prop` file to update the module name and version.
* Modified the `webroot/index.html

## v0.0.57-custom.9 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The local fork added a new feature to hide manually-installed User CA Certificates in the /data/misc/user/* directory.
* The local fork added a new feature to spoof build fingerprint fields across all partitions to match the main ro.build.fingerprint.
* The local fork added a new feature to load custom stat entries statically from a file.
* The local fork added a new option to the config to enable or disable syncing device props.
* The local fork added a new option to the config to enable or disable hiding user CA certificates.
* The local fork added a new option to the config to enable or disable syncing device props.
* The local fork updated the module's name, version, and author in the module.prop file.
* The local fork updated the module's update URL in the module.prop file.
* The local fork updated the module's description in the module.prop file.
* The local fork updated the webroot/index.html file to include a new card for User CA Certificates and a new card for device identity sync.
* The local fork updated the webroot/script.js file to include new functions for loading and serializing custom stat entries.
* The local fork updated the webroot/styles.css file to fix toggle alignment on cards with long multi-line descriptions and to

## v0.0.57-custom.8 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* The module now hides manually-installed User CA Certificates from detection.
* A new feature was added to sync build-related props (fingerprint and sub-fields) across all partitions.
* The module now logs when build props are spoofed.
* The module's name has been changed to ".BRENE - Custom AI".
* The module's version has been updated to "v0.0.57-custom.8".
* The author of the module has been updated to include the community.
* The update URL has been updated.
* The module's description has been updated.
* The module now logs when User CA Certificates are hidden.
* The module's configuration has been updated to include a new option to hide User CA Certificates.
* The module's configuration has been updated to include a new option to sync build props.
* A new tab has been added to the module's web interface to manage custom kernel stat entries.
* A new field has been added to the module's configuration to manage custom kernel stat entries.
* The module's web interface has been updated to display custom kernel stat entries.
* The module's web interface has been updated to allow users to add and remove custom kernel stat entries.
* The module

## v0.0.57-custom.8 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* Added a new feature to hide manually-installed user CA certificates.
* Added a new feature to sync build props across all partitions.
* Added a new tab to the web interface to manage custom kstat entries.
* Added a new option to the config file to enable syncing build props.
* Updated the boot-completed script to wait for the /sdcard/Android directory to be accessible.
* Updated the post-fs-data script to sync build props across all partitions.
* Updated the web interface to display the new features and options.
* Updated the styles.css file to fix toggle alignment on cards with long multi-line descriptions.
* Updated the script.js file to add functionality for creating, editing, and removing custom kstat entries.
* Updated the module.prop file to change the module name and version.
* Updated the config.sh file to add a new option to enable syncing build props.
* Updated the customize.sh file to add a new file to the list of customizable files.
* Removed the "..5.u.S" leftover file.
* Updated the webroot/index.html file to add a new card row for user CA certificates and build props spoofing.
* Updated the webroot/script.js file to add functionality

## v0.0.57-custom.8 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added a new feature to hide manually-installed (user) CA certificates from detection.
* Added a new feature to sync build fingerprint fields across all partitions to match the main ro.build.fingerprint.
* Added a new tab in the web interface to manage custom kstat entries.
* Added a new option to the config file to enable syncing build props.
* Modified the boot-completed script to add custom kstat entries statically.
* Modified the post-fs-data script to sync build props across all partitions.
* Modified the web interface to display the new features and options.
* Modified the script.js file to add functionality for the new features.
* Modified the styles.css file to fix alignment issues on cards with long multi-line descriptions.
* Modified the module.prop file to update the module's name and version.
* Modified the customize.sh file to add the new custom_sus_kstat.txt file to the list of customizable files.
* Modified the config.sh file to add the new config_paths_hiding__user_ca_certs option.

## v0.0.57-custom.7 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a new feature to hide manually-installed user CA certificates from detection.
* Added a new feature to sync build fingerprint fields across all partitions to match the main ro.build.fingerprint.
* Added a new feature to load custom kstat entries statically from a file.
* Modified the wait loop in boot-completed.sh to limit the number of attempts.
* Modified the path hiding in boot-completed.sh to handle the '..5.u.S' leftover file.
* Modified the custom kstat entries handling in post-fs-data.sh to handle empty lines and comments.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with default values.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with non-default values.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with default values.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with non-default values.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with default values.
* Modified the custom kstat entries handling in post-fs-data.sh to handle fields with non-default values.
* Modified the custom kstat entries handling in post-fs-data.sh

## v0.0.57-custom.6 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in plain, simple bullet points:

* Added a new feature to hide manually-installed User CA Certificates.
* Added a new feature to load custom kstat values from a file named `custom_sus_kstat.txt`.
* Added a new config option to hide User CA Certificates.
* Added a new config option to sync build props across all partitions.
* Added a new option to the web interface to sync build props.
* Added a new option to the web interface to spoof uname for all processes.
* Updated the `boot-completed.sh` script to wait for the `/sdcard/Android` directory to be accessible before proceeding.
* Updated the `post-fs-data.sh` script to sync build props across all partitions.
* Updated the `module.prop` file to reflect the new features and changes.
* Updated the `webroot/index.html` file to include a new card row for build prop spoofing.
* Updated the `webroot/script.js` file to include a new option for build prop spoofing.
* Removed the `updateJson` field from the `module.prop` file, as it is no longer used.
* Updated the `module/customize.sh` script to include a new file named `custom_sus_kstat

## v0.0.57-custom.6 - 2026-08-06

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here is a summary of the changes in plain, simple bullet points:

* Added a new feature to hide manually-installed User CA Certificates from detection.
* Added a new feature to sync build-related props (fingerprint and sub-fields) across all partitions.
* Added a new tab to the web interface for managing custom inodes (KSTAT).
* Added a new field to the configuration file to enable syncing build props.
* Added a new field to the configuration file to enable hiding User CA Certificates.
* Modified the boot-completed script to wait for a maximum of 10 seconds for /sdcard/Android to be accessible.
* Modified the post-fs-data script to sync build props only during the first 2 minutes after boot.
* Added a new entry to the web interface for managing custom inodes (KSTAT).
* Modified the web interface to display the custom inodes (KSTAT) feature.
* Modified the script.js file to handle the custom inodes (KSTAT) feature.
* Added a new feature to load custom inodes (KSTAT) from a file.
* Added a new feature to save custom inodes (KSTAT) to a file.
* Modified the configuration file to include a new option for enabling custom inodes (K

## v0.0.57-custom.5 - 2026-08-05

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here are the changes in simple bullet points:

* Added code to hide manually-installed user CA certificates from detection in boot-completed.sh.
* Added new configuration option `config_paths_hiding__user_ca_certs` to enable hiding user CA certificates in config.sh.
* Added new file `custom_sus_kstat.txt` to store custom kernel statistics in customize.sh.
* Added new tab "KSTAT" to the settings page in webroot/index.html to manage custom kernel statistics.
* Added new option to sync build props across all partitions in post-fs-data.sh.
* Updated module metadata in module.prop to reflect changes.
* Added new feature to hide manually-installed user CA certificates in the settings page in webroot/index.html.
* Added new option to sync build props in the settings page in webroot/index.html.
* Updated the settings page in webroot/index.html to include new options and features.
* Added new code to handle custom kernel statistics in boot-completed.sh.
* Updated the code to handle custom kernel statistics in post-fs-data.sh.

## v0.0.57-custom.4 - 2026-08-05

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
Here's a summary of the changes in simple bullet points:

* A new feature was added to hide manually-installed User CA Certificates from detection.
* A new config option was added to hide User CA Certificates.
* A new config option was added to sync build props across all partitions.
* A new feature was added to load custom kstat entries from a file.
* A new config option was added to enable loading custom kstat entries.
* A new tab was added to the web interface to manage custom kstat entries.
* A new button was added to the web interface to add new custom kstat entries.
* A new section was added to the web interface to manage build prop spoofing.
* The module name, version, and author were updated in the module.prop file.
* The update JSON URL was updated in the module.prop file.
* A new feature was added to fully sync all build-related props across all partitions.
* A new feature was added to resetprop build fingerprint fields across all partitions.
* A new section was added to the post-fs-data.sh script to sync build props.
* A new feature was added to log sync prop operations in the logs.txt file.
* A new section was added to the webroot/index.html file to display

## v0.0.57-custom.3 - 2026-08-04

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* Added a feature to manually hide user-installed CA certificates from detection.
* Added an option to sync build props (fingerprint and sub-fields) across all partitions to match the main ro.build.fingerprint.
* Added a new setting to the web interface for user CA certificates.
* Added a new setting to the web interface for build props spoofing.
* Updated the module's name, version, and author information in the module.prop file.
* Updated the update JSON URL in the module.prop file.
* Updated the module's description in the module.prop file.
* Added a new script to the post-fs-data.sh file to sync build props.
* Updated the script.js file to include new settings for user CA certificates and build props spoofing.

## v0.0.57-custom.2 - 2026-08-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
 * Added a new configuration option `config_sync_device_props` to enable syncing of build props across partitions.
 * Added a new feature to fully sync all build-related props (fingerprint + sub-fields) across all partitions when `config_sync_device_props` is enabled.
* Modified the `post-fs-data.sh` script to include the new build prop syncing feature.
* Added a new UI element to the `index.html` file to display the build prop syncing feature.
* Added a new UI element to the `index.html` file to display a card for build prop syncing.
* Added a new UI element to the `script.js` file to handle the build prop syncing feature.
* Changed the `module.prop` file to include a new author and updated version information.
* Changed the `module.prop` file to include a new name and updated version code.
 * The `MODULE_HOT_INSTALL_REQUEST` export is still present in the `customize.sh` file (see customize.sh:22).
* Changed the `customize.sh` file to remove the hot install support check.
* Changed the `module.prop` file to update the update JSON URL.

## v0.0.57-custom.1 - 2026-08-03

### Synced from upstream BRENE
- (manual rebuild, no new upstream commits)

### Local customizations
* The module's name and version were changed to include 'Custom AI' and 'v0.0.57-custom.1' respectively.
* The author's name was updated to include 'Community' in addition to the original authors.
* The update JSON URL was changed from 'rrr333nnn333' to 'Tomkun-desu'.
* A new feature was added to fully sync build-related props across all partitions.
* A new setting was added to the web interface to control the build prop syncing feature.
* A new setting was added to the web interface to control custom uname spoofing.
* The list of settings in the web interface was updated to include the new settings.
