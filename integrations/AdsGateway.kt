package com.example.integration

interface AdsGateway {
    fun initialize(consentAllowsAds: Boolean)
    fun showBanner()
    fun hideBanner()
    fun showInterstitial(onClosed: () -> Unit)
    fun destroy()
}

// Safe offline/default implementation; no requests or tracking.
class NoAdsGateway : AdsGateway {
    override fun initialize(consentAllowsAds: Boolean) = Unit
    override fun showBanner() = Unit
    override fun hideBanner() = Unit
    override fun showInterstitial(onClosed: () -> Unit) = onClosed()
    override fun destroy() = Unit
}
