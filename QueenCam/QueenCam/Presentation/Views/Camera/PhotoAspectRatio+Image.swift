//
//  PhotoAspectRatio+Image.swift
//  QueenCam
//
//  Created by seungchan on 12/2/26.
//

import SwiftUI

extension PhotoAspectRatio {
  var imageResource: ImageResource {
    switch self {
    case .ratio1x1: .ratioSquare
    case .ratio4x3: .ratioStandard
    case .ratio16x9: .ratioWide
    }
  }
}
