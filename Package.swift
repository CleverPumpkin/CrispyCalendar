// swift-tools-version: 5.9

import PackageDescription

let package = Package(
	name: "CrispyCalendar",
	platforms: [
		.iOS(.v15)
	],
	products: [
		.library(
			name: "CrispyCalendar",
			targets: [
				"CrispyCalendar"
			]
		)
	],
	targets: [
		.target(
			name: "CrispyCalendarObjC",
			path: "CrispyCalendar",
			sources: [
				"View/CPCViewSelection.m",
				"View/CPCViewTitleStyle.m"
			],
			publicHeadersPath: "SPM/include"
		),
		.target(
			name: "CrispyCalendar",
			dependencies: [
				"CrispyCalendarObjC"
			],
			path: "CrispyCalendar",
			exclude: [
				"Model/CPCCalendarUnitsStorage.h",
				"Model/CPCCalendarUnitSymbolStyle.h",
				"SPM/include",
				"Supporting Files",
				"View/CPCDayCellRenderer.h",
				"View/CPCDayCellState.h",
				"View/CPCViewSelection.h",
				"View/CPCViewSelection.m",
				"View/CPCViewTitleStyle.h",
				"View/CPCViewTitleStyle.m"
			]
		)
	]
)
