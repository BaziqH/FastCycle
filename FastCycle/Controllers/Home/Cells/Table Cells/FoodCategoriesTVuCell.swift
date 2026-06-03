//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class FoodCategoriesTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var categoryBanner: UIImageView!
    @IBOutlet weak var itemsCollectionView: UICollectionView!
    //MARK: - VARIABLES
    var selectedItem: (()->Void)?
    var itemsArray: [FoodItem] = []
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
        var size = self.itemsCollectionView.contentSize
        size.height += 114
        return size
    }
    override func prepareForReuse() {
        super.prepareForReuse()
        categoryBanner.image = nil
        itemsArray = []
    }
    //MARK: - CONFIGURE
    func configure(model: FoodCategories){
        categoryBanner.image = UIImage(named: model.categoryImage)
        itemsArray = model.foodItem
        itemsCollectionView.reloadData()
    }
}
//MARK: - COLLECTION VIEW
extension FoodCategoriesTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return itemsArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadFoodItemCVuCell(indexPath)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        selectedItem?()
    }
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension FoodCategoriesTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        CGSize(width: collectionView.frame.width/2 - 5, height: 310)
    }
}
//MARK: - LOAD CELLS
extension FoodCategoriesTVuCell{
    func loadFoodItemCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = itemsCollectionView.dequeueReusableCell(withReuseIdentifier: "FoodItemCVuCell", for: indexPath) as? FoodItemCVuCell else { return FoodItemCVuCell() }
        cell.configure(model: itemsArray[indexPath.row])
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension FoodCategoriesTVuCell{
    func setupCollectionView(){
        itemsCollectionView.delegate = self
        itemsCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let foodItemNib = UINib(nibName: "FoodItemCVuCell", bundle: nil)
        itemsCollectionView.register(foodItemNib, forCellWithReuseIdentifier: "FoodItemCVuCell")
    }
}

