//
//  BookingTableViewCell.swift
//  Meetdoc
//
//  Created by Hitasoft on 25/10/20.
//  Copyright © 2020 BTMani. All rights reserved.
//

import UIKit

protocol bookingDelegate  {
    func bookingAct(_ selectedTime: BookingSlotSubModel)
}
class BookingTableViewCell: UITableViewCell {

    @IBOutlet weak var collectionView: UICollectionView!
    var selectedSlot: BookingSlotSubModel?
    var delegate: bookingDelegate?
    var slotArray = [BookingSlotSubModel]()
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.configUI()
        // Initialization code
    }
    func configUI() {
        self.collectionView.delegate = self
        self.collectionView.dataSource = self
        self.collectionView.register(UINib(nibName: "BookingTimeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BookingTimeCollectionViewCell")
    }
    func loadData(_ index: BookingSlotSubModel?, slots: [BookingSlotSubModel]) {
        self.selectedSlot = index
        self.slotArray = slots
        self.collectionView.reloadData()
        DispatchQueue.main.async {
            self.collectionView.reloadData()
        }
    }
    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    override func layoutIfNeeded() {
        super.layoutIfNeeded()
    }
}
extension BookingTableViewCell: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.slotArray.count
    }
    override func systemLayoutSizeFitting(_ targetSize: CGSize, withHorizontalFittingPriority horizontalFittingPriority: UILayoutPriority, verticalFittingPriority: UILayoutPriority) -> CGSize {
        self.layoutIfNeeded()
        let contentSize = self.collectionView.collectionViewLayout.collectionViewContentSize
        if self.slotArray.count > 0 {
            if contentSize.height > 35 {
                return CGSize(width: contentSize.width, height: contentSize.height+20) // 20 is the margin of the collectinview with top and bottom
            }
            else {
                return CGSize(width: contentSize.width, height: 55) // 20 is the margin of the collectinview with top and bottom
            }
        }
        else {
            return CGSize(width: contentSize.width, height: 0) // 20 is the margin of the collectinview with top and bottom
        }
 // 20 is the margin of the collectinview with top and bottom
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BookingTimeCollectionViewCell", for: indexPath) as! BookingTimeCollectionViewCell
        if self.slotArray.count > indexPath.row {
            cell.timeLabel.text = self.slotArray[indexPath.row].startTime
            cell.timeLabel.textColor = UIColor(named: "AppColor")
            cell.timeLabel.backgroundColor = UIColor(named: "appbg")

            if let slotVal = self.selectedSlot  {
                if (slotVal.startTime ?? "") == (self.slotArray[indexPath.row].startTime ?? "") {
                    cell.timeLabel.backgroundColor = UIColor(named: "AppColor")
                    cell.timeLabel.textColor = UIColor(named: "White")
                }
            }
        }
        return cell
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if self.slotArray.count > 0 {
            return CGSize(width: (self.collectionView.frame.width-15)/4, height: 35)
        }
        else {
            return CGSize(width: (self.collectionView.frame.width-15)/4, height: 0)
        }
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        self.selectedSlot = self.slotArray[indexPath.row]
        if let slot = self.selectedSlot {
            self.delegate?.bookingAct(slot)
        }
    }
}
