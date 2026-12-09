import Foundation

/// Features that depend on how this copy of VoiceInk was built.
enum BuildFeatures {
    /// False in the NoWhisper configuration, which builds without whisper.cpp.
    #if NO_WHISPER
        static let isWhisperAvailable = false
    #else
        static let isWhisperAvailable = true
    #endif
}
