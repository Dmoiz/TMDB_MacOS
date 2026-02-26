//
//  Appdelegate.swift
//  TMDB_MacOS_Diego Moreno
//
//  Created by Diego Moreno on 25/2/26.
//

import AppKit
import SwiftUI

class MenuBarDelegate: NSObject {
    var statusItem: NSStatusItem?
    var popover = NSPopover()
    
    override init() {
        super.init()
        
        // 1. Crear el item en la barra
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        
        if let button = statusItem?.button {
            button.image = NSImage(systemSymbolName: "film", accessibilityDescription: "Películas")
            button.action = #selector(togglePopover)
            button.target = self
        }
        
        // 2. Configurar el Popover con TU vista
        popover.contentSize = NSSize(width: 320, height: 450)
        popover.behavior = .transient
        // Añade esto para asegurarte de que SwiftUI respete el tamaño
        popover.contentViewController = NSHostingController(rootView: HomeView(vm: .init()).frame(width: 320, height: 450))
    }
    
    @objc func togglePopover() {
        if let button = statusItem?.button {
            if popover.isShown {
                popover.performClose(nil)
            } else {
                popover.show(relativeTo: button.bounds, of: button, preferredEdge: NSRectEdge.minY)
                // Esto hace que la ventana sea la "principal" al abrirse
                popover.contentViewController?.view.window?.makeKey()
            }
        }
    }
}
