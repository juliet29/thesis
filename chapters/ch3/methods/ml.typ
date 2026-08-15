=== Creating learning models
Given the labels learned from the feature outcomes for distinct wind directions, we can now train a mathematical model to predict the features. The goal, however, is not simply to train a predictive model, as the EnergyPlus physical model is already inexpensive to compute. Rather, the objective is to determine which design features are most significant in driving better or worse performance.

We approach this in two ways. First, a standard linear regression using design metrics from the literature. The advantages of a linear regression are that it is well supported by the literature and that it is very clear what is going on. We can then determine which metrics are most important by comparing the $R^2$ associated with each feature, and we can assess the ability of the model to address the variation in the dataset using the model $R^2$. While the linear regression is very interpretable, it has limited expressiveness. While it can tell us which pre-computed features are important, it cannot tell us which subgraphs are most useful. To accomplish this, we turn to graph-based learning algorithms.
// TODO: define expressiveness

Graph-machine learning allows us to represent the entire connectivity graph at a range of levels of detail, rather than pre-computed metrics. We can use explainability methods to assess which parts of the graphs were most important in creating a certain classification. Certain algorithms also enable us to assign node features, which can be further used for the assessment.
// TODO

==== Linear regression approach
We consider the following computed metrics in the linear regression model: - Plan area
- Maximum incidence factor
- Effective surface area
- Flow path and derivatives (longest, shortest, mean)
// (More robust: suite of traditional ML tools..)


==== Graph-machine learning approach
We consider the following feature sets:
- Connectivity between zones only
- Connectivity between zones and external windows, creating a heterogeneous graph with two kinds of nodes
- Graph from above with area information
- Graph from above with distinctions between doors and passages

We keep the architecture for the graph-machine-learning algorithms simple, using only a classical convolutional neural network with two layers. This has been shown in the literature to yield high-quality results, with additional architectures adding only percentage differences. // TODO check this
The goal is to create a model that can be easily explained rather than one that trades explainability for incrementally higher performance.
// llimited hyper param tuning?

=== Graph explainability
We are able to identify which node features and subgraphs are most important by leveraging pyTorch Geometric's explainability modules.
