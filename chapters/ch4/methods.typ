== Methods

=== ID-DMD
The aim of the ID-DMD method is to produce a model for $x_(k+1)$ given $x_k$ that is sensitive to changes in design parameters. This is accomplished by fitting a linear operator in a reduced space. Essentially, the method searches for a liner operator $gamma$ such that $x_(k+1) = gamma x_k$.

The ID-DMD method begins by organizing states (which represnet the value in each cell in a domain, represented as vector matrices of size $N_h$) into a snapshot matrix with size $N_h times N$, where $N$ is the number of snapshots.

// is it X' or Z in the paper?
These matrices are then staggered, allowing the representation of all snapshot relationships, as a matrix in $X' = Theta Xi$, where $Theta = [A_0, A_1, ..., A_p]$, with $p$ being the number of parameters being considered. $Xi$ represents a vector of the $X$ values, where the first has a factor of 1, and the other are multiplied by scaled parameter values. // TODO spell out more

Using an equivalence, it is possible to solve for th $A_i$ values individually in a reduced space. (TODO). The paper shows that $tilde(X)$ can be related to $X$ in the full space through $U$, which comes from the singular value decomposition fo $Z$ (or $tilde(X)'$ ?). The surrogate can be advanced in time using the eigenvectors / values of the linear operator in reduced space. The paper has shown that the eigenspave of the reduced linear operator is the same as the full operator, allowing the surrogate model to account for time evolution at a reduced computational cost.

=== Pedestrian comfort metric
Pedestrian comfort is considered as a function of the wind velocity. Different formulations have been suggested over time (this should be in the lit review). Jansen present a recent summary of most methods, highlighting that the aim is to scale the velocity field at pedestrian height so that it is comparable to wind velocity data which typically comes from weather stations $U_"atm" = kappa U_"ped"$. Each element in the new atmostpheric veolocity field can be compared to the scalar weather station data to determine the probability that it exceeds a threshold some percentage of the time. THe threshold relates to estimatioins of the wind speeds that will be comfortable for pedestrians to perform different activiities, ie sitting for short / long perioids, standing, walking briskly, that should correlate with the intended design use.
// something is missing here -> see Cat paper..
// for more background, places where its used  / adopation into modern codes? Duth NEN?

To obtain a differentiable formualtion, we rely on the work of Du? who has formulated the mean velocity ratio (EQN) to account for the ratio of local wind speeds to a relative wind speed. The probability of exceeding a given threshild wind speed is (EQN)


=== Optimization

==== Objectives
In this work, we follow Du's formulation of an acceptable wind speed, where we want to avoid speeds that are too stagnant (> 1.5m/s), but stay in a comforable range (< 5.3 m/s). Our objective is then fomulated to maxinize this probability: (EQN).

The ID-DMD surrogate model gives us a prediction of the transient flow field for each parameter value. However, the pedestrian comfort is a mean field evaluation. We thus compute the pedestrian comfort metric using the time avearage velocity magnitiude field.

==== Gradient
Given our objectives are differntiable, we rely on gradient descent to find the analysis. This has been shown to be beneficial compared to poopulatation based methods. In essence, the gradient gives directionality of how the design should change in order to get closer to the optimum point.

If we are only using a single design parameter, then we can take the finite differnce of our objective $J$ with respect to $p$, essentilaly, we move the design parameter by some $Delta x$ (or p?) and record the difference in the objective attirbutable to that change. This requires a single evaluation at each point int the domain.

As we increase the number of paramters for which we would like to compute optima, this method grows as $cal(O)(n_p * p)$ (CHECK), since we go the $n_p$ point in the domain for each p. To reduce the compuational cost, we consider the adjoint formualtion.

// part of high uncertainty!
We operate in a reduced space in order to keep the derivative calculations tractable. We do this by rollinf out the flow field in reudced space using $bar(X) = U bar(X)$. Then we can compute the gradient of the objective function in reduced space. The gradient of the objective with respect to a given time averaged field, bar_x can be computed analytically TODO: eqn.

An adjoint formulation allows us to compute the gradient with respect to different parameters that result in a given bar_x. We capture the sensitiity of perturbing a parameter, or vector of parameters eprsilon by solving for X^T? = ? / the Jacobian?. The roll-out is helpful here, as we can look at our final state, seed each step with the gradient, and walk backward to out inital state, building an understanding of the sensitivity to each epsilon parameter as move along. Equations. This is a strong advantage for multi-parameter problems that ID-DMD is well suited for through the linear operator.

For the 1D problems we tackle here, we make practical simplifications: compute adjoint at a few points (a few p-vakues) and interpolate.

Usein L-BFGS optimizar which uses information about first and second derivative to efficiently get to an optima.


// NOTE to add: although we only show single parameters here, this formaulation is well-suited for considering multiple parameters at once. We make simplification for our actual compuatuon

=== Uncertainty Quantification
We leverage gaussian proceses for uncertianty quantiifcation. In original ID-DMD paper, bagging was used to create fuzzy estimates / prevent overfitting.. // what was it actually used for?

GPs help us to understand how the uncertainty of our model estimate changes as we move away from the sampled point for which the physics-simulation is calculated. The gaussian formulates a mean and coefficient matrix for samples and simulations, and then creates a distribution over each possible parameter value. The distribution is dependent on a kernel, which encodes how similar the outputs of the GP should be for two values separated by a lebgth $l$, which can be a normed length for multi-dimentsinal parameters. These distributions form a prior. The true prohbabilities outputs / confidence of the model are then conditioned on the real data (didn't this already happen)? such that there  is high confienced for sample points and nearyby points, where as configence decays as parameters stray from what is in the sample.

To adapt GP for ID-DMD surrogate model, we use the surrogate model as a prior, and update the prior with CFD. This tehnically gives yest another surrogate model that is "imporved" by seeing the CFD, but also confidence bounds as we sweep the parameters.

=== Case Studies and Design Parameters

To study applicability of this method, we use a case study of Sepulveda Olumpic Park, which wil be home to LA 28 games. We observe for out time of interest, summer, wind direction promarliy comes from South East allowing us to simpligy our discusson @wind-rose to just one wind direction.

#figure(
  image("../figures/wind_rose/van_nuys_summer_jja.png", width: 60%),
  caption: [Summer (JJA) wind rose at Van Nuys.],
) <wind-rose>

Design params chosen to balance implementation with things architect interested in. We cjose slide, move block along, coverage, cover an array, and density, increase dneity..

==== Technical implementation
We develop xlb-gen to run CFD models, allowing to put arbitrary shapes in domain and rotate them. From .obj to rectangles as needed. Interface with shapely library for our 2D sims. xlb-gen also caches generated models and handles assigning multiple models at at ime to the GPU. Useful for developing the reconstructions, and ensuring that can add points to a model with real data cheaply.

Recon-opt connects to ID-DMD code, and facilitates reconstruction and computation of typical fluid quantities like velocity. Key role is to be a separeation layer for describing the creation of reconstruction models, especially 2D experiments.

pcomf_opt holds code speficic to the pdestian objectvive, allowing to integrate arbitrary weather data into pdestrian calc. it also has the gradient and ajoint for ped comf.
// todo verify all with ssh snoopy

