//
//  With.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import Foundation

@discardableResult
public func with<T>(_ value: T,
                    _ builder: (T) -> Void) -> T {
    
    builder(value)
    
    return value
}
