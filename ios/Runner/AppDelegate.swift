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
        let paymentMethodStr = args["paymentMethod"] as? String
        print("🚀 [Dhamen iOS] launchDhamen called with checkoutId: \(checkoutId), paymentMethod: \(paymentMethodStr ?? "nil")")

        if #available(iOS 15.0, *) {
          DispatchQueue.main.async {
            var topController: UIViewController = controller
            while let presented = topController.presentedViewController {
              topController = presented
            }
            DhamenLauncher.launch(from: topController, checkoutId: checkoutId, paymentMethod: paymentMethodStr) { status in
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

  override func application(
    _ app: UIApplication,
    open url: URL,
    options: [UIApplication.OpenURLOptionsKey : Any] = [:]
  ) -> Bool {
    ApplicationDelegate.shared.application(
      app,
      open: url,
      sourceApplication: options[UIApplication.OpenURLOptionsKey.sourceApplication] as? String,
      annotation: options[UIApplication.OpenURLOptionsKey.annotation]
    )
    return super.application(app, open: url, options: options)
  }
}

// MARK: - DhamenSDK Bridge
@available(iOS 15.0, *)
public class DhamenLauncher {
  @MainActor
  public static func launch(
    from viewController: UIViewController,
    checkoutId: String,
    paymentMethod: String? = nil,
    completion: @escaping (DhamenSDKResult) -> Void
  ) {
    let scheme = "sa.elm.dhamen.payment"

    guard let configuration = try? PaymentConfiguration(scheme: scheme, environment: .production) else {
      print("❌ [Dhamen] PaymentConfiguration failed")
      completion(.failure)
      return
    }

    let model = DhamenSDKModel(configuration: configuration)
    var isHandled = false
    weak var hostingRef: UIViewController?

    let safeCompletion: (DhamenSDKResult) -> Void = { result in
      guard !isHandled else { return }
      isHandled = true
      print("💠 [Dhamen] Completion callback received: \(result)")
      DispatchQueue.main.async {
        if let hosting = hostingRef {
          hosting.dismiss(animated: true) {
            completion(result)
          }
        } else {
          viewController.dismiss(animated: true) {
            completion(result)
          }
        }
      }
    }

    let sdkView = SDKWrapperView(
      model: model,
      checkoutId: checkoutId,
      paymentMethod: paymentMethod,
      scheme: scheme,
      completion: safeCompletion
    )

    let hostingController = UIHostingController(rootView: sdkView)
    hostingRef = hostingController
    hostingController.modalPresentationStyle = .overFullScreen
    hostingController.view.backgroundColor = .clear
    viewController.present(hostingController, animated: true, completion: nil)
  }
}

@available(iOS 15.0, *)
struct SDKWrapperView: View {
  @ObservedObject var model: DhamenSDKModel
  let checkoutId: String
  let paymentMethod: String?
  let scheme: String
  let completion: (DhamenSDKResult) -> Void
  
  @State private var hasStarted = false
  @State private var wasPresented = false

  var body: some View {
    ZStack {
      Color.white.edgesIgnoringSafeArea(.all)
      VStack(spacing: 20) {
        ProgressView()
          .progressViewStyle(CircularProgressViewStyle(tint: .black))
          .scaleEffect(2.0)
        
        Text(hasStarted ? "Processing Payment..." : "Starting Dhamen SDK...")
          .font(.headline)
          .foregroundColor(.black)
      }
    }
    .onAppear {
      if !hasStarted {
        hasStarted = true
        Task {
          // Apple Pay disabled for now -> Default to card payment
          let selectedMethod: SelectedPaymentMethod = .card
          await model.start(paymentID: checkoutId, paymentMethod: selectedMethod)
        }
      }
    }
    .dhamenSDK(model: model, completion: completion)
    .dhamenSDKHandleAsyncPayment(scheme: scheme)
    .onChange(of: model.dhamenSDKPresentationState) { state in
      print("💠 [Dhamen] Presentation state changed to: \(state)")
      if state == .presented {
        wasPresented = true
      } else if wasPresented && state == .notPresented {
        print("💠 [Dhamen] SDK Sheet closed -> Dismissing hosting controller")
        completion(.canceled)
      }
    }
  }
}
