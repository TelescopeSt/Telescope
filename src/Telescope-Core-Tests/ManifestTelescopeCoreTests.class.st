"
I hold the tests of `Telescope-Core`. `TLTestConnector` is a connector that displays nothing, and the subclasses of `TLWithTestConnectorTest` use it to test the generation of a visualization without a visualization framework.
"
Class {
	#name : 'ManifestTelescopeCoreTests',
	#superclass : 'PackageManifest',
	#category : 'Telescope-Core-Tests-Manifest',
	#package : 'Telescope-Core-Tests',
	#tag : 'Manifest'
}

{ #category : 'code-critics' }
ManifestTelescopeCoreTests class >> ruleTempsReadBeforeWrittenRuleV1FalsePositive [

	<ignoreForCoverage>
	^ #(#(#(#RGPackageDefinition #(#'Telescope-Core-Tests')) #'2026-11-23T18:56:52.706506+01:00') )
]
