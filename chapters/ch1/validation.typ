== Validation <sec:validation>

In this section, we validate the robustness of the `svg2plan` algorithm, testing its ability to produce valid geometry when suboptimal inputs are given, how the algorithm changes input geometry, and the impact of these changes on energy model outputs. We also validate that `plan2eplus` produces outputs that would be expected of an EnergyPlus model authored in a more conventional manner.

As AURA is built around EnergyPlus and its Airflow Network model, a well-established analytical framework that has been validated against field measurements, we do not perform additional validation of its modeling assumptions, but instead direct readers to these references: @guAirflowNetworkModeling2007 @johnsonPerformanceEvaluationNetwork2012 @andelkovicExperimentalValidationEnergyPlus2016a @pereiraSensitivityAnalysisValidation2014.

=== `svg2plan` validation <ssec:svg-validation>

To assess the robustness of the `svg2plan` algorithm, we considered the impact of malformed user inputs. Specifically, we randomly chose a handful of zones in each plan and applied a shrinkage factor of 10, 20, and 30% to each zone. We repeated this experiment 10 times and recorded the number of times the module failed to produce a valid result. For valid simulations, we also recorded the change in the area and shape factor of each zone in the plan.

@tab:svg-val-total shows the results of the validity study. In each case and shrinkage factor pair, we report the percentage of trials in which the model produced a valid result, with each experiment indicating a different selection of zones. We see that the gap closing algorithm always produced valid geometry despite perturbations in Plans B and C for shrinkages up to 20%. In Plan C, for one combination of plans reduced by 30%, the algorithm failed, leading to a 90% success rate.

#figure(
  include "/tables/ch1/validation/table1_validity.typ",
  caption: [Ability of replication algorithm to produce valid results across perturbations],
  kind: table,
  supplement: [Table],
) <tab:svg-val-total>

The lower success rate on Plan A reflects a violation of `svg2plan`'s input contract rather than a general failure of the algorithm. `svg2plan` requires that incoming polygons do not overlap (@sec:svg2plan). Plan A's living space is a large concave zone; when we shrink it, the resulting geometry overlaps neighboring rooms before `svg2plan` is invoked (@fig:svg-val-fail). `svg2plan` detects the overlap and halts, which is the designed behavior.

#figure(
  image("/figures/ch1/validation/fig_failure_modes.png", width: 100%),
  caption: [Key failure mode for plan A: Shrinkage of concave shape leading to overlap with another zone],
) <fig:svg-val-fail>

In addition to studying the ability of the replication algorithm to produce valid geometry, we study the impact on individual zones, specifically examining their area and shape factor before and after the plan is processed, in @fig:svg-val-zones. We see that the change in both metrics is within 10% for most zones. When higher shrinkage factors are applied, the gap-closing algorithm must expand zones to accommodate the newly created space. Some zones experience more significant change as a result of this mechanism, growing by around the amount they were shrunk. We see that most shape factors remain within a delta of 10% across shrinkage factors and plans.

#figure(
  image("/figures/ch1/validation/fig2_zones.png", width: 100%),
  caption: [Effect of variations of user input on replication algorithm. Most zones remain within ±10% change when shrinkage is applied to a random subset of zones. Larger zones are more likely to encounter area and shape factor changes.],
) <fig:svg-val-zones>

Finally, we examine the impact of changes to area and shape factor on the temperature of the floor plans as calculated by `plan2eplus` in @tab:energy-validation. We use the plans that had no shrinkage applied as a baseline, then study the average percentage change of mean and peak temperatures for all plans that had some sort of shrinkage applied. We see that the error is less than 1% for all cases. This suggests that the scale of changes caused by handling with `svg2plan` does not meaningfully impact the results of the energy model.

#figure(
  include "/tables/ch1/validation/table3_energy.typ",
  caption: [Temperature vs. baseline across reconstructions.],
  kind: table,
  supplement: [Table],
) <tab:energy-validation>

=== `plan2eplus` validation <ssec:eplus-validation>

To validate the `plan2eplus` pipeline, we compare a model created with `plan2eplus` to the "AirflowNetwork3zVent.idf" case shipped with installations of EnergyPlus 22.1. The model does not make use of an HVAC system, but rather relies on natural ventilation, making it a good basis of comparison for our case.

The model consists of three zones: two, the North and West zones, are ventilated, while the East zone is not. There are doors joining the two ventilated zones, enabling mixing ventilation in addition to ventilation through windows. The East zone attains some level of background infiltration through the presence of cracks.

Our default settings for the Airflow Network differ from the shipped case in a few modeling parameters, following the design decisions described in @sec:plan2eplus. Most notably, the shipped model assumes windows are only open when temperatures exceed a certain threshold, whereas in our model they are open at all times. The shipped model also contains different window sizes and constructions. Finally, the shipped model assumes a $C_d$ of 0.5-0.6 for various windows, while we use a high discharge coefficient of 1 to examine ventilation rates in a maximal-ventilation scenario.

Before we make these changes, the two models display similar temporal dynamics, indicating that the Airflow Network operates as expected under our modeling assumptions. After we apply changes to increase the similarity between our built model and the reference IDF, as shown in @fig:eplus-val, we see a further reduced error.

The temperature profiles for the ventilated rooms are within 0.5~°C of one another, while the unventilated room is within 1~°C of the reference. The flow rates are also well aligned, although the ventilation volume in the North room for the built model overshoots that of the reference model when the temperature is high enough to cause the windows to open. This difference is also translated to the mixing volume experienced in the West room.

Lingering differences in the model may be attributed to the specialized windows used in this case. The EnergyPlus example explicitly states that it is meant to showcase natural ventilation and non-rectangular windows. As such, the windows are split into triangles, potentially further decreasing the effective discharge coefficient. The lower effective discharge coefficient due to the irregularly shaped windows may explain the differences in the magnitude of ventilation we observe.

#figure(
  image("/figures/ch1/validation/eplus_validation.png", width: 100%),
  caption: [Comparison of model built with `plan2eplus` to a reference EnergyPlus example.],
) <fig:eplus-val>
