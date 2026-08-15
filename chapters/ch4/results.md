


# Methods

## ID-DMD
The aim of the ID-DMD method is to produce a model for $x_(k+1)$ given $x_k$ that is sensitive to changes in design parameters. This is accomplished by fitting a linear operator in a reduced space. Essentially, the method searches for a liner operator $\gamma$ such that $x_(k+1) = \bold(A) x_k$.

The ID-DMD method begins by organizing states (which represent the value in each cell in a domain, represented as vector matrices of size $N_h$) into a snapshot matrix with size $N_h times N$, where $N$ is the number of snapshots.

// is it X' or Z in the paper?
These matrices are then staggered, allowing the representation of all snapshot relationships, as a matrix in $X' = Theta Xi$, where $Theta = [A_0, A_1, ..., A_p]$, with $p$ being the number of parameters being considered. $Xi$ represents a vector of the $X$ values, where the first has a factor of 1, and the other are multiplied by scaled parameter values. // TODO spell out more

Using an equivalence, it is possible to solve for th $A_i$ values individually in a reduced space. (TODO). The paper shows that $tilde(X)$ can be related to $X$ in the full space through $U$, which comes from the singular value decomposition fo $Z$ (or $tilde(X)'$ ?). The surrogate can be advanced in time using the eigenvectors / values of the linear operator in reduced space. The paper has shown that the eigenspave of the reduced linear operator is the same as the full operator, allowing the surrogate model to account for time evolution at a reduced computational cost.

== Pedestrian comfort metric
Pedestrian comfort is considered as a function of the wind velocity. Different formulations have been suggested over time (this should be in the lit review). Jansen present a recent summary of most methods, highlighting that the aim is to scale the velocity field at pedestrian height so that it is comparable to wind velocity data which typically comes from weather stations $U_"atm" = kappa U_"ped"$. Each element in the new atmostpheric veolocity field can be compared to the scalar weather station data to determine the probability that it exceeds a threshold some percentage of the time. THe threshold relates to estimatioins of the wind speeds that will be comfortable for pedestrians to perform different activiities, ie sitting for short / long perioids, standing, walking briskly, that should correlate with the intended design use.
// something is missing here -> see Cat paper..
// for more background, places where its used  / adopation into modern codes? Duth NEN?

To obtain a differentiable formualtion, we rely on the work of Du? who has formulated the mean velocity ratio and overall mean velocity ratio metric. This reduces the formulation down to $x=y$ (TODO), creating s a scalar. The overall mean velocity ratio also allows for the probabilitics computation of the wind speed to determine the effect over a longer period of time differntiably.

== Optimization

=== Objectives
In this work, we demonstrate two kinds of optimization objectives. The first seeks to alter design parameters in order to minimize pedestrian discomfort in a classical sense, pushing evertyhting to below a Lawson Critereon of A. The formulatio for this, given our time-varying surrogate model is XYZ. Using the reduce representation XYZ saves on computational cost why leading to the same optimal design. That formulation is XYZ.
// Usint the method of lagrange mutlipliers to formulate..

Du? suggest an alternate formulation for urban environemtns where wind is not purely a nuisance, but where higher wind speeds can actually elevate pedestrian comfort by providina an natural form of cooling. This is formulated as this XYZ. Using the reduced-model, we get XYZ.

=== Gradient
Given our objectives are differntiable, we rely on gradient descent to find the analysis. This has been shown to be beneficial compared to poopulatation based methods. In essence, the gradient gives directionality of how the design should change in order to get closer to the optimum point.

If we are only using a single design parameter, then we can take the finite differnce of our objective $J$ with respect to $p$, essentilaly, we move the design parameter by some $Delta x$ (or p?) and record the difference in the objective attirbutable to that change. This requires a single evaluation at each point int the domain.

As we increase the number of paramters for which we would like to compute optima, this method grows as $cal(O)(n_p * p)$ (CHECK), since we go the $n_p$ point in the domain for each p. To reduce the compuational cost, we consider the adjoint formualtion.  TODO.

== Uncertainty Quantification
We leverage gaussian proceses for uncertianty quantiifcation. In original ID-DMD paper, bagging was used to create fuzzy estimates / prevent overfitting.. // what was it actually used for?

GPs help us to understand how the uncertainty of our model estimate changes as we move away from the sampled point for which the physics-simulation is calculated. The gaussian formulates a mean and coefficient matrix for samples and simulations, and then creates a distribution over each possible parameter value. The distribution is dependent on a kernel, which encodes how similar the outputs of the GP should be for two values separated by a lebgth $l$, which can be a normed length for multi-dimentsinal parameters. These distributions form a prior. The true prohbabilities outputs / confidence of the model are then conditioned on the real data (didn't this already happen)? such that there  is high confienced for sample points and nearyby points, where as configence decays as parameters stray from what is in the sample.

To adapt GP for ID-DMD surrogate model, we TODO.

== Case Studies and Design Parameters
T
 