import 'package:flutter/material.dart';

class Dashboard extends StatefulWidget{
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return _DashboardState();
  }

}

class _DashboardState extends State<Dashboard>{

  Future<Null> getSharedPrefs() async {
//    SharedPreferences prefs = await SharedPreferences.getInstance();
    /*setState(() {
      if(!prefs.containsKey('token')) {
        Navigator.of(context).push(MaterialPageRoute(
            builder: (BuildContext context) => Login())
        );
      }
    });*/
  }

  @override
  void initState() {
    super.initState();
    getSharedPrefs();
  }

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
      ),
      body: Container(
        padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: 2.0),
        child: CustomScrollView(
          slivers: <Widget>[
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  makeDashboardItem("Ordbog", Icons.book),
                  makeDashboardItem("Alphabet", Icons.view_quilt),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm)
                ]
              ),
            ),
            SliverGrid.count(
              crossAxisCount: 2,
              children: <Widget>[
                makeDashboardItem("Ordbog", Icons.book),
                makeDashboardItem("Alphabet", Icons.view_quilt),
                makeDashboardItem("Alphabet", Icons.alarm),
                makeDashboardItem("Alphabet", Icons.alarm),
                makeDashboardItem("Alphabet", Icons.alarm),
                makeDashboardItem("Alphabet", Icons.alarm)
              ],
            )
          ],
        )
        /*SingleChildScrollView(
          child: Column(
            children: <Widget>[
              Text("test"),
              SliverGrid.count(
                crossAxisCount: 2,
                children: <Widget>[
                  makeDashboardItem("Ordbog", Icons.book),
                  makeDashboardItem("Alphabet", Icons.view_quilt),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm),
                  makeDashboardItem("Alphabet", Icons.alarm)
                ],
              )
            ],
          ),
        )*/
      ),
//      drawer: NavigationDrawer(),
    );
  }


  Card makeDashboardItem(String title, IconData icon) {
    return Card(
        elevation: 1.0,
        margin: new EdgeInsets.all(8.0),
        child: Container(
          decoration: BoxDecoration(color: Color.fromRGBO(220, 220, 220, 1.0)),
          child: new InkWell(
            onTap: () {},
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              verticalDirection: VerticalDirection.down,
              children: <Widget>[
                SizedBox(height: 50.0),
                Center(
                    child: Icon(
                      icon,
                      size: 40.0,
                      color: Colors.black,
                    )),
                SizedBox(height: 20.0),
                new Center(
                  child: new Text(title,
                      style:
                      new TextStyle(fontSize: 18.0, color: Colors.black)),
                )
              ],
            ),
          ),
        ));
  }
}