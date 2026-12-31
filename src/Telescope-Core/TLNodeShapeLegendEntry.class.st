"
I am a dynamic legend entry to describe the shapes of the nodes. I am created by `TLLegend>>#nodeShapeDescription:forNodes:`.
"
Class {
	#name : 'TLNodeShapeLegendEntry',
	#superclass : 'TLDynamicLegendEntry',
	#category : 'Telescope-Core-Model-Legend',
	#package : 'Telescope-Core',
	#tag : 'Model-Legend'
}

{ #category : 'private-connector' }
TLNodeShapeLegendEntry >> generateWith: aTLCytoscapeConnector [
	^ aTLCytoscapeConnector generateNodeShapeLegendEntry: self
]
