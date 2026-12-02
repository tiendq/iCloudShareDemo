//
//  iOSDemoWidgetBundle.swift
//  iOSDemoWidget
//
//  Created by TIEN DO on 1/12/26.
//

import WidgetKit
import SwiftUI

@main
struct iOSDemoWidgetBundle: WidgetBundle {
    var body: some Widget {
        iOSDemoWidget()
        iOSDemoWidgetControl()
        iOSDemoWidgetLiveActivity()
    }
}
