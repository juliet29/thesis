== Introduction <sec:case_study>

This case study is designed to demonstrate how
AURA can be used to study the thermal performance of naturally ventilated space layouts. We investigate the following questions: First, what impact do layouts have on the ability of buildings to facilitate natural cooling? Second, how does the impact of layouts compare to parameters that are more frequently studied in building energy optimization studies?

=== Floor plans

For this case study, we analyze the layouts of three self-contained apartment units taken from real blueprints. We choose to study apartment units as opposed to single-family homes because of the accelerating global urbanization processes creating demand for multifamily housing @ritchieUrbanization2024. Multifamily residences produce unique programmatic challenges for accommodating cross-ventilation, which is known to provide greater ventilation than single-sided or corner ventilation @zhongSinglesidedNaturalVentilation2022. This is because individual dwelling units must be configured to fit into the larger building program, making it difficult to evenly distribute windows. The use of replicated, rather than simply generated, plans allows us to study the outcomes of a design process where architects have already wrestled with these challenges and succeeded in meeting code requirements.

All the buildings selected were designed for the San Francisco Bay Area, a region known for its mild climate. The mild climate means that temperatures are typically favorable for natural ventilation, making the question of which floor plans best support natural ventilation and cooling relevant. In climates where the potential for natural ventilation is less certain, several metrics have been developed to help designers assess suitability before design begins @yoonDynamicMetricsNatural2020.

The floor plans in the study are anonymized and will be referred to as plans A, B, and C. They are shown in @fig:floorplans, while characteristics of each floor plan are described in @Tab:fps. The specific units within each apartment were chosen because they have similar area and roughly rectangular boundaries.

#figure(
  image("/figures/ch1/methods/floorplans.png", width: 70%),
  caption: [Floor plans for Case Study.],
) <fig:floorplans>

#figure(
  table(
    columns: 3,
    align: (left, right, right),
    table.header([Plan], [Area [m²]], [Aspect Ratio]),
    [A], [39.10], [0.35],
    [B], [33.81], [0.82],
    [C], [40.80], [1.69],
  ),
  caption: [Characteristics of case study floor plans.],
) <Tab:fps>

=== Setup and quantities of interest for layout comparison

First, we conduct an exploratory study to see how various quantities of interest related to natural cooling change in response to changes in layout.

To focus explicitly on the impacts of layouts, we make the following modeling simplifications:

- We use EnergyPlus's default pressure coefficients for each plan and do not make modifications to reflect the unique aspect ratios of each plan.
- All rooms have a height of three meters.
- Each window in each layout is assumed to have the same size of 0.71~m x 1.52~m. We assume that there is only one window per wall.
- We also assume all doors have the same size of 0.81~m x 2.03~m.
- All windows and doors are open for the duration of the study period.

This simplification of door and window sizes is not unusual, given that the design of these elements is typically standardized within regions based on building codes and what is available from manufacturers. Keeping doors and windows open all the time allows us to understand the effects of a maximalist ventilation regime. During the early stages of design, it is difficult for designers to anticipate how users will interact with windows and doors. Assuming that each floor plan under comparison will be occupied by the same users, we adopt assumptions that introduce the least noise into the comparison of floor plan behavior.

==== Weather and analysis period

For the analysis, we use an EnergyPlus Weather file for the city of Palo Alto, California with observations from 2024 @californiameasurementadvisorycouncilCaliforniaWeatherFiles2025. We examined the relative performance of each floor plan over the course of the cooling season. To determine which months to include in the cooling season, we analyzed the weather file to find months with elevated mean temperatures compared to the rest of the year. We determined the cooling season began in July and ended in October.

In order to characterize the key site variables for the duration of the study period, such as ambient temperature, wind direction, and wind speed, we show @fig:site. In this figure, we show daily profiles for each variable that reflect a typical day in each month.

#figure(
  image("/figures/ch1/methods/site_temp.png", width: 100%),
  caption: [(left) Mean hourly temperature. (middle) Median hourly wind speed. (right) Median hourly wind direction for each month in the cooling season (June - October). Weather data captured in Palo Alto, California, 2024 @californiameasurementadvisorycouncilCaliforniaWeatherFiles2025. Convention for wind direction in an EPW dictates that wind direction indicates the direction the wind comes _from_. Going clockwise, 0° = North, 90° = East, 180° = South, 270° = West.],
) <fig:site>

From the figure, we see that there are notable temperature swings between night and day, with an 8--10~°C difference between night and day. Nights are particularly cold, with temperatures frequently going below 15~°C. Wind speed similarly displays large swings, with nighttime wind speeds being 4-6 m/s less than their daytime counterparts. The wind direction remains more consistent throughout the day, with winds typically coming from the northwest.

==== Quantities of interest <ssec:qoi>

Existing metrics for assessing naturally ventilated buildings demand assumptions about occupants' preferred states of thermal comfort @yoonDynamicMetricsNatural2020. However, other work has highlighted the adaptive nature of thermal comfort @maAdaptiveBehaviorDifferent2021 @bragerThermalAdaptationBuilt1998 @heschongThermalDelightArchitecture1979. Occupant preferences are quite difficult to assess, and may even change in response to changing temperature over the course of the day.

To avoid obscuring the relationships between floor plans and their potential for natural cooling by introducing assumptions about occupant preference, we focus on quantities of interest directly related to pressure, air flow, and ventilation. This sort of evaluation is especially useful in early stage design where practitioners may be comparing against many plans that will all accommodate the same occupants. Once the design has been cemented, and more information about occupant behavior is available, existing metrics, such as those discussed by Yoon et al. can help to ensure buildings meet well-defined criteria @yoonDynamicMetricsNatural2020. Several quantities relevant for early-stage design are already calculated by EnergyPlus as outputs of the AFN module @bigladdersoftwareInputOutputReference2022. We use these quantities to compare the floor plans under study.

*Pressure.* To study the impacts of plans on pressure, we consider the "AFN Total Pressure". This metric combines static and dynamic pressure at each node and is calculated relative to the atmospheric pressure @bigladdersoftwareInputOutputReference2022. Zones are associated with one internal node, and each building facade is associated with one external node. For the external nodes (connected to the building facade), the Total Pressure takes into account the local wind pressure. For internal nodes, the Total Pressure results from resolving the set of linear equations in the AFN.

To develop metrics that can be compared across plans, we first consider the difference between minimum and maximum external pressure at a given time. This value is a simple representation of the pressure boundary conditions that each internal network will have to accommodate. It incorporates information about both weather conditions and pressure coefficients since the Total Pressure at external nodes is a function of these values. We also consider the maximum difference between the minimum and maximum internal pressure. This metric can be a way to approximate the amount of pressure loss a given system might experience. A small internal pressure difference indicates relatively uniform and efficient ventilation flow. Larger pressure differences are evidence of losses that limit airflow.

*Flow.* To assess the impact of floor plans on airflow, we consider one metric. From EnergyPlus's reporting of the "AFN Linkage Node 1 to 2 Volume Flow Rate", we determine the net flow rate at each linkage. We take the median value in a plan as a representative measure of the flow in that plan. This metric rewards both high levels of ventilation flow through windows and mixing flows that occur between zones.

*Temperature.* Finally, to consider the impacts of plans on temperature, we study the "Zone Mean Air Temperature", averaged across all the spaces in the plan. Naturally ventilated buildings typically track the external temperature closely, so to understand how much each plan deviates, we also study the difference between the mean zone and the ambient temperature. We compute the metric such that the value is positive when the indoor temperature is greater than the outdoor temperature. Ideally, the temperature within a plan is cooler or not much greater than the ambient.

==== Setup and quantities of interest for sensitivity analysis: Layouts vs other interventions <ssec:sensitivity>

After studying how the selected plans perform on various quantities of interest, our next objective is to place the effect of layout in the context of other design levers a practitioner typically has at early-stage design, given realistic per-parameter ranges. For each of the plans under study, we consider:

- *Changes in the construction set*. We use the ASHRAE 2005 guidelines describing Heavy, Medium, and Light materials. This data is appropriately formatted and provided with an EnergyPlus installation.
- *Changes in window size*. We increase or decrease the window size by 30 percent. Changes in aperture area directly modify the effective area used in the AFN Simple Opening pressure-flow equations @u.s.departmentofenergyEnergyPlusVersion24102024.
- *Changes in door operation*. Doors are either always open, always closed, or are dynamically operated. The dynamic operation schedule is created by randomly drawing from a geometric distribution with different parameter values based on the time of day.

Each range is chosen to span the natural extremes for that parameter, grounded in industry practice: the Heavy, Medium, and Light construction sets are drawn from ASHRAE 2005 guidelines and span the realistic mass range for residential construction; the ±30% window-size perturbation covers the typical early-design revision range; and the door-operation regimes span occupant behavior from always-open to always-closed, with a probabilistic intermediate.

The first two parameters (changes to material type and changes in window size) were selected because of their popularity in the building energy optimization literature @duGapsRequirementsAutomatic2020 @sakiyamaPerspectivesNaturallyVentilated2020 @tianAdoptionBuildingEnergy2018. The third parameter, changes to door operation, reflects the reality of operating a building where occupants will be moving in and out of rooms. While we vary door operation, we keep windows open throughout the study period. This is because windows and doors play different roles in the Airflow Network: windows connect the plan to the outside and set the pressure that drives air into the building, while doors redirect that air after it enters.

If we also varied when windows are open, we would perturb both the pressure at the facade and how air moves through the interior at the same time, and it would be difficult to assess the impact of the layout. Varying only when doors are open keeps the pressure at the facade consistent across plans, so we can attribute changes in how air moves more directly to the layout.

To ensure that we maintain the designer's intent, the layout, window locations, building plan, and building orientation are unchanged.
