//
//  PrebidBannerAdapter.swift
//  BidMachineAdMobAdapter
//
//  Created by Dzmitry on 03/12/2024.
//

import Foundation
import BidMachine
import GoogleMobileAds

@objc(BidMachineCustomEventBanner)
final class PrebidBannerAdapter: MediationAdapter {
    private var provider: BidMachineAdProvider<BidMachineBanner>?
    
    func loadBanner(
        for adConfiguration: MediationBannerAdConfiguration,
        completionHandler: @escaping GADMediationBannerLoadCompletionHandler
    ) {
        // DEBUG(BM-fill-probe):
        AppLogger.error("DEBUG(BM-fill-probe) BidMachineCustomEventBanner.loadBanner invoked by GAM", category: "bm_fill_probe")
        self.provider = .bannerOrFail(
            googleSize: adConfiguration.adSize,
            strategy: .prebid,
            completionHandler: completionHandler
        )
        self.provider?.loadAd(mediationParams: adConfiguration.credentials)
    }
}
