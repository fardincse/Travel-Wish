import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_wish/Common_Widget/text_from_filed.dart';
import 'package:travel_wish/Model/model.dart';
import 'package:travel_wish/Provider/DetailsProvider/details_provider.dart';
import 'filter_button.dart';
import 'package:provider/provider.dart';
import 'package:travel_wish/App_UI/Descreption/descreption.dart';

class Expolre extends StatelessWidget {
  final TextEditingController _searchController = TextEditingController();

  final List<String> filterButton = [
    'All',
    'Beach',
    'Mountain',
    'City',
    'History',
  ];

  final List<DataModel> images = [
    DataModel(
      imagePath: 'assets/images/image1.png',
      place: 'Lake Beratan, Bali',
      country: 'Indonesia',
    ),
    DataModel(
      imagePath: 'assets/images/image2.png',
      place: 'sydeny',
      country: 'Austrelia',
    ),
    DataModel(
      imagePath: 'assets/images/image3.png',
      place: 'Andes Mountains',
      country: 'Peru',
    ),
    DataModel(
      imagePath: 'assets/images/image4.png',
      place: 'Paris',
      country: 'France',
    ),
    DataModel(
      imagePath: 'assets/images/image5.png',
      place: 'Barcelona',
      country: 'Spain',
    ),
    DataModel(
      imagePath: 'assets/images/image6.png',
      place: 'Bali, Karangasem Regency',
      country: 'Indonesia',
    ),
    DataModel(
      imagePath: 'assets/images/image14.png',
      place: 'France',
      country: 'France',
    ),
    DataModel(
      imagePath: 'assets/images/image8.png',
      place: 'Rome',
      country: 'Italy',
    ),
    DataModel(
      imagePath: 'assets/images/image9.png',
      place: 'Kyoto',
      country: 'Japan',
    ),
    DataModel(
      imagePath: 'assets/images/image10.png',
      place: 'sydeny',
      country: 'Austrelia',
    ),
    DataModel(
      imagePath: 'assets/images/image11.png',
      place: 'Barcelona',
      country: 'Spain',
    ),
    DataModel(
      imagePath: 'assets/images/image12.png',
      place: 'Rome',
      country: 'Italy',
    ),
  ];
  Expolre({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 15.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20.h),
            TextInputFiled(
              controller: _searchController,
              inputFormatters: [],
              hintText: 'Search heare',
              keyBoardType: TextInputType.text,
              prefixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Icons.search, color: Colors.grey, size: 25.sp),
              ),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.cancel_outlined,
                  color: Colors.grey,
                  size: 25.sp,
                ),
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 35.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: filterButton.length,
                itemBuilder: (context, index) {
                  final button = filterButton[index];
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 6.w),
                    child: FilterButton(buttonName: button, onPressed: () {}),
                  );
                },
              ),
            ),
            SizedBox(height: 20.h),
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10.w,
                mainAxisSpacing: 10.w,
                childAspectRatio: 1 / 1.5,
              ),
              shrinkWrap: true,
              primary: false,
              itemCount: images.length,
              itemBuilder: (context, index) {
                final item = images[index];
                return GestureDetector(
                  onTap: () {
                    context.read<TravelProvider>().addDetails(item);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Descreption()),
                    );
                  },
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      image: DecorationImage(
                        image: AssetImage(item.imagePath),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
