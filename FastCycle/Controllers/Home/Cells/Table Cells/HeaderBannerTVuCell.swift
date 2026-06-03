//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class HeaderBannerTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var bannerCollectionView: UICollectionView!
    //MARK: - VARIABLES
    var imageArr = ["img_banner1", "img_banner2", "img_banner3"]
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        registerNibs()
        // Initialization code
    }
}
//MARK: - COLLECTION VIEW
extension HeaderBannerTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        imageArr.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadBannerCVuCell(indexPath)
    }
    
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension HeaderBannerTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
    }
}
//MARK: - LOAD CELLS
extension HeaderBannerTVuCell{
    func loadBannerCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = bannerCollectionView.dequeueReusableCell(withReuseIdentifier: "BannerCVuCell", for: indexPath) as? BannerCVuCell else { return BannerCVuCell() }
        cell.configure(with: imageArr[indexPath.row])
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension HeaderBannerTVuCell{
    func setupCollectionView(){
        bannerCollectionView.delegate = self
        bannerCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let bannerNib = UINib(nibName: "BannerCVuCell", bundle: nil)
        bannerCollectionView.register(bannerNib, forCellWithReuseIdentifier: "BannerCVuCell")
    }
}
