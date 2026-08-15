== Results <sec:results>

In this results section, we showcase the efficacy of our methodology for replicating floor plans and automatically generating EnergyPlus models with valid Airflow Networks. We first demonstrate the replication process in action for Plan C in our case study. Next, we perform a comparative analysis of the thermal performance of all three floor plans in our case study, using a point-in-time figure to show the diverse flow behavior of the three plans and relating this to the thermal performance of the plans over the entire cooling season. Finally, we perform a sensitivity analysis to determine how the impact of floor plans on thermal and flow behavior compares with the impacts of altering construction materials, window sizes, and door operation schedules.

=== Replication process results

#figure(
  image("/figures/ch2/results/geom_stages_c.png", width: 100%),
  caption: [Applying `svg2plan` to resolve problems in Plan C],
) <fig:svg-solution>

We showcase the steps for the architectural replication process for Plan C in @fig:svg-solution. The "Init" stage of the process shows the geometry after input SVGs have been processed: it has been scaled to pixel units, translated to the origin, and had any incoming skew and rotations addressed. The inputs for finding adjacencies are, therefore, a set of orthogonal shapes. The "X-Plan" stage is next. Surfaces identify their true neighbors, i.e., other surfaces they should be coincident with according to a set of heuristics discussed in @sec:svg2plan. The neighbor relationships along this axis are indicated by the numbered, colored circles. These relationships are stored in a graph that also keeps track of the distance between surfaces. In the "X-Move" stage, surfaces are then moved according to the graph, closing holes along the x-axis. The same process is repeated with respect to the y-axis, completing the "Y-Plan" and "Y-Move" stages.

In the "Reconcile" stage, `svg2plan` identifies one remaining hole in the plan. Of the surrounding surfaces, moving the `closet`'s south surface down produces the smallest change in shape factor and area, so that surface is shifted to close the gap.
