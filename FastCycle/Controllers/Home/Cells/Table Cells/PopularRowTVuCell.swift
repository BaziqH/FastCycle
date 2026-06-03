//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class PopularRowTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var popularCollectionView: UICollectionView!
    
    //MARK: - VARIABLES
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        registerNibs()
        // Initialization code
    }
    
    //MARK: - Auto height function
    override func systemLayoutSizeFitting(_ targetSize: CGSize, withHorizontalFittingPriority horizontalFittingPriority: UILayoutPriority, verticalFittingPriority: UILayoutPriority) -> CGSize {
        self.contentView.frame = self.bounds
        self.layoutIfNeeded()
        var size = self.popularCollectionView.contentSize
        size.height += 86
        return size
    }
}
//MARK: - COLLECTION VIEW
extension PopularRowTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        4
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadPopularItemCVuCell(indexPath)
    }
    
    
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension PopularRowTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: collectionView.frame.width/2 - 5, height: 170)
    }
}
//MARK: - LOAD CELLS
extension PopularRowTVuCell{
    func loadPopularItemCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = popularCollectionView.dequeueReusableCell(withReuseIdentifier: "PopularItemCVuCell", for: indexPath) as? PopularItemCVuCell else { return PopularItemCVuCell() }
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension PopularRowTVuCell{
    func setupCollectionView(){
        popularCollectionView.delegate = self
        popularCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let popularNib = UINib(nibName: "PopularItemCVuCell", bundle: nil)
        popularCollectionView.register(popularNib, forCellWithReuseIdentifier: "PopularItemCVuCell")
    }
}
