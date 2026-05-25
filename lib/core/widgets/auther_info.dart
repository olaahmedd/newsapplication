import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../feature/explor/data/model/articles_model.dart';
import '../helper/data_format.dart';
import '../utils/app_colors.dart';
import '../utils/app_style.dart';

class AuthorInfo extends StatelessWidget {
  const AuthorInfo({super.key, this.articales});
  final ArticlesModel? articales;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 12.r,
          backgroundImage: NetworkImage(
            articales?.urlToImage ??
                'https://www.shorouknews.com/uploadedimages/Sections/ART/original/130877400000000.jpg',
          ),
        ),
        SizedBox(width: 4.w),

        Expanded(
          child: Row(
            children: [
              Expanded(
                child: Text(
                  articales?.author ?? 'John Doe',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.regular12.copyWith(
                    color: AppColors.graniteGray,
                  ),
                ),
              ),
              SizedBox(width: 6.w),
              Text(
                dateformat(articales?.publishedAt ?? '2024-01-20T12:34:56Z'),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppStyle.regular12.copyWith(
                  color: AppColors.graniteGray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}