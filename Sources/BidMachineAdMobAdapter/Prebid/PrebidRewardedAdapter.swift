//
//  PrebidRewardedAdapter.swift
//  BidMachineAdMobAdapter
//
//  Created by Dzmitry on 03/12/2024.
//

import Foundation
import BidMachine
import GoogleMobileAds

@objc(BidMachineCustomEventRewarded)
final class PrebidRewardedAdapter: MediationAdapter {
    private var provider: BidMachineAdProvider<BidMachineRewarded>?

    func loadRewardedAd(
        for adConfiguration: MediationRewardedAdConfiguration,
        completionHandler: @escaping GADMediationRewardedLoadCompletionHandler
    ) {
        // DEBUG(BM-fill-probe):
        AppLogger.error("DEBUG(BM-fill-probe) BidMachineCustomEventRewarded.loadRewardedAd invoked by GAM", category: "bm_fill_probe")
        self.provider = .rewarded(strategy: .prebid, completionHandler: completionHandler)
        self.provider?.loadAd(mediationParams: adConfiguration.credentials)
    }
}
