//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//
    

import UIKit

@IBDesignable
class TouchPassView: UIView {

    override func hitTest(_ point: CGPoint, with event: UIEvent?) -> UIView? {
    let hitView = super.hitTest(point, with: event)

        // If a button inside ANY nested designable view is hit → allow it
        if hitView is UIButton {
            return hitView
        }

        // Otherwise → let touches pass through to table view
        return nil
    }

}
