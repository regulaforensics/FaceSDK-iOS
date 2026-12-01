//
//  PassiveLivenessWithBlink.swift
//  BasicSample
//
//  Created by Dmitry Evglevsky on 22.09.2026.
//  Copyright © 2026 Regula. All rights reserved.
//

import FaceSDK

final class PassiveLivenessWithBlinkItem: CatalogItem {
    override init() {
        super.init()
        
        title = "Liveness - Passive with Blink"
        itemDescription = "Detects if a person on camera is alive"
        category = .basic
    }
    
    override func onItemSelected(from viewController: UIViewController) {
        let configuration = LivenessConfiguration {
            $0.livenessType = .passiveWithBlink
        }
        
        FaceSDK.service.startLiveness(
            from: viewController,
            animated: true,
            configuration: configuration,
            onLiveness: { [weak self, weak viewController] response in
                guard let self = self, let viewController = viewController else { return }
                self.showLivenessResult(response, from: viewController)
            },
            completion: nil
        )
    }
}
