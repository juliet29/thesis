=== Airflow Network visualization <ssec:afn-viz>

Using AURA, we can produce qualitative, diagnostic visualizations that allow us to better understand pressure-network behavior. In this section, we walk through @fig:airflow, highlighting key mechanisms that inform later quantitative results.

#figure(
  image("/figures/ch2/results/pressure_geom.png", width: 100%),
  caption: [Airflow through plans for weather data observed in Palo Alto, July 1, 2024, at 12pm. Wind direction: 320° (Northwest). Wind speed: 4.9 m/s. Zones within the Airflow Network (AFN) are colored according to the value of the calculated total pressure. Zones that are not in the AFN are grayed out. Blue lines with arrows indicate direction and relative magnitude of flow. Dashed blue lines represent windows, brown lines represent doors, and solid gray lines represent openings that are not in the AFN. Plan layouts and colorbar have been scaled to enable easy comparison of the flow visualizations.],
) <fig:airflow>

This snapshot is taken for a northwest wind direction, which is representative of the wind direction over the analytical period. The pressure at external nodes is mostly consistent across plans and reflects the directionality of the wind force. The northern node experiences a high positive wind pressure, which drives air into the plan. The south and east nodes, located on the leeward facades, experience negative wind pressure, producing a suction effect along those walls. As the distribution of external wind pressure is consistent across plans, the graphics in @fig:airflow reflect how each plan distributes and dissipates forcing, not the forcing itself.

In plan A, we observe a low pressure difference between the entire plan's interior airflow network and the driving external node. At the boundary of plan A, the pressure difference is limited by two small bedrooms along the northern facade. Air enters the windows of these rooms more quickly than it exits through their doors, causing pressure to accumulate. This accumulation constrains ventilation in two ways. First, the high pressure in the bedrooms limits the total amount of flow entering the plan. Second, the bedroom doors constrain outflow to the remaining rooms.

In plan B, `bed_n`, the northwest bedroom, experiences a similar phenomenon as the northern bedrooms in plan A: a low pressure drop across its window. Despite this, much of plan B is well-ventilated due to the presence of a parallel airflow path: the large living space with windows on three facades. This space effectively acts as a conduit for the incoming northwest wind. The high incoming flow is distributed to the negatively pressurized east and south outlets, and to a lesser extent, the southern bedroom.

Plan C shares two features with plan B: a large cross-ventilated living space and smaller rooms along the north facade. Both features behave differently in plan C, however. Plan C's living space experiences less suction than plan B's because its west facade is windward rather than leeward. Among the north-facing bedrooms, `bedroom_n` experiences a high positive pressure, as expected of a small windward room. Its neighbor, `bedroom_2`, however, experiences a low pressure magnitude: incoming flow from the north window does not accumulate because of the connection to the negatively pressurized east facade. All bedrooms on the north facade possess windows with the same area. However, only `bedroom_2` experiences a high flow rate, due to its opportune connectivity.

Plan C also has a relatively high number of rooms contained in its airflow network. The living space separates these rooms into a southern group, which experiences suction from its leeward connections, and a northern group of windward-facing rooms. This division creates a high pressure difference across the plan, enabling effective ventilation of rooms that are far from the driving wind on the north facade. For instance, the flow into `prim_bed` exceeds that of `bedroom_1` despite `bedroom_1`'s adjacency to the north facade.

=== Layout comparison of quantities of interest <ssec:layout-comparison>

In this section, we analyze the quantities of interest introduced in @ssec:qoi over the course of the entire cooling season to better understand how the plans perform relative to each other. We present the statistics of these time-varying quantities using box plots. The results are separated for daytime and nighttime based on the observed strong diurnal swings in the weather data in @fig:site. We begin by analyzing pressures, before moving on to ventilation and temperature.

==== Pressure

#figure(
  image("/figures/ch2/results/box_pressure.png", width: 100%),
  caption: [Distributions of the maximum difference in external (left) and internal (right) pressure differences over the cooling season.],
) <fig:pressure-sum>

In @fig:pressure-sum, we compare the external and internal pressure differences for all floor plans. We see that the distributions for both metrics are narrower and possess a lower median at night. This can be attributed to the lower nighttime wind speeds (@fig:site) and highlights the significance of the wind speed as the driving force in these pressure networks.

The distribution of the maximum difference between the total pressure at external nodes is similar across the plans. This observation is expected since the plans are exposed to the same wind velocity fields and the external nodes for each building experience the same amount of wind pressure, as shown in @fig:airflow.

The distribution of the maximum difference in internal pressure differs across plans. We see that plan C has a wider distribution and higher median internal pressure difference. In @fig:airflow, a snapshot in time, we observed areas of high positive and negative pressure within B, clustered on opposite sides of the plan. The higher median in plan C's distribution suggests that this pattern persists over the simulated time period.

==== Ventilation

#figure(
  image("/figures/ch2/results/box_vent.png", width: 100%),
  caption: [Distribution of space averaged ventilation across the cooling season.],
) <fig:vent-sum>

In @fig:vent-sum, we compare the temporal distributions of the space-averaged flow rate across plans. As was the case with pressure, flow rates tend to be lower at night across plans, signaling the continued dependency on wind speed.

For both day and night, we observe a consistent pattern: the space-averaged flow rate in Plan B is greater than that of Plan C, which is in turn greater than that of Plan A. Plan A's low flow rate across the cooling season is consistent with our observations in @ssec:layout-comparison: a low pressure differential between the plan's internal nodes and that of the driving external node constrains the achievable flow rate. This scenario persists over the cooling season, creating the divergence in flow rate.

Plan B and C have more similar distributions of relatively high flow, pointing to the effect of strong ventilation through the north facade. Plan B outperforms Plan C by only a slight margin, which is notable, considering that Plan B has far fewer rooms.

==== Temperature

#figure(
  image("/figures/ch2/results/box_temp.png", width: 100%),
  caption: [(a) The differences in the spatial median temperatures across plans are somewhat obscured by the large range of temperatures that they all experience throughout the cooling season. (b) By examining the temperature deviation, we see evidence that Plan A's less efficient ventilation may contribute to greater deviation from ambient temperatures, leading to a diurnal shift that produces greater warming at night and more cooling during the day.],
) <fig:temp-sum>

In @fig:temp-sum, we compare the median plan temperatures and deviation from ambient temperatures for the different floor plans. The median plan temperature is not particularly helpful for distinguishing between plans: given that all plans are naturally ventilated, the temperature follows the outdoor temperature, and the differences between plan temperatures are expected to be small compared to the range of temperatures that occur throughout the course of the cooling season.

The temperature deviations sharpen the differences between plans (positive values indicate the plan is warmer than ambient). During the day, deviations are small and plan temperatures closely track the environment. At night, deviations grow larger and become consistently positive across plans.

Plan A's low flow rate produces the widest distribution and largest absolute temperature deviations. This reflects a longer thermal lag between Plan A and the ambient environment. When outdoor temperatures rise in the morning, Plan A flushes its cool overnight air more slowly than the other plans, so it stays cooler than ambient well into the day.

The lag persists into the evening: warm air lingers indoors as outdoor temperatures fall, and by night Plan A remains distinctly warmer than ambient, as reflected in its nighttime distribution. Plans B and C, with higher ventilation rates, track outdoor temperatures more closely.

=== Sensitivity analysis: Layouts vs other interventions results <ssec:sensitivity-results>

In this section, we compare the influence of layouts to other interventions designers may use to improve building thermal performance. Specifically, we compare the impact of floor plan layout on flow rate and temperature with that of three other interventions: construction materials, window size, and door operations. The cases discussed in the previous section form the baseline in these comparisons. The analysis period for the previous study, the cooling period in Palo Alto, also remains the same. Each factor is perturbed across a range grounded in industry practice (see @ssec:sensitivity); the relative ranking of effects reported below is therefore conditional on these ranges, and we return to this point in @sec:limitations.

==== Ventilation

#figure(
  image("/figures/ch2/results/sens_flow.png", width: 100%),
  caption: [Impact of different interventions on flow-rate. Marker legend: ■ medium construction, default windows, doors always open (baseline); ● light construction, windows +30%, doors probability-based; ▲ heavy construction, windows -30%, doors always closed.],
) <fig:sens-flow>

#figure(
  include "/tables/ch2/results/factor_deltas_flow.typ",
  caption: [Flow-rate spread induced by each intervention.],
  kind: table,
  supplement: [Table],
) <tab:factor-deltas-flow>

In @fig:sens-flow we compare the impact of various interventions on the space-averaged flow rate. We document the spread caused by each intervention and compare it to the impact of changing plans in @tab:factor-deltas-flow. We see that the intervention that caused the greatest change in space-averaged flow rate differs across plans. The intervention that led to the least change, altering the material construction, was consistent across plans.

In plans A and C, keeping the doors closed for the entire cooling season reduced the time and space-averaged flow rate by 0.33~m³/s and 0.38~m³/s respectively compared to the baseline always-open state. Window size was the second-ranked intervention for both plans, with a spread of 0.26~m³/s in plan A and 0.34~m³/s in plan C. In plan B, window size produced a spread larger than that of any other intervention: a spread of 0.41~m³/s between the largest and smallest window areas. Switching layouts from the best-performing plan (B) to the worst (A) shifted the space-averaged flow rate by 0.29~m³/s, comparable in magnitude to the door-schedule effect in plans A and C and to the window-size effect in plan B.

==== Temperature

#figure(
  image("/figures/ch2/results/sens_temp.png", width: 100%),
  caption: [Impact of different interventions on temperature. Marker legend: ■ medium construction, default windows, doors always open (baseline); ● light construction, windows +30%, doors probability-based; ▲ heavy construction, windows -30%, doors always closed.],
) <fig:sens-temp>

#figure(
  include "/tables/ch2/results/factor_deltas_temp.typ",
  caption: [Temperature spread induced by each intervention.],
  kind: table,
  supplement: [Table],
) <tab:factor-deltas-temp>

In @fig:sens-temp we compare the impact of various interventions on the plan-averaged temperature. We document the spread caused by each factor and compare it to the impact of changing plans in @tab:factor-deltas-temp. The pattern mirrors the flow-rate findings: plans A and C are both most affected by door operation, with an open-versus-closed spread of 0.88~°C and 0.31~°C respectively, while plan B is most affected by window size (0.14~°C). For plan B, the construction set produces a spread comparable to the window-size effect, whereas the door-operation schedule shifts the mean temperature by only 0.058~°C.

Switching layouts from the best-performing plan (B) to the worst (A) shifted the plan-averaged temperature by 0.32~°C. For plans B and C, this exceeds the spread of every other intervention tested. For plan A, only door operation produces a larger effect (0.88~°C).

Within the sampled plans and intervention ranges, these results suggest that floor-plan layout can meaningfully affect airflow and thermal performance, with layout-driven differences comparable to or exceeding the impact of other design interventions tested.
