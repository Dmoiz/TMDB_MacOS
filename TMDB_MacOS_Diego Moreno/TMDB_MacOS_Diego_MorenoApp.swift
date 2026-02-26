//
//  TMDB_MacOS_Diego_MorenoApp.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import SwiftUI

@main
struct TMDB_MacOS_Diego_MorenoApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    var body: some Scene {
        Settings {
            EmptyView()
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate {
    var statusBar: MenuBarDelegate?
    
    func applicationDidFinishLaunching(_ notification: Notification) {
        statusBar = MenuBarDelegate()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            self.statusBar?.togglePopover()
        }
    }
}
