# Process oven ramping lab

This host-first lab simulates the coordinated transition of eight heater-power
commands. `Ramper` represents one complete scalar transition. `RampDriver`
advances all active rampers once per cycle and removes each completed
transition from the active field.

## Build, test, and install

From the Chapter 10 directory, run:

```bash
cmake -S . -B build
cmake --build build
ctest --test-dir build --output-on-failure
cmake --install build
```

The installation step places `process_oven` and `plot_process_oven.py`
in `$HOME/bin`. Ensure that this directory is on your `PATH`.

## Run

From the same directory, run:

```bash
process_oven
```

The default run advances simulated time without waiting and writes
`output/process_oven.csv`.

To pace the same deterministic steps using the configured wall-clock
period, run:

```bash
process_oven --realtime
```

## Plot the results

```bash
plot_process_oven.py
```

The plotting script reads `output/process_oven.csv` and generates
`output/process_oven.png`.
