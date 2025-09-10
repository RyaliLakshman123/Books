//
//  TransparentBlurView.swift
//  Books
//
//  Created by Sameer Nikhil on 14/06/25.
//

import SwiftUI

struct TransparentBlurView: UIViewRepresentable {
    func makeUIView(context: Context) -> CustomBlurView {
        return CustomBlurView(effect: .init(style: .systemUltraThinMaterial))
    }
    
    func updateUIView(_ uiView: CustomBlurView, context: Context) {
        
    }
}

 class CustomBlurView: UIVisualEffectView {
     init(effect: UIBlurEffect ) {
        super.init(effect: effect)
        
        setup()
    }
    
    func setup() {
        removeAllFilters()
        
        // registering trait changes
        registerForTraitChanges([UITraitUserInterfaceStyle.self]) { (self: Self, _) in
            self.removeAllFilters()
        }
    }
    
    func removeAllFilters() {
        if let filterLayer = layer.sublayers?.first {
            filterLayer.filters = []
           
        }
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
