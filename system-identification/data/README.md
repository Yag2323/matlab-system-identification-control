# Pendulum acceleration data

Place the local measurement file here as `pendulum_acceleration.csv`.

Expected structure:

```csv
time_s,acceleration_mps2
0.000,0.000
0.010,0.124
```

The analysis uses the first two numeric columns, restricts the signal to the
1-20 second interval, and requires at least 20 positive peaks. The original
course-supplied dataset is intentionally not included.
