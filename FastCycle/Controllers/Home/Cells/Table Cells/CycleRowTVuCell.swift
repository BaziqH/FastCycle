//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class CycleRowTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var imageCollectionView: UICollectionView!
    @IBOutlet weak var detailCollectionView: UICollectionView!
    //MARK: - VARIABLES
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupCollectionView()
        registerNibs()
        // Initialization code
        
        if let layout = imageCollectionView.collectionViewLayout as? UICollectionViewFlowLayout {
            layout.estimatedItemSize = UICollectionViewFlowLayout.automaticSize
        }
    }
    //MARK: - Auto height function
    override func systemLayoutSizeFitting(_ targetSize: CGSize, withHorizontalFittingPriority horizontalFittingPriority: UILayoutPriority, verticalFittingPriority: UILayoutPriority) -> CGSize {
        self.contentView.frame = self.bounds
        self.layoutIfNeeded()
        var size = self.detailCollectionView.contentSize
        size.height += 140
        return size
    }
}
//MARK: - COLLECTION VIEW
extension CycleRowTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == imageCollectionView{
            return 10
        } else {
            return 30
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == imageCollectionView{
            return loadCycleImageCVuCell(indexPath)
        } else {
            return loadCycleInfoCVuCell(indexPath)
        }
    }
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension CycleRowTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == imageCollectionView{
            return CGSize(width: 100, height: collectionView.frame.height)
        } else {
            return CGSize(width: collectionView.frame.width/3 - 5, height: 20)
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        if collectionView == imageCollectionView{
            return 10
        } else {
            return 0
        }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        if collectionView == imageCollectionView{
            return 0
        } else {
            return 0
        }
    }
}
//MARK: - LOAD CELLS
extension CycleRowTVuCell{
    func loadCycleImageCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = imageCollectionView.dequeueReusableCell(withReuseIdentifier: "CycleImageCVuCell", for: indexPath) as? CycleImageCVuCell else { return CycleImageCVuCell() }
        return cell
    }
    func loadCycleInfoCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = detailCollectionView.dequeueReusableCell(withReuseIdentifier: "CycleInfoCVuCell", for: indexPath) as? CycleInfoCVuCell else { return CycleInfoCVuCell() }
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension CycleRowTVuCell{
    func setupCollectionView(){
        imageCollectionView.delegate = self
        imageCollectionView.dataSource = self
        
        detailCollectionView.delegate = self
        detailCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let cycleImageNib = UINib(nibName: "CycleImageCVuCell", bundle: nil)
        imageCollectionView.register(cycleImageNib, forCellWithReuseIdentifier: "CycleImageCVuCell")
        
        let cycleDetailNib = UINib(nibName: "CycleInfoCVuCell", bundle: nil)
        detailCollectionView.register(cycleDetailNib, forCellWithReuseIdentifier: "CycleInfoCVuCell")
    }
}

