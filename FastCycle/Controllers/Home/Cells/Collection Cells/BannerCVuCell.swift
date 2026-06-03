//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class BannerCVuCell: UICollectionViewCell {

    @IBOutlet weak var bannerImage: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        bannerImage.image = nil
    }
    
    //MARK: - CONFIGURE
    func configure(with image: String){
        bannerImage.image = UIImage(named: image)
    }
}
