"
I hold the model of a visualization: its nodes, connections and groups, their styles, their interactions and actions, and its legend. I render nothing myself: a connector, which is in another project, does it.

## Entry points

- `TLVisualization` is the visualization to fill, then to open.
- `TLStyleSheet` holds the styles, and `TLLegend` the legend of a visualization.

## Interactions with other packages

- *Depends on*: `Telescope-Layouts` for the layouts of the groups, and the external projects Stylesheet, MaterialColors and PharoBackwardCompatibility.
- *Used by*: `Telescope-VisualizationTemplates` and `Telescope-Demo`, which build visualizations with me.

## Extension points

A connector to a visualization framework is a subclass of `TLViewConnector`. It implements the generation of each kind of element. `TLCurrentConnector` chooses the connector to use.
"
Class {
	#name : 'ManifestTelescopeCore',
	#superclass : 'PackageManifest',
	#category : 'Telescope-Core-Manifest',
	#package : 'Telescope-Core',
	#tag : 'Manifest'
}
