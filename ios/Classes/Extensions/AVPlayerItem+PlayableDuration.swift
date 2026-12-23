import AVFoundation

extension AVPlayerItem {
    /// AVFoundation reports twice the real length for fragmented MP4 whose
    /// `moov` already states the full duration (YouTube's audio-only AAC), and
    /// plays silence for the second half. `forwardPlaybackEndTime` holds the
    /// real end when the caller supplied one.
    var playableDuration: CMTime { cappedToPlaybackEnd(duration) }

    func cappedToPlaybackEnd(_ duration: CMTime) -> CMTime {
        let end = forwardPlaybackEndTime
        guard end.isNumeric, duration.isNumeric, end < duration else { return duration }
        return end
    }
}
