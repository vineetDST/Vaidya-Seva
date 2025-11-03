import 'package:flutter/material.dart';

class ListItem extends StatefulWidget {
  String listItems;
  String headerTitle;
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
    "Hari Prasad Chaudhary",
    "Krishna Chaudhary",
    "John Cena",
    "Jonney Deep",
    "Clint Eastwood"
  ];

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

            /*if (value) previousOffset = _scrollController.offset;
            _scrollToSelectedContent(value, previousOffset, 0, expansionTileKey);*/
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
                this.widget.headerTitle,
                style: TextStyle(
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

          /* onExpansionChanged: (value) {
            setState(() {
              isExpand = value;
            });
          },*/

          children: [
            Container(
              padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.010,
                  right: MediaQuery.of(context).size.height * 0.010,
                  top: MediaQuery.of(context).size.height * 0.010,
                  bottom: MediaQuery.of(context).size.height * 0.010),
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: specialitieslist.length,
                itemBuilder: (BuildContext context, int index) {
                  return GestureDetector(
                    onTap: () {},
                    child: Container(
                      color: Color(0xFFD9D9D9),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(specialitieslist[index],
                              style: TextStyle(
                                  fontSize: MediaQuery.of(context).size.height *
                                      0.018,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                              textAlign: TextAlign.center),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
