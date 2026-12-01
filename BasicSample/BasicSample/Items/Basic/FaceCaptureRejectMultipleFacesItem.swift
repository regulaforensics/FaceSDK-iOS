//
//  FaceCaptureRejectMultipleFacesItem.swift
//  BasicSample
//
//  Created by Dmitry Evglevsky on 23.10.2026.
//  Copyright © 2026 Regula. All rights reserved.
//

import FaceSDK

final class FaceCaptureRejectMultipleFacesItem: CatalogItem {
    override init() {
        super.init()

        title = "Face Capture (Single Person)"
        itemDescription = "Reject multiple faces in the captured image"
        category = .basic
    }

    override func onItemSelected(from viewController: UIViewController) {
        let configuration = FaceCaptureConfiguration {
            $0.rejectMultipleFaces = true
        }
        FaceSDK.service.presentFaceCaptureViewController(
            from: viewController,
            animated: true,
            configuration: configuration,
            onCapture: { [weak self, weak viewController] response in
                guard let self = self, let viewController = viewController else { return }
                self.showFaceCaptureResult(response, from: viewController)
            },
            completion: nil)
  }
}
