import AudioKit
import Flutter
import SoundpipeAudioKit
import UIKit

@objc(SoundGeneratorPlugin)
public class SoundGeneratorPlugin: NSObject, FlutterPlugin {
  var onChangeIsPlaying: BetterEventChannel?
  var onOneCycleDataHandler: BetterEventChannel?
  // This is not used yet.
  var sampleRate: Int = 48000
  var isPlaying: Bool = false

  let engine = AudioEngine()
  var oscillator: MorphingOscillator = MorphingOscillator(waveformArray: [
    Table(.sine),
    Table(.square),
    Table(.triangle),
    Table(.sawtooth),
  ])
  var panner: Panner?
  var mixer: Mixer?

  public static func register(with registrar: FlutterPluginRegistrar) {
    _ = SoundGeneratorPlugin(registrar: registrar)
  }

  public override init() {
    super.init()
  }

  public init(registrar: FlutterPluginRegistrar) {
    super.init()
    self.panner = Panner(self.oscillator, pan: 0.0)
    self.mixer = Mixer(self.panner!)
    self.mixer!.volume = 1.0
    Settings.disableAVAudioSessionCategoryManagement = true
    self.engine.output = self.mixer!
    let methodChannel = FlutterMethodChannel(
      name: "sound_generator", binaryMessenger: registrar.messenger())
    self.onChangeIsPlaying = BetterEventChannel(
      name: "io.github.mertguner.sound_generator/onChangeIsPlaying",
      messenger: registrar.messenger())
    self.onOneCycleDataHandler = BetterEventChannel(
      name: "io.github.mertguner.sound_generator/onOneCycleDataHandler",
      messenger: registrar.messenger())
    registrar.addMethodCallDelegate(self, channel: methodChannel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getPlatformVersion":
      result("iOS " + UIDevice.current.systemVersion)
    case "init":
      self.oscillator.frequency = 400
      do {
        try self.engine.start()
        result(true)
      } catch {
        result(
          FlutterError(
            code: "init_error",
            message: "Unable to start AudioEngine: \(error.localizedDescription)",
            details: ""))
      }
    case "release":
      self.oscillator.stop()
      self.engine.stop()
      self.isPlaying = false
      result(nil)
    case "play":
      self.oscillator.start()
      self.isPlaying = true
      onChangeIsPlaying?.sendEvent(event: true)
      result(nil)
    case "stop":
      self.oscillator.stop()
      self.isPlaying = false
      onChangeIsPlaying?.sendEvent(event: false)
      result(nil)
    case "dB":
      if self.mixer!.volume >= 0.000001 {
        result(Double(20.0 * log10(self.mixer!.volume)))
      } else {
        result(-120.0)
      }
    case "volume":
      result(Double(self.mixer!.volume))
    case "isPlaying":
      result(self.isPlaying)
    case "setAutoUpdateOneCycleSample":
      result(nil)
    case "setFrequency":
      let args = call.arguments as! [String: Any]
      self.oscillator.frequency = AUValue((args["frequency"] as! NSNumber).doubleValue)
      result(nil)
    case "setWaveform":
      let args = call.arguments as! [String: Any]
      let waveType = args["waveType"] as! String

      switch waveType {
      case "SINUSOIDAL":
        self.oscillator.index = 0
      case "SQUAREWAVE":
        self.oscillator.index = 1
      case "TRIANGLE":
        self.oscillator.index = 2
      case "SAWTOOTH":
        self.oscillator.index = 3
      default:
        self.oscillator.index = 0
      }

      result(nil)
    case "setBalance":
      let args = call.arguments as! [String: Any]
      self.panner!.pan = AUValue((args["balance"] as! NSNumber).doubleValue)
      result(nil)
    case "setVolume":
      let args = call.arguments as! [String: Any]
      let volume = max(0, min(1, (args["volume"] as! NSNumber).doubleValue))
      self.mixer!.volume = AUValue(volume)
      result(nil)
    case "setDecibel":
      let args = call.arguments as! [String: Any]
      let dB = max(-120.0, min(0.0, (args["dB"] as! NSNumber).doubleValue))
      let linearVolume = pow(10.0, dB / 20.0)
      self.mixer!.volume = AUValue(linearVolume)
      result(nil)
    case "getSampleRate":
      result(self.sampleRate)
    case "refreshOneCycleData":
      result(nil)
    case "setCleanStart":
      result(nil)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
}
