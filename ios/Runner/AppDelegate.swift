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
      name: "com.friday.sa/dhamen",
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
        let applePayMerchantId = (args["applePayMerchantId"] as? String) ?? "merchant.com.friday.sa.user.mobile"
        let applePayCompanyName = (args["applePayCompanyName"] as? String) ?? "Friday"
        let logMsg = "🚀 [Dhamen iOS] launchDhamen called with checkoutId: \(checkoutId), paymentMethod: \(paymentMethodStr ?? "nil"), merchantId: \(applePayMerchantId), companyName: \(applePayCompanyName) (Production/Live Environment)"
        print(logMsg)
        dhamenChannel.invokeMethod("onNativeLog", arguments: ["log": logMsg])

        if #available(iOS 15.0, *) {
          DispatchQueue.main.async {
            var topController: UIViewController = controller
            while let presented = topController.presentedViewController {
              topController = presented
            }
            DhamenLauncher.launch(
              from: topController,
              checkoutId: checkoutId,
              paymentMethod: paymentMethodStr,
              applePayMerchantId: applePayMerchantId,
              applePayCompanyName: applePayCompanyName
            ) { status in
              dhamenChannel.invokeMethod("onNativeLog", arguments: ["log": "💠 [Dhamen iOS] Callback Status: \(status)"])
              switch status {
              case .success(let details):
                if case .card(let amount) = details {
                  result(["status": "success", "amount": amount.description])
                } else {
                  result(["status": "success"])
                }
              case .failure:
                result(["status": "failed", "message": "Payment failed"])
              case .canceled:
                result(["status": "cancelled", "message": "User cancelled"])
              @unknown default:
                result(["status": "error", "message": "Unknown payment status"])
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
    applePayMerchantId: String = "merchant.com.friday.sa.user.mobile",
    applePayCompanyName: String? = "Friday",
    completion: @escaping (DhamenSDKResult) -> Void
  ) {
    let scheme = "sa.elm.dhamen.payment"

    guard let configuration = try? PaymentConfiguration(
      scheme: scheme,
      // environment: .qa, // --- Dhamen SDK QA / Demo / Staging Environment ---
      environment: .production, // --- Dhamen SDK Production / Live Environment Active ---
      primaryColorHex: "#2D286E"
    ) else {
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
      applePayMerchantId: applePayMerchantId,
      applePayCompanyName: applePayCompanyName,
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
  let applePayMerchantId: String
  let applePayCompanyName: String?
  let scheme: String
  let completion: (DhamenSDKResult) -> Void
  
  @State private var hasStarted = false
  @State private var wasPresented = false
  @State private var sdkResult: DhamenSDKResult? = nil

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
          var selectedMethod: SelectedPaymentMethod? = nil
          if let pm = paymentMethod?.lowercased(), !pm.isEmpty {
            if pm == "apple_pay" || pm == "applepay" {
              selectedMethod = .applePay
            } else if pm == "card" {
              selectedMethod = .card
            }
          }
          print("🚀 [Dhamen iOS] Starting SDK with selectedMethod: \(String(describing: selectedMethod))")
          await model.start(
            paymentID: checkoutId,
            paymentMethod: selectedMethod,
            applePayMerchantID: applePayMerchantId,
            applePayCompanyName: applePayCompanyName,
            preferredNetworks: [.mada, .visa, .mastercard]
          )
        }
      }
    }
    .dhamenSDK(model: model, completion: { result in
      print("💠 [Dhamen] .dhamenSDK modifier callback: \(result)")
      sdkResult = result
      if case .success = result {
        completion(result)
      }
    })
    .dhamenSDKHandleAsyncPayment(scheme: scheme)
    .onChange(of: model.dhamenSDKPresentationState) { state in
      print("💠 [Dhamen] Presentation state changed to: \(state)")
      if state == .presented {
        wasPresented = true
      } else if wasPresented && state == .notPresented {
        print("💠 [Dhamen] SDK Sheet closed by user -> Calling completion with: \(String(describing: sdkResult))")
        completion(sdkResult ?? .canceled)
      }
    }
  }
}
