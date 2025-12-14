//
//  SwiftUIViewHasUIRepresentable.swift
//  uikit-swiftui-millefeuille
//
//  Created by Sakaguchi Yutaro on 2025/12/14.
//

import SwiftUI
import UIKit

struct SwiftUIViewHasUIRepresentable: View {
    
    weak var parent: UIViewController?
    
    var body: some View {
        VStack {
            Text("3. SwiftUI has UIKit View inside")
            SomeUIViewHasSwiftUIViewRepresentable(parent: parent)
        }
        .frame(width: 260, height: 120)
        .background(Color.yellow)
    }
}

struct SomeUIViewHasSwiftUIViewRepresentable: UIViewRepresentable {
    
    weak var parent: UIViewController?
    
    func makeUIView(context: Context) -> SomeUIViewHasSwiftUIView {
        SomeUIViewHasSwiftUIView(parent: parent)
    }
    
    func updateUIView(_ uiView: SomeUIViewHasSwiftUIView, context: Context) {}
}



#Preview {
    SwiftUIViewHasUIRepresentable()
}
