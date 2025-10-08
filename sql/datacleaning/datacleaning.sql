Select * from portfolioproject..NashVilleHousing;

--date format
Select saledateconv,cast(saledate as date) as date from portfolioproject..NashVilleHousing;

Alter Table portfolioproject..NashvilleHousing
add saledateconv DATE;
Update portfolioproject..nashvillehousing
SET saledateconv=cast(saledate as Date);

--populate property address

SELECT * from portfolioproject..Nashvillehousing
--Where propertyaddress is Null
Order by ParcelID;

Select a.uniqueid,a.parcelid,a.propertyaddress,b.uniqueid,b.parcelid,b.propertyaddress,ISNULL(a.propertyaddress,b.propertyaddress)
from portfolioproject..Nashvillehousing a
join portfolioproject..Nashvillehousing b
on a.parcelid=b.parcelid and a.uniqueid<>b.uniqueid
--where a.propertyaddress is null;

Update a
Set a.propertyaddress=ISNULL(a.propertyaddress,b.propertyaddress)
from portfolioproject..Nashvillehousing a
join portfolioproject..Nashvillehousing b
on a.parcelid=b.parcelid and a.uniqueid<>b.uniqueid
where a.propertyaddress is null;

--separating the address column

Select propertyaddress,address,city from portfolioproject..NashvilleHousing;

Select propertyaddress,
Substring(propertyaddress,1,charindex(',',propertyaddress)-1) as address ,
Substring(propertyaddress,charindex(',',propertyaddress)+2,Len(propertyaddress)) as city 
from portfolioproject..NashvilleHousing;

Alter table portfolioproject..Nashvillehousing
add address nvarchar(255),
city nvarchar(255);

Update portfolioproject..NashvilleHousing
Set address=Substring(propertyaddress,1,charindex(',',propertyaddress)-1),
city=Substring(propertyaddress,charindex(',',propertyaddress)+2,Len(propertyaddress)); 

SELECT owneraddress,
Parsename(replace(owneraddress,', ','.'),3),
Parsename(replace(owneraddress,', ','.'),2),
Parsename(replace(owneraddress,', ','.'),1)
From portfolioproject..NashvilleHousing;

Alter table portfolioproject..Nashvillehousing
add owneraddress nvarchar(255),
ownercity nvarchar(255),
ownerstate nvarchar(255);

Update portfolioproject..NashvilleHousing
Set owneraddress=Parsename(replace(owneraddress,', ','.'),3),
ownercity=Substring(propertyaddress,charindex(',',propertyaddress)+2,Len(propertyaddress)); 

--change y and n for yes or no in SoldASVacant

Select DISTINCT(SoldAsVacant) from portfolioproject..NashVilleHousing;

Update portfolioproject..NashVilleHousing
Set SoldAsVacant='No' Where SoldAsVacant='N';
Update portfolioproject..NashVilleHousing
Set SoldAsVacant='Yes' Where SoldAsVacant='Y';

--remove unused columns
Alter Table portfolioproject..NashVilleHousing
Drop column propertyaddress,saledate,owneraddress,taxdistrict
;