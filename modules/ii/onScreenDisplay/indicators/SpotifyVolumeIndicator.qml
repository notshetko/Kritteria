import qs.services
import QtQuick
import qs.modules.ii.onScreenDisplay

OsdValueIndicator {
    id: root
    value: MprisController.spotifyVolume
    icon: root.value <= 0 ? "volume_off" : (root.value < 0.5 ? "volume_down" : "volume_up")
    name: "Spotify"

    surfaceColor: Qt.rgba(0.07, 0.07, 0.07, 0.55)
    glassTint: Qt.rgba(0.114, 0.725, 0.329, 0.55)
    iconBackgroundColor: "#1DB954"
    iconColor: "#121212"
    sliderHighlightColor: "#1DB954"
    sliderTrackColor: "#535353"
    sliderHandleColor: "#1ED760"
    sliderDotColor: "#B3B3B3"
    sliderDotColorHighlighted: "#121212"
    valueBackgroundColor: "#1DB954"
    valueColor: "#121212"
}
