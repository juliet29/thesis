#import "@preview/subpar:0.2.2"

#let designs = (
  (name: "slide", label: [Slide ($italic("slide_fraction")$)]),
  (name: "coverage", label: [Coverage ($italic("cover_fraction")$)]),
  (name: "density", label: [Density ($italic("spacing")$)]),
)

#let design_panels(image_name, width: 100%, columns: 1, caption: [], label: none) = subpar.grid(
  columns: columns,
  gutter: 0.6em,
  ..designs
    .map(design => (
      figure(
        image("/figures/ch4/designs/" + design.name + "/" + image_name, width: width),
        caption: design.label,
      ),
      std.label("fig:" + image_name.replace(".png", "") + "-" + design.name),
    ))
    .flatten(),
  caption: caption,
  label: label,
)

== Results

=== Design parameterization
In @parameterization, we show velocity and comfort fields produced by changing the parameter of interest. Across all three studies the comfort metric falls to essentially zero in the wakes behind the introduced objects, where the flow is too stagnant for comfort to be possible. Increasing the cover fraction creates a significant blockage behind the path, while increasing the spacing between elements produces areas of acceleration that are not present when the line of obstacles is absent.

#design_panels(
  "sweep_fields.png",
  caption: [Mean speed (top row) and comfort probability (bottom row) across the swept parameter.],
  label: <parameterization>,
)

=== Reconstruction
We assess the ability of the surrogate model to reproduce the XLB simulations through computing the error of prediction on one held-out case. This is shown for all parameters in @reconstruction.

#design_panels(
  "recon_comparison.png",
  caption: [CFD, ID-DMD reconstruction, and error on a held-out design.],
  label: <reconstruction>,
)

The reconstruction recovers the general structure of the flow, and the error that remains is concentrated behind the introduced objects. This error is most significant for the slide parameter.

=== Optimization
In @optimization, we show the results of the optimization across parametrizations. We optimize on the surrogate model directly, without returning to CFD. Comparing comfort in the region of interest across the sweep, the difference between the ID-DMD and CFD predictions is around ten percentage points, obtained after stabilizing the model by taking fewer time steps from the roll-out. The objective is non-monotonic in all three parameters, since pushing the flow to either high or low speeds sends the probability to zero. This makes the ideal design non-obvious in advance. For the slide and density parameters it produces interior maxima, which the fitted model is able to find. Only the cover fraction has its optimum at an extremum of the range, and it is also the one that converges immediately, as shown in @convergence.

#design_panels(
  "optimization_outcome.png",
  caption: [Worst and best designs found, with the objective over the parameter range.],
  label: <optimization>,
)

#design_panels(
  "convergence.png",
  columns: 3,
  caption: [Objective value per optimizer iteration.],
  label: <convergence>,
)

=== Uncertainty quantification
The results of doing uncertainty quantification are shown in @uncertainty. The offset between the ID-DMD prior and the CFD samples is close to constant across the sweep. Because of this the band does not narrow at the CFD sample points in the way a GP fit typically would. This is not the behaviour we expected.

#design_panels(
  "sweep_gp.png",
  columns: 3,
  caption: [GP surrogate mean and $plus.minus 2 sigma$ band against ID-DMD and CFD.],
  label: <uncertainty>,
)

=== Computational Savings
@tab:cfd-vs-iddmd-cost reports the cost of the surrogate approach against running the same sweep in CFD. Training the model and sweeping it is roughly 12 times faster than the brute-force CFD sweep.

#include "/tables/ch4/cfd_vs_iddmd_cost.typ"
