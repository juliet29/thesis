== Methods <sec:methods>

In this section, we describe the two components of AURA: `svg2plan`, which performs geometric reconciliation, and `plan2eplus`, which authors Airflow Network-enabled energy models. AURA's two-step approach can be contrasted with BIM2BEM pipelines, which typically simplify over-specified, semantically rich building models into energy models @lilisAutomatedGenerationBuilding2026. AURA solves the inverse problem: enriching under-specified sketches with sensible defaults suitable for early-stage design. At this stage, users are unlikely to have committed to specific construction or design details, but still require the flexibility to change and compare these choices.

Recent work has applied a similar approach to the RPLAN dataset, a large corpus of pre-labeled floor plans where known inter-room grid spacing enables systematic gap closing with a single scalar threshold @wangHierarchicalGraphRepresentation2026. Specifically, any space smaller than 3~m is identified as a gap. AURA relaxes this assumption, accepting arbitrary orthogonal sketches with gaps of unknown size. The central challenge `svg2plan` addresses is handling these gaps deterministically, in a way that remains robust to imperfect user input.

In @sec:validation, we validate both `svg2plan` and `plan2eplus`.
