// issues to sort out / things to defie: area / geometry for a given room ~ room goemetry, layout ~ unit id geometry
=== Introduction to the MSD dataset
The Modified Swiss Dwellings (MSD) dataset is designed to be more realistic than other popular floor plan datasets @engelenburgMSDBenchmarkDataset2024. It has meaningful and representative graphs and flow networks. However, this realism comes with the skews and rotations present in realized buildings, as well as construction geometry artifacts that do not materially affect a building's thermal performance. This creates a need for significant geometry pre-processing.

The MSD dataset can be accessed as a dataframe. Individual geometric components are represented as individual rows, meaning the boundary of each room, wall, door, and window has its own row in the dataframe. Various identifying columns are provided, indicating which geometry belongs to which larger group. There are also rows representing individual units. Many units with different orientations may be laid out in a single apartment. We focus on the unique units, which represent unique design configurations of rooms and windows and provide valuable new information. //(invariate? e3..)

Unique units are identified by their unit identifiers. We further down-select the dataset to units that have at least two unique areas and no invalid geometries.

We assign a name to each area based on the type it is identified with, creating small, identifiable subsets of rooms. Each room gets a unique index that is appended to the room type, so that all room names are unique.

=== Geometry processing

The goal of geometry processing is to create geometries suitable for simulation in EnergyPlus. We leverage AURA for this purpose. AURA operates on orthogonal floor-plan geometries. However, very few of the units in the dataset are truly orthogonal.  Many are nearly orthogonal, possessing slight rotations needed to accommodate real building constraints. The goal is then to determine which plans can be made orthogonal and to operate on those, carrying them through the remainder of the AURA pipeline. We make this distinction by attempting to orthogonalize all unique units, then removing those where the orthogonalization process creates invalid polygons.

Orthogonalization is accomplished by rotating the individual area geometries so that most of the surfaces and lines are oriented along the cardinal X and Y axes. However, many geometries will still have skews. To address this, we go through each surface and calculate its angle to the nearest cardinal axis. We move the surface by that angle and record the new surface coordinates, snapping the vertices of the neighboring surfaces to the new coordinates. This process is repeated for all surfaces in an area, and for all areas associated with a unit ID. If an angle that is large relative to both cardinal axes is identified, the entire unit is discarded as non-orthogonal.

One further challenge with the MSD dataset is the high-fidelity representation of construction geometries, i.e., walls that are set apart to accommodate mechanical, electrical, or plumbing infrastructure but do not alter the design intent. This creates small bends in the area geometries on a scale much smaller than the overall geometry. Eliminating these bends while keeping the surfaces aligned to the cardinal axes and preserving the shape's distinguishing features is non-trivial: applying polygon simplification algorithms available through the Shapely 2D geometry processing package produced new skewed surfaces and degenerate geometries. Our solution was to catalog the dominant types of bends observed in the geometries and program a solution to each. We then go through each geometry in a unit ID and apply the needed changes, creating simplified geometries that preserve their orthogonality.

The full pipeline for creating simulation-ready geometries from the initial MSD dataset thus involves finding unique units, applying a full-body rotation to all geometries, and individually orthogonalizing and simplifying each component geometry. Then, the `svg2plan` component of AURA is applied to close remaining holes in the geometries, enabling proper adjacencies to be identified between each surface.


==== Connectivity

The MSD dataset also comes with window and door information. To focus on interior layouts, we consider the connectivity of the plans rather than their distinct geometric features. We thus seek to identify the connectivity relationships and then assign uniform door and window sizes, which shrink to reflect smaller wall widths if needed. To identify door adjacencies, we apply an algorithm based on the one available through the MSD source: using the original area geometries from the MSD dataframe, we compare their distance to the relevant door geometries @engelenburgMSDBenchmarkDataset2024. If a door is within a fixed distance, which is known for the entire dataset, we assign a door. As the goal is to identify connectivity between rooms, we create an edge between two rooms where a door is close to both.


// IMPLEMENTATION THING: Need to put in final orienation before do room adjacencies..
The MSD dataset also contains information about entry doors. These are used to normalize the orientation of each unit. Each unit is oriented so that its entry door points in a fixed direction. Initially, we choose the southern direction. The full rotation is thus the minimal rotation needed to align a plan with the cardinal axes plus the additional rotation needed to place its entry to the south. Normalizing the orientation of units in each layout is useful as it allows us to // TODO.

Identifying window adjacencies is slightly more challenging. Door connectivities between rooms are rotation-invariant. Adjacencies between a room and a given facade change when that room is rotated. The window (exterior) geometries also exist on skewed axes, meaning they must be rotated to match the layout geometry's rotation onto the cardinal axes. We record the solid-body rotation angle of the layout geometries and apply it to the windows as well. We can then project the window geometry onto the boundary of the layouts to identify which room the window is connected to, and the correct facade direction.



// TO DISCUSS IN INTRO: goal is creating generalizable insifghts based on conncecitvity and llayouts.
// TO IMPLEMENT: airboundaries for passages..


==== Energy modeling

The `plan2eplus` part of AURA is applied to convert the layouts and door and window connectivity information into energy models and to set up the Airflow Network. The default boundary conditions are changed to reflect the presence of each layout in a larger apartment building. To do this, we need to distinguish walls that are adiabatic from those that have an "outside" boundary condition, meaning they are exposed to sun and wind. We assume that all rooms are on a middle floor, setting the floor and ceiling boundary conditions to adiabatic. To distinguish the walls, we look at the surfaces forming the boundary of each layout, which creates a cycle. We split the cycle so that all walls falling between walls that have windows are considered exterior.

We use the same unit heights, window and door sizes, and construction details for each unit. These are the same as in the case study in Chapter 2.
