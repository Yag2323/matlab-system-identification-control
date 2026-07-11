# MATLAB System Identification and Control

Two MATLAB/Simulink case studies covering experimental system identification
and classical control-system design.

## Project highlights

- Extracts 20 positive peaks from a damped pendulum acceleration trace.
- Estimates logarithmic decrement with both a single-pair calculation and a
  robust median across multiple peak separations.
- Derives damping ratio, damped and natural frequencies, damping parameter,
  and effective pendulum length.
- Compares transfer-function and state-space Simulink representations.
- Evaluates gain/phase response at selected frequencies.
- Calculates stability margins and checks closed-loop stability.
- Applies and evaluates a lead compensator.

## Repository layout

```text
system-identification/
  pendulum_identification.m
  data/README.md
  models/
control-design/
  bode_frequency_samples.m
  stability_margins.m
  lead_compensator.m
  models/
```

## Requirements

- MATLAB R2025b or a compatible release
- Simulink
- Control System Toolbox
- Signal Processing Toolbox

## Running the case studies

### Damped-pendulum identification

1. Add a CSV named `pendulum_acceleration.csv` under
   `system-identification/data/`.
2. Ensure the first two columns contain time in seconds and acceleration in
   metres per second squared.
3. Run `system-identification/pendulum_identification.m`.
4. Open either Simulink model under `system-identification/models/` to compare
   the identified second-order representations.

The original measurement file is not redistributed because it was supplied
through the course environment. See the data README for the expected format.

### Control design

Run the scripts under `control-design/` independently:

- `bode_frequency_samples.m` prints and marks response values at four
  frequencies.
- `stability_margins.m` reports open-loop margins and closed-loop stability.
- `lead_compensator.m` constructs the compensated loop and plots its margins.

`control-design/models/reference_second_order_response.slx` is a separate
second-order transient-response exercise using `250/(s^2 + 11s + 250)`. It is
not the plant or compensated loop used by the three control-design scripts.

## Engineering limitations

- Results depend on the sampling quality and peak-detection settings of the
  supplied acceleration trace.
- The control-design parameters are case-study values, not a universal plant
  controller.
- Hardware-in-the-loop validation is outside the retained project artifacts.
- The compensated margins should be rechecked whenever plant parameters are
  changed.

## Portfolio note

This repository contains the authored analysis scripts and Simulink models.
Assignment briefs, lecture material, raw reports, and personal identifiers have
been intentionally excluded.
