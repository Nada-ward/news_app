import 'package:flutter/material.dart';
import 'package:news_app/ui/home/category_details/news/news_widget.dart';
import 'package:news_app/ui/home/source/source_name.dart';
import 'package:news_app/utils/app_colors.dart';

import '../../../model/SourceResponse.dart';

class SourceTabWidget extends StatefulWidget {
  List<Source>sourcesList;

   SourceTabWidget({
     super.key,required this.sourcesList});

  @override
  State<SourceTabWidget> createState() => _SourceTabWidgetState();
}

class _SourceTabWidgetState extends State<SourceTabWidget> {
  int selectedIndex=0;

  @override
  Widget build(BuildContext context) {
    return  DefaultTabController(
        length: widget.sourcesList.length,
        child: Column(
          children: [
            TabBar(
                onTap: (index) {
                  setState(() {
                    selectedIndex=index;
                  });
                },
                tabAlignment: TabAlignment.start,
                dividerColor: AppColors.transparentColor,
                indicatorColor: Theme.of(context).cardColor,
                padding: EdgeInsets.zero,
                isScrollable: true,
                tabs:  widget.sourcesList.map((source) {
                  return SourceName(source: source,
                      isSelected:  selectedIndex==widget.sourcesList.indexOf(source));
                },).toList()),
            Expanded(child: NewsWidget(source:widget.sourcesList[selectedIndex]))
          ],
        ));
  }
}
