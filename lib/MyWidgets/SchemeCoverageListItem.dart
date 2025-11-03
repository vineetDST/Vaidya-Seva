import 'package:flutter/material.dart';

class ListItem extends StatefulWidget {
  String? listItems;
  String? headerTitle;
  int? index;

  ListItem(this.headerTitle, this.listItems, int index);

  @override
  State<StatefulWidget> createState() {
    return ListItemState();
  }
}

class ListItemState extends State<ListItem> {
  bool isExpand = false;

  final GlobalKey expansionTileKey = GlobalKey();
  double? previousOffset;
  final ScrollController _scrollController =
      ScrollController(initialScrollOffset: 50.0);

  List<String> specialitieslist = [
    "CARDIAC & CARDIOTHORACIC SURGERY",
    "CARDIOLOGY",
    "COCHLEAR IMPLANT SURGERY",
    "CRITICAL CARE",
    "DERMATOLOGY",
    "EDOCRINOLOGY",
    "ENT SURGERY",
    "EPIDEMIC DISEASE",
    "GASTROENTEROLOGY",
    "GENERAL MEDICINE",
    "GENERAL SURGERY",
    "GENITO URINARY SURGERIES",
    "GYNAECOLOGY AND OBSTETRICS SURGERY",
    "INFECTIOUS DISEASE",
    "MEDICAL ONCOLOGY",
    "NEPHROLOGY",
    "NEUROLOGY",
    "NEUROSURGERY",
    "OPTHALMOLOGY SURGERY",
    "ORGAN TRANSPLANTATION SURGERY",
    "ORTHOPEDIC SURGERY AND PROCEDURES",
    "PEDIATRIC SURGERIES",
    "PEDIATRICS",
    "PLASTIC SURGERY",
    "POLY TRAUMA",
    "PSYCHIATRY",
    "PULMONOLOGY",
    "RADIATION ONCOLOGY",
    "SURGICAL GASTRO ENTEROLOGY",
    "RHEUMATOLOGY",
    "SURGICAL ONCOLOGY"
  ];

  Container _buildBullet() {
    return Container(
      decoration: BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
          border: Border.all(width: 1, color: Colors.black54)),
      // color: Colors.black,
      height: MediaQuery.of(context).size.height * 0.008,
      width: MediaQuery.of(context).size.height * 0.008,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.0,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).size.height * 0.009,
        bottom: MediaQuery.of(context).size.height * 0.00,
        right: MediaQuery.of(context).size.height * 0.00,
        left: MediaQuery.of(context).size.height * 0.00,
      ),
    );
  }

  void _scrollToSelectedContent(
      bool isExpanded, double previousOffset, int index, GlobalKey myKey) {
    final keyContext = myKey.currentContext;

    if (keyContext != null) {
      // make sure that your widget is visible
      final box = keyContext.findRenderObject() as RenderBox;
      _scrollController.animateTo(
          isExpanded ? (box.size.height * index) : previousOffset,
          duration: Duration(milliseconds: 500),
          curve: Curves.linear);
    }
  }

  @override
  void initState() {
    super.initState();

    setState(() {
      isExpand = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // String listItem = this.widget.listItems;
    return Padding(
      padding: (isExpand)
          ? EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.012,
              right: MediaQuery.of(context).size.height * 0.012,
              bottom: MediaQuery.of(context).size.height * 0.012,
              top: MediaQuery.of(context).size.height * 0.0,
            )
          : EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.012,
              right: MediaQuery.of(context).size.height * 0.012,
              bottom: MediaQuery.of(context).size.height * 0.012,
              top: MediaQuery.of(context).size.height * 0.0,
            ),
      child: Container(
        decoration: BoxDecoration(
            color: (isExpand) ? Colors.white : Color(0xFFEFF7FF),
            borderRadius: (!isExpand)
                ? BorderRadius.all(
                    Radius.circular(MediaQuery.of(context).size.height * 0.008))
                : BorderRadius.all(Radius.circular(
                    MediaQuery.of(context).size.height * 0.008)),
            border: Border.all(
              color: Colors.blue,
            )),
        child: ExpansionTile(
          key: expansionTileKey,
          onExpansionChanged: (value) {
            setState(() {
              isExpand = value;
            });
          },
          title: Container(
              padding: (isExpand)
                  ? EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.005,
                      right: MediaQuery.of(context).size.height * 0.005,
                      bottom: MediaQuery.of(context).size.height * 0.005,
                      top: MediaQuery.of(context).size.height * 0.005,
                    )
                  : EdgeInsets.only(
                      left: MediaQuery.of(context).size.height * 0.005,
                      right: MediaQuery.of(context).size.height * 0.005,
                      bottom: MediaQuery.of(context).size.height * 0.005,
                      top: MediaQuery.of(context).size.height * 0.005,
                    ),

              // width: double.infinity,
              child: Text(
                this.widget.headerTitle ?? '',
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: (isExpand)
                        ? MediaQuery.of(context).size.height * 0.022
                        : MediaQuery.of(context).size.height * 0.022,
                    color: (isExpand) ? Color(0xFF2169B2) : Color(0xFF445063)),
              )),
          trailing: (isExpand)
              ? Icon(Icons.remove,
                  size: MediaQuery.of(context).size.height * 0.042,
                  color: Color(0xFF2169B2))
              : Icon(Icons.add,
                  size: MediaQuery.of(context).size.height * 0.042,
                  color: Color(0xFF445063)),
          children: [
            ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                scrollDirection: Axis.vertical,
                itemCount: specialitieslist.length,
                itemBuilder: (BuildContext context, int index) {
                  return

                      // Text(specialitieslist[index]);

                      Container(
                    padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.00,
                      bottom: MediaQuery.of(context).size.height * 0.00,
                      right: MediaQuery.of(context).size.height * 0.010,
                      left: MediaQuery.of(context).size.height * 0.03,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildBullet(),
                        Expanded(
                          child: Container(
                            padding: EdgeInsets.only(
                              top: MediaQuery.of(context).size.height * 0.00,
                              bottom: MediaQuery.of(context).size.height * 0.00,
                              right: MediaQuery.of(context).size.height * 0.00,
                              left: MediaQuery.of(context).size.height * 0.005,
                            ),
                            child: Text(
                              specialitieslist[index],
                              style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.020),
                              // textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                })
          ],
        ),
      ),
    );
  }
}
