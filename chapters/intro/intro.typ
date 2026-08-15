#import "/templates/template.typ": chapter-meta
#set heading(numbering: none)
#chapter-meta(short: "Introduction")
= Introduction

Maintaining and extending our built environment has become a major contributor to carbon emissions. IPCC found in 20XX that carbon emissions associated with maintaining the built environment account for roughly 30% of global carbon emissions. A key driver of future emissions will be a need for  cooling. The International Energy Agency predicts that gloabbly, cooling degree days will increase by 30% by 2050 <birolFutureCoolingOpportunities2018>. Much of this growth will be concentrated in equitorial regions, home to rapidly urbanizing populations. The combination of increased temperatures and more siginifanct urban infrastructure will accentuate local urban heat island effects and create gurther demand for cooling.


Many of these emissions arise from producing
the energy needed to create comfortable conditions, that is, to operate the
built environment. Unlike embodied carbon, which stops being emitted once a
structure is complete, operational carbon is emitted across the building's life
and tends to grow as equipment becomes less efficient with age
(Architecture 2030). Keeping spaces cool is expected to be a significant driver
of further increases.

As the climate warms, there is a need to


This growth will be driven by a warming climate (longer,
hotter heatwaves, as documented by Perkins-Kirkpatrick et al.) and by increasing
urbanization (more people and more built-up land, accentuating urban heat island
effects, as documented by TODO).
// cabezaBuildings2023 - "If only CO2 emissions would be considered, the share of CO2 emissions from buildings out of global CO2 emissions increases to 31%."
// perkins-kirkpatrickIncreasingTrendsRegional2020 - increasing trends in heat waves
// TODO: urban heat island source

// NARROWING #1: carbon -> cooling. birol stat is the justification for singling out cooling.
Among operational end-uses, cooling is the one whose burden is growing fastest
and concentrating where it is least affordable: cooling degree days are expected
to rise ~25% worldwide, with the largest changes in tropical regions
(Birol 2018). This makes cooling (not operational carbon in the abstract) the
end-use where design-stage decisions matter most, and matter now: in a mild
climate a building could get away with ignoring flow, but as cooling loads
climb, incremental improvements in a design's inherent ability to stay cool
compound.
// birolFutureCoolingOpportunities2018 - Cooling degree days worldwide expected to increase by 25%, most significant in tropical regions (page 37)

// REFRAMED GAP (was: "operational carbon has received little attention"). Note line 16 flags that this is backwards. The real gap is HOW design tools treat it, not WHETHER.
Operational carbon is not itself neglected: energy codes, energy-use-intensity
(EUI) targets, and efficiency standards have organized around it for decades. What is neglected is
treating cooling as a property of _form and flow_ rather than of _equipment_.
This contrast is clearest against embodied carbon, where the design-stage
prescriptions are direct and well-supported: use less material, source it over
shorter distances, and favor materials that require less energy to process.
Architectural bodies publish the data to quantify this, environmental product
declarations and supply-chain documentation are increasingly standardized, and
fast methods exist to relate material choices to structural design. Cooling has
no comparable design-stage vocabulary.
// calkinsDetailsMaterialsResilient2025 -> reducing embodied carbon
// graphic statics and shape grammars -> muellerComputationalExplorationStructural2014 (Figure 4.24)
// carbon leadership forum -> ResourceLibrary2023, resource lib has lots of embodied carbon

// The AC lock-in argument, sequenced.
Where cooling _is_ addressed at the design stage, the prescriptions largely
reduce to equipment: expand access to air-conditioned space (drawing people in
from outside and accentuating cooling demand), then meet the resulting energy
use with more efficient air conditioners, as the IEA and others recommend.
Efficient equipment is a valuable part of the solution, especially in extreme
conditions. But reliance on air conditioning sets up a ratchet. First, the
availability of cooling permits (and then rewards) design changes that
foreclose natural cooling (keeping windows closed raises air-conditioning
efficiency). Over time those choices harden into a regulatory and professional
environment that assumes air conditioning is the dominant mode of cooling and
ventilation, and architectural practice and building science shift accordingly,
even in places that never experience extreme temperatures. A more robust
approach leverages a design's inherent capacity to cool itself: the natural
ventilation potential latent in wind- and buoyancy-driven pressure differences.
The question this thesis takes up is how to bring those differences into design
decisions.
// examples of "expand access to cooling" prescriptions: TODO
// focus on increasing access to cooling centers => avivHeatStressUrban2026
// energy use intensity => Nahan 2019; zero targets offset with solar
// operational / life cycle carbon -> https://carbonleadershipforum.org/whole-life-carbon-key-to-zero/

This is hard because a design's ability to cool (and thus to offset operational
carbon) depends on time-varying environmental conditions (temperature, solar
radiation, wind speed and direction) that interact with local geometry to
produce the velocity and pressure fields that move air and carry heat, and so
shape thermal comfort. [TODO: name the comfort metric you use as the outcome
variable; otherwise "thermal comfort" reads as unoperationalized.] These fields,
and their effect on comfort, can be computed alongside geometry using
computational fluid dynamics (CFD). CFD solves the governing equations of
momentum, energy, and pressure given by the Navier–Stokes equations, with
temperature and pollutants carried as scalar variables. By discretizing a
building site or urban region into thousands to millions of cells, each solving a
version of the flow physics under prescribed boundary conditions, CFD offers a
high-fidelity picture of what a given design will do.
// etheridgeNaturalVentilationBuildings2012

However, these calculations are computationally expensive (hours to days, often
on high-performance hardware), which is incompatible with the highly iterative
early-design process. In practice CFD is typically used late, to check whether an
already-developed design meets regulatory expectations (and often only for
specialized buildings). At that point the flow results drive incremental
adjustments, not design intent.
// nahanArchitectsGuideBuilding2019
// NOTE: dropped "also for structural outcomes"; wind-loading is a different use and muddied the thermal-comfort scope. Restore if you want it.

// TERMINOLOGY: surrogate model = umbrella; reduced-order = the modal-projection subtype, used only where that precision is needed (see the "reduced-order models proper" and "modal analysis" mentions below). Reconciled across the abstract and ch1.
Reduced-cost _surrogate models_, which retain the physical relationships that
actually drive early decisions while approximating the rest, are the key to
assessing a design's cooling potential during early design (TODO: Smith,
uncertainty quantification). These fall into three broad kinds: models built on
simplified physical assumptions (hierarchical), input–output models fit to data
(black-box), and reduced-order models proper, which project the full state onto a
low-parameter subspace [77, 87]. This thesis uses two of them, one at each scale
at which cooling is designed.
// smithUncertaintyQuantificationTheory2013
// ⚠️ STRUCTURAL ASSUMPTION TO CONFIRM: physics-based -> building scale, data-driven -> urban scale. If your actual split differs, the next two paragraphs need reordering.

At the building scale, a physics-based surrogate targets a well-defined flow
state, using empirical models for the relationships that are complex but
secondary to the decision while computing what matters directly. Building energy
models are the canonical example: they replace CFD with discretized,
time-stepped solutions of heat transfer through walls, empirical heat-transfer
coefficients, and a well-mixed assumption for interior zones. Coupled with a
pressure-network calculation (empirical outdoor pressure coefficients driving
time-dependent infiltration and inter-zone flow), they capture indoor natural
cooling potential and how it responds to changing outdoor conditions. The
physics stays explicit; only the constants are learned from simplified
experiments. Such a model generalizes to any situation sharing that physics, and
what lies outside its scope is known a priori from how the model was built.
// energyplus docs

At the urban scale, where a well-mixed assumption fails and the outdoor field
itself is the object of interest, a data-driven surrogate resolves the flow by
fitting a function between observations of the field so it can interpolate across
design parameters. Convolutional neural networks are the canonical case: they
learn spatial patterns, generalize to new inputs, and have been applied to
complex flows. But they are costly to train, because they spend equal effort on
every cell when only a few patterns dominate the flow. That observation motivates
a reduced-order alternative: modal analysis, which extracts the dominant features
directly. ID-DMD does this via matrix decomposition, learning how the flow varies
over time as the domain changes linearly. These models can be built "on the fly"
given enough training data; their reach is governed by the representativeness of
that data rather than by the complexity of the underlying physics. Where the
physics-based model knows its scope a priori, the data-driven model's scope is
whatever its data covered; the two generalize in opposite ways.
// NOTE: removed "still resolves the entire flow"; it contradicted the modal-reduction point. This paragraph now carries the explicit physics-vs-data generalization contrast.

// THIRD THREAD: design representation / workflow. Tied to the two above and forward to the questions.
Good physics is not sufficient. For architectural design the model must also
represent the design in enough detail to distinguish real alternatives. Studies
introducing new modeling methods tend to use simple canonical geometries (a
shoebox in energy modeling, an airfoil in data-driven work), because the aim is
an accurate model, and applicability is treated as secondary. But in practice it
is decisive: designers arrive with sketches, precedents, and partial massing, and
need a path to translate these into the physical models that give them feedback.
Building workflows that meld into existing design practice is therefore the third
requirement, alongside adequate physics and adequate scale coverage (Shi).
// shiReviewBuildingEnergy2016 + more of arch 2030

== Aims

This thesis asks how to build workflows that let designers fold reduced-cost
surrogate models into their process to design for cooling: buildings with higher
natural ventilation potential, and urban environments with greater pedestrian
comfort, again through natural ventilation potential. The three requirements
above map to three questions:

+ [Physics/scale: building] TODO
+ [Physics/scale: urban] TODO
+ [Design representation / workflow integration] TODO

The chapters address each in turn. Chapter X ...
// three questions should mirror the three threads: building-scale physics-based surrogate, urban-scale data-driven surrogate, and design-representation/workflow.
