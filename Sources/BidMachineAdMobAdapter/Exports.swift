//
//  Exports.swift
//  BidMachineAdMobAdapter
//
//  Re-export the adapter's SPM dependencies so a single
//  `import BidMachineAdMobAdapter` also vends the `BidMachine` and
//  `GoogleMobileAds` symbol namespaces (Nimbus "Kit" Export.swift pattern).
//

@_exported import BidMachine
@_exported import GoogleMobileAds
