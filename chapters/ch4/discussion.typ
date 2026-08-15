== Discussion

Possible points of discussion for a more fleshed out paper:
- Flow fields around bluff bodies: comparison to literature. Validation results compared to the original ID-DMD paper @zhuInverseDesignDynamic2025
.
- Urban flow fields and pedestrian comfort metrics: comparison to literature. Observation of similar patterns?
- Urban optima: do we find patterns that are similar to what exists in practice, reflecting that our optima correspond to frequently used urban design motifs?
- Computational savings: how do the computational savings from this method compare to others in the literature?

=== Limitations and future work
==== Limitations
The most significant limitation is that we work in two dimensions, which does not capture the full effects of the atmospheric boundary layer. We have to make assumptions about what the field speed should be by projecting from weather station data using the log law. A three-dimensional field would resolve this fully, and would also show whether shear layers in the atmosphere, where pressures and densities differ, create more or less turbulent effects.

We also do not resolve different porous media distinctly. Trees interact with wind differently than built porous screens do, and treating both with the same parameterization loses that distinction. We would expect some of these relationships to be temperature dependent as well. We do not model temperature.

==== Future Work
The most immediate extension is multi-parameter optimization, which would actually exercise the adjoint formulation and could be used to find an optimal density or spacing over a series of paths. Beyond that, we would like to understand the time complexity of 3D models and develop a mapping between 3D and 2D, so that we can correct for 3D effects while continuing to rely on fast and flexible 2D models.

We would also like to explore different urban geometries and more realistic interventions, such as the positioning of a building or a bridge, rather than the single line of obstacles considered here, and to validate the results experimentally at test sites. Finally, the GP uncertainty could be used to choose where to sample next, targeting designs where uncertainty is high but the possibility of improvement is also high. // TODO: read Mattia work

== Conclusion
We have presented a method for identifying design optima in 2D urban velocity fields using an ID-DMD surrogate of the transient flow. The surrogate is fitted once from a small set of CFD runs and then evaluated across the design space at a fraction of the cost, and we pair it with a Gaussian process that reports how far its comfort predictions can be trusted at designs that were never simulated. Together these begin to address the gap identified at the outset, where most work on pedestrian comfort stops at evaluating a design and does not carry through to the actions that would improve it.

Our future work will focus on extending the method to a wider range of urban areas and to more realistic interventions, so that the same workflow can be applied to the questions a designer would actually pose.

Ultimately, our approach aims to help designers bring physics-informed surrogate modelling into their decision making at the point where the choices are still open, rather than using simulation only to confirm a decision that has already been made.

