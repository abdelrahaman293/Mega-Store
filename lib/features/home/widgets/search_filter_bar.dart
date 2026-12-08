import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_text_form_field.dart';

class SearchFilterBar extends StatelessWidget {
  const SearchFilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return  Row(
      children: [
        Expanded(
          child: AppTextFormField(
            hintText: 'Search for clothes...',
            prefixIcon: const Icon(CupertinoIcons.search),
            fillColor: Colors.white,
          ),
        ),
        SizedBox(width: 8,),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
              borderRadius: .circular(10),
              color: AppColors.primaryBlue
          ),
          child: Icon(CupertinoIcons.slider_horizontal_3,color: Colors.white,),
        )
      ],
    );
  }
}
