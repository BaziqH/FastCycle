//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

import UIKit

@IBDesignable
class FadedImageView: UIImageView {

    // MARK: - Inspectable Properties
    @IBInspectable var fadeLength: CGFloat = 30 {
        didSet { updateMask() }
    }

    @IBInspectable var fadeTop: Bool = true {
        didSet { updateMask() }
    }

    @IBInspectable var fadeBottom: Bool = true {
        didSet { updateMask() }
    }

    @IBInspectable var fadeLeft: Bool = false {
        didSet { updateMask() }
    }

    @IBInspectable var fadeRight: Bool = false {
        didSet { updateMask() }
    }

    // New Properties for Custom Colors & Modes
    @IBInspectable var useColoredOverlay: Bool = false {
        didSet { updateMask() }
    }

    @IBInspectable var overlayColor: UIColor = .black {
        didSet { updateMask() }
    }

    private let gradientLayer = CAGradientLayer()

    override func layoutSubviews() {
        super.layoutSubviews()
        updateMask()
    }

    private func updateMask() {
        // Clean up previous states completely
        self.layer.mask = nil
        gradientLayer.removeFromSuperlayer()
        
        gradientLayer.frame = bounds
        
        let vertical = (fadeTop || fadeBottom)
        gradientLayer.startPoint = vertical ? CGPoint(x: 0.5, y: 0) : CGPoint(x: 0, y: 0.5)
        gradientLayer.endPoint = vertical ? CGPoint(x: 0.5, y: 1) : CGPoint(x: 1, y: 0.5)
        
        let length = vertical ? bounds.height : bounds.width
        guard length > 0 else { return }
        
        let edgePercent = NSNumber(value: Float(fadeLength / length))
        let oppositeEdgePercent = NSNumber(value: Float(1.0 - (fadeLength / length)))

        // Configure colors based on the mode
        let solidColor = useColoredOverlay ? overlayColor.cgColor : UIColor.black.cgColor
        let transparentColor = UIColor.clear.cgColor

        var colors: [CGColor] = []
        var locations: [NSNumber] = []

        // Start Edge
        if (vertical && fadeTop) || (!vertical && fadeLeft) {
            colors.append(useColoredOverlay ? solidColor : transparentColor)
            locations.append(0.0)
            colors.append(useColoredOverlay ? transparentColor : solidColor)
            locations.append(edgePercent)
        } else {
            colors.append(useColoredOverlay ? transparentColor : solidColor)
            locations.append(0.0)
        }

        // End Edge
        if (vertical && fadeBottom) || (!vertical && fadeRight) {
            colors.append(useColoredOverlay ? transparentColor : solidColor)
            locations.append(oppositeEdgePercent)
            colors.append(useColoredOverlay ? solidColor : transparentColor)
            locations.append(1.0)
        } else {
            colors.append(useColoredOverlay ? transparentColor : solidColor)
            locations.append(1.0)
        }

        gradientLayer.colors = colors
        gradientLayer.locations = locations
        
        // Apply the layer depending on selection
        if useColoredOverlay {
            self.layer.addSublayer(gradientLayer)
        } else {
            self.layer.mask = gradientLayer
        }
    }
}
