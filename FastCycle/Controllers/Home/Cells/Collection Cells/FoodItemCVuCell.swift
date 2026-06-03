//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class FoodItemCVuCell: UICollectionViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var itemImage: UIImageView!
    @IBOutlet weak var itemDesc: UILabel!
    @IBOutlet weak var itemName: UILabel!
    @IBOutlet weak var itemPrice: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
//    override func prepareForReuse() {
//        super.prepareForReuse()
//        itemImage.image = nil
//        itemName.text = nil
//        itemDesc.text = nil
//        itemPrice.text = nil
//    }
    
    //MARK: - CONFIGURE
    func configure(model: FoodItem){
        itemImage.image = UIImage(named: model.itemImage)
        itemName.text = model.itemName
        itemDesc.text = model.itemDesc
        itemPrice.text = model.itemPrice
    }
}
