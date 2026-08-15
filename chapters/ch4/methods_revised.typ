== Methods

=== ID-DMD
The aim of ID-DMD is to produce a model for $x_k$ given $x_(k-1)$ that is sensitive to changes in design parameters. This is accomplished by fitting a linear operator in a reduced space. Essentially, the method searches for a linear operator $A$ such that $x_k = A(epsilon) x_(k-1)$, where $A$ is assembled from a fixed part plus one term for each design parameter:

$ A(epsilon) = A_0 + epsilon_1 A_1 + dots.c + epsilon_p A_p $

We fit the operator once from simulation snapshots collected across a set of sampled designs, following @zhuInverseDesignDynamic2025
. To use it we assemble the operator at a chosen design, take the initial condition that the surrogate supplies for that design, and step forward one snapshot at a time. What matters for the rest of this section is that the operator depends on the design in a known way, that the stepping happens entirely in the reduced space, and that the initial condition depends on the design as well.

However, our fitted operators are not perfectly stable. The largest eigenvalue magnitude ranges from about 1.01 to 1.59, so a long roll-out grows instead of settling. This is fitting error that only compounds over long horizons, and we return to it when we set the length of the roll-out.

=== Pedestrian comfort metric
Pedestrian comfort is considered as a function of the wind velocity. Different formulations have been suggested over time. Janssen et al. present a recent summary of most methods @w.d.janssenPedestrianWindComfort2013, highlighting that the aim is to scale the velocity field at pedestrian height so that it is comparable to wind velocity data, which typically comes from weather stations. Each element in the scaled velocity field can be compared to the scalar weather station data to determine the probability that it exceeds a threshold some percentage of the time. The threshold relates to estimations of the wind speeds that will be comfortable for pedestrians to perform different activities, i.e. sitting for short or long periods, standing, walking briskly, that should correlate with the intended design use.

#figure(
  image("/figures/ch4/wind_rose/van_nuys_summer_jja.png", width: 60%),
  caption: [Summer (JJA) wind rose at Van Nuys.],
) <wind-rose>

To obtain a differentiable formulation, we rely on the work of Du et al. @duNewCriteriaAssessing2017, who have formulated the mean velocity ratio to account for the ratio of local wind speeds to a reference wind speed,

$ "MVR"(p) = U_"ped" (p) \/ U_"ref". $

The reference speed must be taken at the same height that the wind climate data is fitted at, otherwise the MVR is not the quantity Du defines. The probability that the speed at a point $p$ exceeds a threshold $U$ is then

$ P(p; U) = exp [ - ( U \/ ("MVR"(p) thin c) )^(k_w) ] $

where $c$ and $k_w$ are the scale and shape parameters of a Weibull distribution fitted to the wind record. Du evaluates all 16 wind directions and weights them by how often the wind blows from each, so that $P_"exc" (p; U) = sum_i F_i P_i (p; U)$ with $F_i$ the probability of wind from direction $i$. We work with a single prevailing direction, so the wind rose in @wind-rose is context for the site and not yet an input to the model.

=== Optimization

==== Objectives
In this work, we follow Du's formulation of an acceptable wind speed @duNewCriteriaAssessing2017, where we want to avoid speeds that are too stagnant (< 1.5 m/s), but stay in a comfortable range (< 5.3 m/s). Du applies these as separate pass/fail criteria, each with its own allowed frequency of occurrence. We need a single smooth number instead, so we take the fraction of time spent inside the band as the difference of the two exceedance probabilities, $T(p) = P(p; 1.5) - P(p; 5.3)$. This is our differentiable restatement of Du's criteria, not the criteria as published. Our objective is then formulated to maximize this probability over the $N_Omega$ points of the region of interest $Omega$:

$ J(epsilon) = 1/N_Omega sum_(p in Omega) T(p). $


The ID-DMD surrogate model gives us a prediction of the transient flow field for each parameter value. However, the pedestrian comfort is a mean field evaluation. We thus compute the pedestrian comfort metric using the time averaged velocity magnitude field,

$ overline(U)(p) = 1/K sum_(k=0)^(K-1) abs(u_k (p)). $

We average the magnitudes and not the vectors. In recirculation zones the flow reverses direction over the course of the roll-out, and averaging the vectors first would cancel those contributions and report the region as stagnant when it is not.

We set $K = 10$. This is short, and deliberately so. Because of the unstable eigenvalues noted above, a longer roll-out inflates the predicted speeds until the MVR grows large and the comfort value collapses to zero. Ten steps sits inside the horizon over which the surrogate still tracks the simulation closely.

==== Gradient
Given our objectives are differentiable, we rely on gradient descent to find the design. Earlier work on urban comfort optimization has searched its surrogates with population-based methods instead @duMultistageOptimizationPedestrian2019a, which need many objective evaluations and give no indication of which parameters matter. In essence, the gradient gives directionality of how the design should change in order to get closer to the optimum point.

In this work we vary a single design parameter at a time. With one parameter the design space is a line, so we evaluate the surrogate across a sweep of that line, fit a smooth curve through the resulting comfort values, and optimize on that curve directly. The gradient we follow is the derivative of that interpolated curve. The optimization uses L-BFGS-B started from several points in the design range, since the comfort landscape is not guaranteed to have a single optimum. Sampling the design space this way is only cheap because it is one-dimensional.

That approach does not carry to higher dimensions. As we increase the number of parameters for which we would like to compute optima, the number of samples needed to cover the design space grows quickly, and taking a finite difference of our objective $J$ with respect to each parameter costs one extra evaluation of the whole model per parameter.

To reduce the computational cost, the gradient can instead be taken from the surrogate itself. We operate in a reduced space in order to keep the derivative calculations tractable. The derivative of the objective with respect to the time averaged speed field is available in closed form. Writing $a(U) = (U \/ ("MVR" thin c))^(k_w)$,

$
  (partial J)/(partial overline(U)(p)) = 1/N_Omega thin 1/U_"ref" thin k_w / "MVR" [ a(1.5) thin e^(-a(1.5)) - a(5.3) thin e^(-a(5.3)) ].
$

The roll-out is helpful here, as we can seed each step with this sensitivity and walk backward from our final state to our initial state, recovering the gradient with respect to every design parameter in one pass. Two things contribute to the result: the operator, which changes with the design, and the initial condition, which the surrogate also supplies per design. We have implemented this adjoint formulation and checked it against a central finite difference of the whole objective, finding agreement to a relative error of about $10^(-9)$. With a single design parameter it does not yet save us time, but it is what would make optimization over several parameters at once practical, and we see it as the natural extension of the present work.

=== Uncertainty Quantification
We leverage Gaussian processes for uncertainty quantification. In the original ID-DMD paper @zhuInverseDesignDynamic2025
, bagging was used to quantify uncertainty in the design result: the model was refit many times on random subsets of the snapshot data, the design problem was solved on each fit, and the spread of the resulting designs was reported. We want to measure something different, which is how far the surrogate's comfort prediction can be trusted at design values we never simulated.

GPs help us to understand how the uncertainty of our model estimate changes as we move away from the sampled points for which the physics simulation is calculated. The Gaussian process forms a distribution over each possible parameter value. The distribution is dependent on a kernel, which encodes how similar the outputs of the GP should be for two values separated by a length $l$, which can be a normed length for multi-dimensional parameters. These distributions form a prior. The prior is then conditioned on the comfort values we hold from the physics simulation, such that there is high confidence for sample points and nearby points, whereas confidence decays as parameters stray from what is in the sample.

To adapt the GP for the ID-DMD surrogate model, we do not condition it on the comfort values on their own. Instead we use the ID-DMD comfort curve as the prior mean, supply the small number of comfort values computed from CFD as the observations, and let the GP model only the difference between the two. Where CFD exists the posterior is pulled toward it, and in the gaps it falls back to the ID-DMD curve with a band that widens as we move away from a simulated design. This technically gives us yet another surrogate model, one that has been improved by seeing the CFD, but it also gives us confidence bounds as we sweep the parameter.

This band covers model-form error only. It is an uncertainty on the single comfort number for a design and not on the flow field, and the Weibull parameters are held fixed, so no climate-fitting error is carried through. We report the band alongside the results but do not feed it back into the optimization.

=== Case Studies and Design Parameters
To study the applicability of this method we use Sepulveda Olympic Park, which will host events at the LA28 games. For our time of interest, the summer, the wind comes primarily from the south east, which allows us to simplify the discussion to a single wind direction (@wind-rose). All three case studies use this same site, the same computational domain, and the same region of interest, which is the pedestrian corridor outlined in red in @parameterization.

The design parameters were chosen to balance what is straightforward to implement against what an architect would be interested in changing. Each is a single scalar controlling one line of obstacles set along the corridor. The first, slide, moves the block along the corridor from one end to the other. The second, coverage, sets how much of the corridor length the array covers. The third, density, changes the spacing between the individual elements, so that the line moves from reading as a solid wall to reading as a porous screen. Representative values and the fields they produce are shown in @parameterization.

For each study we run a set of CFD simulations at sampled parameter values and fit one ID-DMD model to them, holding out a further simulation to check reconstruction accuracy. We then evaluate the fitted model over a much denser sweep of design values, and it is this sweep that the optimization and the Gaussian process work from.

=== Technical implementation
The work is split across three Python packages. We developed #emph[xlb-gen] to run the CFD models. It allows arbitrary shapes to be placed in the domain and rotated, going from `.obj` files to the rectangles our 2D simulations need, and it interfaces with the shapely library for the 2D geometry. It also caches generated models and handles assigning several models to the GPU at a time. This is useful for developing the reconstructions, and it makes it cheap to add points to a model with real data.

#emph[recon-opt] connects to the ID-DMD code and facilitates reconstruction and the computation of typical fluid quantities such as velocity. Its key role is to act as a separation layer for describing how reconstruction models are created, especially for the 2D experiments.

#emph[pcomf_opt] holds the code specific to the pedestrian comfort objective. It allows arbitrary weather data to be integrated into the pedestrian calculation, and it holds the gradient and the adjoint.

Within these, the surrogate and the objective are implemented with numpy and xarray, the optimization uses L-BFGS-B from scipy, and the Gaussian process uses scikit-learn. We wrote the derivative calculations by hand instead of using automatic differentiation. A framework such as JAX would give the same answer, but the forward evaluation here is a short roll-out in reduced space with a single design parameter, so there is little speed to gain, and adding it would introduce a conversion layer between the array libraries we already use. We used a finite difference as a one-time check instead of maintaining a second code path. The one derivative we do take numerically is that of the initial condition with respect to the design, since the surrogate interpolates the initial condition linearly and a central difference recovers that slope exactly. For the Gaussian process we use a constant kernel multiplied by a squared-exponential kernel, plus a white noise term, with the length scale initialized to a third of the width of the design sweep.
