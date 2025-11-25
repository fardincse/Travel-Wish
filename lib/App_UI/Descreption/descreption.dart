import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:travel_wish/Common_Widget/snakbar.dart';
import 'package:travel_wish/Provider/DetailsProvider/details_provider.dart';
import 'package:travel_wish/Provider/WishlistProvider/wishlist_provider.dart';

class Descreption extends StatelessWidget {
  final List<Map<String, String>> highlight = [
    {
      'image': 'assets/images/image4.png',
      'location': 'Rice Terraces',
    },
    {
      'image': 'assets/images/image13.png',
      'location': 'Monkey Forest',
    },
    {
      'image': 'assets/images/image15.png',
      'location': 'Ubud Art Market',
    },
  ];

  Descreption({super.key});

  @override
  Widget build(BuildContext context) {
    final travel = context.read<TravelProvider>();
    final wishlist = context.watch<WishlistProvider>(); 
    final inWishList = wishlist.inWishList(travel.trablePlace!);
    return Scaffold(
      backgroundColor: Color(0xFF121C21),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 320.h,
              width: 390.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(travel.trablePlace!.imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(
                          Icons.arrow_back,
                          size: 30.sp,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          wishlist.toggleWishList(travel.trablePlace!);
                          inWishList ? showSnackBarMessenger(context, 'Remove from wishlist') : showSnackBarMessenger(context, 'Sucessfully added to wishlist');
                        },
                        icon: Icon(
                          inWishList ? 
                          Icons.favorite : Icons.favorite_border,
                          color: Colors.white,
                          size: 30.sp,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    travel.trablePlace!.country,
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(
                    height: 150,
                    child: Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: '${travel.trablePlace!.place}\n',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Color(0xFF91ADC9),
                                  ),
                                ),
                                TextSpan(
                                  text: '${travel.trablePlace!.country}\n',
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      'Ubud, a town in Bali, is known as a center for traditional crafts and dance. The surrounding rainforest and terraced rice paddies, dotted with Hindu temples and shrines, are among Bali\'s most famous landscapes.',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Color(0xFF91ADC9),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 5.w),
                        Expanded(
                          flex: 1,
                          child: Container(
                            height: double.infinity,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15.r),
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/image12.png',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Highlight',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20.h),
                ],
              ),
            ),
            SizedBox(
              height: 210.h,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: highlight.length,
                itemBuilder: (context, index) {
                  final item = highlight[index];
                  return Container(
                    height: 210.h,
                    width: 160.w,
                    padding: EdgeInsets.symmetric(horizontal: 5.w),
                    child: Column(
                      children: [
                        Container(
                          height: 160.h,
                          width: 160.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            image: DecorationImage(
                              image: AssetImage(item['image']!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          item['location']!,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 30.h),
          ],
        ),
      ),
    );
  }
}
