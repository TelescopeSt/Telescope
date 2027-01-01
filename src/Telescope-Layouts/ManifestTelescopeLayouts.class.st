"
I hold the layouts that compute the positions of the nodes and of the groups of a visualization. `TLLayout` is the superclass to extend to add a layout.

## Interactions with other packages

- *Used by*: `Telescope-Core` and `Telescope-VisualizationTemplates`.
- *Must not depend on*: `Telescope-Core`. I only send messages to the drawables that I place, so I can be loaded alone with the group `layout-core` of the baseline.
"
Class {
	#name : 'ManifestTelescopeLayouts',
	#superclass : 'PackageManifest',
	#category : 'Telescope-Layouts-Manifest',
	#package : 'Telescope-Layouts',
	#tag : 'Manifest'
}
