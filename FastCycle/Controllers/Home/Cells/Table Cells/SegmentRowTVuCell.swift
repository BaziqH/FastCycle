//
/********** Developed by Drudots Technology **********/
/******** https://www.drudotstech.com **********/
//

class SegmentRowTVuCell: UITableViewCell {
//MARK: - OUTLETS
    @IBOutlet weak var segmentCollectionView: UICollectionView!
    
    //MARK: - VARIABLES
    var filterOptions: [String] = []
    override func awakeFromNib() {
        super.awakeFromNib()
        loadData()
        setupCollectionView()
        registerNibs()
        // Initialization code
    }
}
//MARK: - COLLECTION VIEW
extension SegmentRowTVuCell: UICollectionViewDelegate, UICollectionViewDataSource{
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        filterOptions.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        loadSegmentCVuCell(indexPath)
    }
    
    
}
//MARK: - COLLECTION VIEW FLOWLAYOUT
extension SegmentRowTVuCell: UICollectionViewDelegateFlowLayout{
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        let text = filterOptions[indexPath.row]
        let font = UIFont(name: "MuktaMahee-Bold", size: 16.0) ?? UIFont.systemFont(ofSize: 16.0, weight: .bold)
        
        let attributes = [NSAttributedString.Key.font: font]
        let size = (text as NSString).size(withAttributes: attributes)

        let width = ceil(size.width) + 30
        let height = ceil(size.height) + 10
        return CGSize(width: width, height: height)
    }
}
//MARK: - LOAD CELLS
extension SegmentRowTVuCell{
    func loadSegmentCVuCell(_ indexPath: IndexPath)-> UICollectionViewCell{
        guard let cell = segmentCollectionView.dequeueReusableCell(withReuseIdentifier: "SegmentCVuCell", for: indexPath) as? SegmentCVuCell else { return SegmentCVuCell() }
        cell.segmentLabel.text = filterOptions[indexPath.row]
        return cell
    }
}
//MARK: - SETUP COLLECTION VIEW
extension SegmentRowTVuCell{
    func setupCollectionView(){
        segmentCollectionView.delegate = self
        segmentCollectionView.dataSource = self
    }
    
    func registerNibs(){
        let segmentNib = UINib(nibName: "SegmentCVuCell", bundle: nil)
        segmentCollectionView.register(segmentNib, forCellWithReuseIdentifier: "SegmentCVuCell")
    }
}
//MARK: - LOAD DATA
extension SegmentRowTVuCell{
    func loadData(){
       filterOptions = [
            "Psl Deals",
            "Super Saver Deals",
            "Classics",
            "Grap The Wrap",
            "Share The Goodness",
            "Mighty Combos",
            "Family Combos",
            "Gourmet Fries",
            "Kiddy Meals",
            "Beverages"
        ]
    }
}
