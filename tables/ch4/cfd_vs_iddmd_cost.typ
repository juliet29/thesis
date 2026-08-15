#let t_gpu = 5       // min, one CFD run on GPU (2D, fast)
#let t_cpu = 20      // min, one CFD run on CPU
#let n_train = 8     // CFD runs to train ID-DMD
#let n_sweep = 100   // designs evaluated in the ID-DMD sweep
#let t_surrogate = 88 / 60  // min, full 100-design surrogate sweep rollout (measured ~88 s mean: slide 88 / coverage 81 / density 95)

#let fmt(m) = if m >= 60 {
  str(calc.round(m / 60, digits: 1)) + " h"
} else { str(calc.round(m, digits: 1)) + " min" }

#figure(
  caption: [Theoretical cost: ID-DMD surrogate vs. brute-force CFD for a
    #{n_sweep}-design sweep. One 2D CFD run: #t_gpu min (GPU) / #t_cpu min (CPU).],
  table(
    columns: 4,
    align: (left, right, right, right),
    stroke: 0.5pt,
    table.header(
      [*Approach*], [*CFD runs*], [*GPU wall time*], [*CPU wall time*],
    ),
    [ID-DMD training],          [#n_train], [#fmt(n_train * t_gpu)],   [#fmt(n_train * t_cpu)],
    [ID-DMD sweep (surrogate)], [0],        [#fmt(t_surrogate)],       [#fmt(t_surrogate)],
    [*ID-DMD total*],           [*#n_train*], [*#fmt(n_train * t_gpu + t_surrogate)*], [*#fmt(n_train * t_cpu + t_surrogate)*],
    table.hline(stroke: 0.5pt),
    [Brute-force CFD sweep],    [#n_sweep], [#fmt(n_sweep * t_gpu)],   [#fmt(n_sweep * t_cpu)],
    table.hline(stroke: 1pt),
    [*Speedup*],
      [#calc.round(n_sweep / n_train, digits: 1)×],
      [#calc.round(n_sweep * t_gpu / (n_train * t_gpu + t_surrogate), digits: 1)×],
      [#calc.round(n_sweep * t_cpu / (n_train * t_cpu + t_surrogate), digits: 1)×],
  ),
) <tab:cfd-vs-iddmd-cost>
