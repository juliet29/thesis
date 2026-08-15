// issues to sort out / things to defie: area / geometry for a given room ~ room goemetry, layout ~ unit id geometry
=== Intro to MSD dataset
Dataset claims to be more realistic than others available, which means it has meaninfgul and representative graphs and floew netwroks. However, realism comes with real skews and rotations present in realized buildings, as well constuction geometry artifacts that dont materially affect the buildings thermal performance. This creates a need for signidificant geometry pre-processing.

We doenload it from [CITE] as a dataframe containing various rows and columns.. Individual geometric components are represented as individual rows, meaning the boundary of each room, wall, door, and window has its own row in the dataframe. Various identifying columnes are provided, indicating which geometry belongs to which larger group. There are rows representing indivudaul units. Many untis with differnt orientsations may be laid out in a singel apartment. We focus on the unique units, which represent unique design configurations of rooms and windows and provide valuable new infortmation (invariate? e3..)

Unique units are identified by their unit identigiers. We further downselect on the data set to get  units that have at least two unique areas and have no incalid geometries.

Assign names to each area based on the type that its identified with, creating a small, identifiable subsets of rooms. Each room gets a unique index that is appended to the room type, so that all room names are unique.

=== Geometry processing

Goal of geometry processing was to create geometries suitable for simulation using EnergyPlus. We leverage AURA (TODO: previous chapter) for this purpose. AURA operated on orthogonal floor plan geometries. Very few of the units in the dataset are truly orthogonal, but many are almost orthogonal reflecting slight rotations needed to accomodate real building constraints. The goal is then to determine wheich plans can be made orthogonal and operate on them, carrying them through the remaining AURA pipeline. We make this distinction by attempting to orthogonalize all unique units, then removing those where the orthogonalization process creates invalid polygons.

Orhtogonalization is accomplished by rotating the individual area geometries so that most of the surfaces / lines are oriented along the cardinal X and Y axes. However, many goemetries will still have skews. To adrress this, we go through each surface and calcuate the angle with the nearest cardinal axis. We move the surface by that angle, and take note of the new surface coordinates, ensuring to snap the vertices of the neighboring surfaces to the new coordinates. This process is repeated for all surfaces in an area, and all areas associated in a unit id. If an angle that is large relative to both cardinal axes is identified, then the entire unit is discuarded as being non-orthogonal.

One further challenge with MSD dataset is high fidelity represenation of construction geometries, ie walls that are set apart to accomadate mechanical / electrical / p;umbing infrastructe, but do not alter the intended design intent. This creates small bends in the area geometries that are on a scale much smaller thatn the overall geometry. Eliminiating these bends while keeping the surfaces aligned to cardinal axes and preserving the shapes distinguishing features is non-triavial: applying xyz simplification algorithm available through the Shapely 2D geometry processing package created new skewed surfaces and degenerate geometries. Our solutioin was to catalog the dominant types of bends observed in the geometries, and program solutions to each. We then go through each geometry in a unit id and apply the needed changes, creating simplified gometeris that preserve their orthogonality.

The full pipeline for creating simulation-ready geometries  from the initial MSD dataset thus involves finding uniqu units, applying a full-body rotation to all geometries, inddicidually orthogonalizing and simplifying each component geometry. Then, the `svg2plan` componentent og AURA is applied to close remaining holes in the geometries, enablling proper adjaacencies to be identigied bewtween each surface.


==== Conncectity

The MSD dataset also comes with window and door information. For the purpose of focusing on interior layouts, we focus on the connecvity of the plans rather than distinct geometrical freatures. We thus seek to identify the connectivity relationships and then assign unfirom door and window sizes, which shrink to reflect smaller wall widths if needed. To identify door adjacencies, we apply an algorithm based on that which is available therough MSD source [cite]: using the original, area geometries, from the MSD dataframe, we compare the distance with the relavant door geometries. If, the door is within a fixed distance which is known for the entire dataset, we assign a door. As the goal is to idenfify connecivityities bewtween two doors, we create an edge between rooms where a door is close to both.


// IMPLEMENTATION THING: Need to put in final orienation before do room adjacencies..
The MSD dataset also contains infromation about entry doors. These are used to normalize the orientation of each unit. The fixed room is oriented to tht its entry door points in fixed direction. Initiall, we choose the southern direction. The full angle rotatiion is thus the minimal rotation needed to align a plan with the cardinal axes and the additional rottion to place its room to the south. Normalizing the orientation of units in each layout is useful as it allows us to.. // TODO.

Identifying window adjacencies is slightly more challenging. Door conncecitivities between rooms are rotation invariant. Adjacencies between a rooom and a given facade change when that room is rotated. The window (/exterior) geometries also exist on skewed axes,  meaning that the window geometries need to be rotated to reflect the rotation of the layout geometty to be on the cardinal axes. We record the solid body rotation angle of the layout geometries and apply this to the windows as well. We can then project the window geometry onto the boundary of the layouts in order to identify which room the window is connected to, and the correct facade direction.



// TO DISCUSS IN INTRO: goal is creating generalizable insifghts based on conncecitvity and llayouts.
// TO IMPLEMENT: airboundaries for passages..


==== Energy modeling

The `plan2eplus` part of AURA is applied to convert the layouts, door and window connecitivity information into enrrgy models and set up the Airflow Network. The default boundary conditions are changed in order to reflect the presence of each layout in a larger apartment building. TO do this, we need to distinguish walls that are adiabatic from those that have an "outside" boundary condition, meaning they are exposed to sun and wind. We assume that all rooms are in a middling floor, setting the floor and cieling relationships adiabatic. To distinguish the walls, we look at the surfaces containing the boundary of each layout, which creates a cycle. we split the cycle so that all adjacent walls contained between walls that have windows are considered exterior.

We use the same unit heights, window and door sizes, and construction details for each unit. These are the same as the case study in chapter 2.

