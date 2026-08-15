=== Creating learning models
Given the set of labels that have been learned on the feature outcomes for distinct wind directions, we can now train a mathematical model to predict the features. The goal, however, is not simply to train a predictive model, as the EnergyPlus physical model is already inexpensive to compute. Rather, the objective is to determien which design feautures are most significant in driving better or worse predictions.

We approach this in two ways. First, a standard linear regression where we use design metrics from the literature. The advantage of using a linear regression is a lot if literature and it is very clear what is going on. We can then determine which metrics are most important by comparing the R^2 asscociated with each feature. We can assess the ability of the model to adress the variation in the dataset using the model R^2. While the linear regression, is very interepetable, it has limited expressiveness. While it can tell us which pre-computed featres are important, it can not tell us which subgraphs are most useful. TO accomplish this, we turn to  graph-based learning algorithms.
// TODO: define expressiveness

Graph-machine learning can allow us to repesent the entire connecvitivy graph with a range of details, rather than pre-computed metrics. We can use explainability methods to assess which parts of graphs were most important in creating a certain classification. Certain algorithms also enable us to assign node features, which can be futher used for the assessment.
// TODO

==== Linear regression approach
We consider the folloing wocmputed metrics in the linear regression model: (More robust: suite of traditional ML tools..)
- Plan area
- Maximum incidence factor
- Effective surface area
- Flow path and derivatives (longest, shortest, mean)

==== Graph-machine learning approach
We consider the following feature sets:
- connecicity between zones only
- Connveciviyt between zones and external window, creating a heterotenous graph with two kinds of nodes
- Graph from above with area information
- Graph from above with distinctions between doors and passages

We keep the architecture for the graph machine learning algoritms simple, using only a classical convolutional neueral network wtih two layers. This has been shown in the literature to yield high quality results, with additional architecturs adding percentage differences // TODO check this
As the goal is to create a model that can be easily explained rather than one that trades explainability for incremaenally high performance.
// llimited hyper param tuning?
//
We are able to identify which node features are most important useing METHOD, and which subgraphs are most IMPORTANT using METHOD

