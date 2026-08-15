=== `svg2plan`: Transforming SVGs into simulation-ready geometry <sec:svg2plan>

`svg2plan` converts SVG files into geometry that can be passed into an EnergyPlus simulation. It is designed to work with a range of inputs that are the products of early-stage design, i.e., SVGs directly representing conceptual floor plans or drawn over existing blueprints. It executes a deterministic algorithm that produces hole-free geometry. This allows the downstream `plan2eplus` library to infer adjacent surfaces for specifying heat transfer boundaries. Another output is connectivity information, which `plan2eplus` uses to place windows and doors. The geometric core of `svg2plan` includes orthogonalization of near-orthogonal inputs, adjacency inference, and hole-filling.

The methods for SVG manipulation are adapted from @drangProcessingLayeredSVGs2020. The method for creating adjacency graphs is informed by de Berg et al.'s algorithms for identifying spatial relationships between line segments, which, in turn, enable efficient identification of neighboring surfaces within a 2D plane @debergComputationalGeometryAlgorithms2008. Unlike constraint solvers used in other settings for CAD-based problems, which are designed for over-constrained systems with many competing specifications, our approach uses simple graph-based heuristics for planar geometries. These are more robust to the noise and incompleteness inherent in early-stage sketches.

#figure(
  grid(
    columns: 3,
    gutter: 1em,
    [#figure(image("/figures/ch1/methods/sv2_cand.png", width: 100%), caption: [Candidate neighbors]) <fig:svsub1>],
    [#figure(image("/figures/ch1/methods/sv2_pull.png", width: 100%), caption: [Remove false candidates]) <fig:svsub2>],
    [#figure(image("/figures/ch1/methods/sv2_graph.png", width: 100%), caption: [Adjacency graph]) <fig:svsub3>],
  ),
  caption: [Forming the adjacency graph for a target surface],
) <fig:sv2-details>

==== Inputs and assumptions

To prepare geometry for `svg2plan`, users are expected to mark up the spaces that make up a room, but not the walls in between them. EnergyPlus treats these walls as 1D geometrically, assigning physical properties through materials and constructions for heat transfer calculations. `svg2plan` reads rectangles and paths from an incoming .svg file. It performs initial modifications by scaling pixels to meters using reference lengths provided by the user. It also performs a coordinate transformation, changing from the SVG coordinate system, where growth in the y-axis moves down, to a standard mathematical basis, where growth in the y-axis moves up.

The module assumes that incoming geometry consists of non-overlapping polygons that are closed and orthogonal (consisting of only 90° angles). However, orthogonality is a soft constraint for the user. The module attempts to fix slightly oblique polygons by re-aligning them with the x and y axes. We emphasize that `svg2plan` intentionally does not process polygons with significant curves and angles. The soft-orthogonal constraint strikes a balance between being representative of many typical residential floor plan geometries and keeping the module tractable.

==== Adjacency graphs

The key task of `svg2plan` is to close gaps in user geometry. When users mark up the plan and select only the areas enclosed by rooms, gaps representing the walls remain. The size of these gaps may not be known ahead of time, and users may not be precise in their mark-ups, introducing further uncertainty. `svg2plan` addresses this problem by moving the surfaces of closed polygons to meet their nearest neighbors, effectively eliminating gaps. This is done by first creating two axis-aligned adjacency graphs (representing the x and y axes) that encode the gaps to be eliminated before proceeding with the gap elimination.

Each axis-aligned adjacency graph consists of vertices and edges. The vertices represent the surfaces of polygons that are aligned with that axis. Vertices are connected by edges if their corresponding surfaces should be aligned once gaps are closed. The edges also encode the distance each surface will need to move in order to become aligned with its neighbor.

To identify the neighbors of a target surface, we first consider candidate neighbors (@fig:svsub1): parallel surfaces that (1) do not share a domain with the target surface, (2) overlap when projected onto the target surface, and (3) are located further along the axis than the target surface. Where there are multiple candidate neighbors in a single polygon, we only consider the candidate closest to the target surface. Next, we filter down to surfaces that should be touching in the corrected geometry (@fig:svsub2). Such surfaces should be separated from the target surface by only a gap, i.e., no other room's geometry should lie in their intervening space. The adjacency graph is created by repeating this procedure for every axis-aligned surface. After the graph is created, surfaces are moved accordingly.

Gaps may emerge when a target surface has multiple neighbors that are an uneven distance away, as shown in (@fig:svsub3). To address this, we conduct a final check for holes in the plan by examining the intersection of every pair in each adjacency graph. Where holes are identified, we assess the impact of moving any of the surrounding surfaces to cover the gap. We choose the movement that minimizes the change in area and shape factor of the owning polygon.

==== Connectivity graphs and handoff

After the process of correcting the geometries is completed, the data is exported as a JSON file. The adjacency graphs are exported alongside the geometry as static YAML files. These can be edited by the user and down-selected into connectivity graphs, which encode the edges along which doors and windows are located.

The connectivity graphs produced by the user are valuable, and because they are preserved as YAML files, they can be re-used across designs. `plan2eplus` also does not error on invalid connections, but rather skips them. Therefore, adjacencies can be re-used across iterations of a design, assuming that room names are constant.
