import FBSDKCoreKit
import Firebase
import Flutter
import GoogleMaps
import UIKit
import DhamenSDK
import SwiftUI

@main
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GMSServices.provideAPIKey("AIzaSyCaCSJ0BZItSyXqBv8vpD1N4WBffJeKhLQ")
    if #available(iOS 10.0, *) {
      UNUserNotificationCenter.current().delegate = self as? UNUserNotificationCenterDelegate
    }
    GeneratedPluginRegistrant.register(with: self)
    application.registerForRemoteNotifications()

    let dhamenChannel = FlutterMethodChannel(
      name: "com.scan.sa/dhamen",
      binaryMessenger: (window?.rootViewController as? FlutterViewController)?.binaryMessenger ?? (window?.rootViewController as! FlutterViewController).binaryMessenger
    )
    dhamenChannel.setMethodCallHandler({
      [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) -> Void in
      guard let self = self, let controller = self.window?.rootViewController else {
        result(FlutterError(code: "UNAVAILABLE", message: "View controller not available", details: nil))
        return
      }

      if call.method == "launchDhamen" {
        guard let args = call.arguments as? [String: Any],
              let checkoutId = args["checkoutId"] as? String else {
          result(FlutterError(code: "INVALID_ARGS", message: "Missing checkoutId", details: nil))
          return
        }
        print("🚀 [Dhamen iOS] launchDhamen called with checkoutId: \(checkoutId)")

        if #available(iOS 15.0, *) {
          DispatchQueue.main.async {
            var topController: UIViewController = controller
            while let presented = topController.presentedViewController {
              topController = presented
            }
            DhamenLauncher.launch(from: topController, checkoutId: checkoutId) { status in
              switch status {
              case .success(let details):
                if case .card(let amount) = details {
                  result(["status": "success", "amount": amount.description])
                } else {
                  result(["status": "success"])
                }
              case .failure:
                result(FlutterError(code: "PAYMENT_ERROR", message: "Payment failed", details: nil))
              case .canceled:
                result(FlutterError(code: "PAYMENT_CANCELLED", message: "User cancelled", details: nil))
              @unknown default:
                result(FlutterError(code: "UNKNOWN_ERROR", message: "Unknown payment status", details: nil))
              }
            }
          }
        } else {
          result(FlutterError(code: "UNSUPPORTED_OS", message: "iOS 15.0+ required for DhamenSDK", details: nil))
        }
      } else {
        result(FlutterMethodNotImplemented)
      }
    })

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
}

// MARK: - DhamenSDK Bridge
@available(iOS 15.0, *)
public class DhamenLauncher {
  @MainActor
  public static func launch(
    from viewController: UIViewController,
    checkoutId: String,
    completion: @escaping (DhamenSDKResult) -> Void
  ) {
    let scheme = "sa.elm.dhamen.payment"

    guard let configuration = try? PaymentConfiguration(scheme: scheme, environment: .production) else {
      print("❌ [Dhamen] PaymentConfiguration failed")
      completion(.failure)
      return
    }

    let model = DhamenSDKModel(configuration: configuration)
    let sdkView = SDKWrapperView(model: model, checkoutId: checkoutId, completion: { result in
      print("💠 [Dhamen] Completion callback received: \(result)")
      viewController.dismiss(animated: true) {
        completion(result)
      }
    })

    let hostingController = UIHostingController(rootView: sdkView)
    hostingController.modalPresentationStyle = UIModalPresentationStyle.fullScreen
    viewController.present(hostingController, animated: true, completion: nil)
  }
}

@available(iOS 15.0, *)
struct SDKWrapperView: View {
  @ObservedObject var model: DhamenSDKModel
  let checkoutId: String
  let completion: (DhamenSDKResult) -> Void
  
  @State private var hasStarted = false

  var body: some View {
    ZStack {
      Color.white.edgesIgnoringSafeArea(.all)
      VStack(spacing: 20) {
        ProgressView()
          .progressViewStyle(CircularProgressViewStyle(tint: .black))
          .scaleEffect(2.0)
        
        Text(hasStarted ? "Initializing Payment..." : "Starting Dhamen SDK...")
          .font(.headline)
          .foregroundColor(.black)
      }
    }
    .onAppear {
      if !hasStarted {
        hasStarted = true
        Task {
          print("🚀 [Dhamen] Calling model.start with checkoutId: \(checkoutId)")
          await model.start(paymentID: checkoutId)
        }
      }
    }
    .dhamenSDK(model: model, completion: completion)
  }
}
