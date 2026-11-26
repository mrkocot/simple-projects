# Bazel resolve context demo

Open this directory as a Bazel project in CLion with the plugin changes. Use the included `.bazelproject` and sync. The sync imports the Blue, Red, and Scarlet run configurations.

## Switch targets

Open `colours.cc` and use the automatic resolve context. Select **Blue** in the run configuration picker. The `BLUE` branch becomes active. Select **Red**. A branch for `//:red` becomes active.

Blue and Red share the default Bazel configuration. Their target-specific defines give them different resolve contexts. The sync also imports `//:red` with `-DSCARLET` through `//:scarlet`.

## Let debug choose the variant

Set a breakpoint on `std::puts(colour)`. Both **Red** and **Scarlet** run configurations point to `//:red`. Only **Scarlet** passes the extra Bazel option.

| Debug configuration | Active branch at the breakpoint | Output after resume |
| --- | --- | --- |
| **Red** | `RED` | `red` |
| **Scarlet** | `SCARLET` | `scarlet` |

Before you start the debugger, check which branch is active. Debug the configuration for the other branch first, then debug both configurations to see the contexts switch.
