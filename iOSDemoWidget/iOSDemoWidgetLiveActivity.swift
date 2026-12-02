//
//  iOSDemoWidgetLiveActivity.swift
//  iOSDemoWidget
//
//  Created by TIEN DO on 1/12/26.
//

import ActivityKit
import WidgetKit
import SwiftUI

struct iOSDemoWidgetAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        // Dynamic stateful properties about your activity go here!
        var emoji: String
    }

    // Fixed non-changing properties about your activity go here!
    var name: String
}

struct iOSDemoWidgetLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: iOSDemoWidgetAttributes.self) { context in
            // Lock screen/banner UI goes here
            VStack {
                Text("Hello \(context.state.emoji)")
            }
            .activityBackgroundTint(Color.cyan)
            .activitySystemActionForegroundColor(Color.black)

        } dynamicIsland: { context in
            DynamicIsland {
                // Expanded UI goes here.  Compose the expanded UI through
                // various regions, like leading/trailing/center/bottom
                DynamicIslandExpandedRegion(.leading) {
                    Text("Leading")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("Trailing")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("Bottom \(context.state.emoji)")
                    // more content
                }
            } compactLeading: {
                Text("L")
            } compactTrailing: {
                Text("T \(context.state.emoji)")
            } minimal: {
                Text(context.state.emoji)
            }
            .widgetURL(URL(string: "http://www.apple.com"))
            .keylineTint(Color.red)
        }
    }
}

extension iOSDemoWidgetAttributes {
    fileprivate static var preview: iOSDemoWidgetAttributes {
        iOSDemoWidgetAttributes(name: "World")
    }
}

extension iOSDemoWidgetAttributes.ContentState {
    fileprivate static var smiley: iOSDemoWidgetAttributes.ContentState {
        iOSDemoWidgetAttributes.ContentState(emoji: "😀")
     }
     
     fileprivate static var starEyes: iOSDemoWidgetAttributes.ContentState {
         iOSDemoWidgetAttributes.ContentState(emoji: "🤩")
     }
}

#Preview("Notification", as: .content, using: iOSDemoWidgetAttributes.preview) {
   iOSDemoWidgetLiveActivity()
} contentStates: {
    iOSDemoWidgetAttributes.ContentState.smiley
    iOSDemoWidgetAttributes.ContentState.starEyes
}
