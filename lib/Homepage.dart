import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // leading: Icon(Icons.home),
        backgroundColor: const Color.fromARGB(255, 66, 87, 94),
        foregroundColor: const Color.fromARGB(255, 216, 223, 220),
        title: Text("My First Flutter Project"),
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: Icon(Icons.person)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: "Add",
        elevation: 50,
        child: Icon(Icons.add),
      ),
      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: const Color.fromARGB(255, 74, 126, 119)),
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
          ),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.home),
            title: Text("HomePage"),
          ),
          Divider(),
          ListTile(
            onTap: () {},
            leading: Icon(Icons.person),
            title: Text("ProfilePage"),
          ),
        ],
      ),

      body: Column(
        children: [
          Text(
            "Hello,This is Sparta!",
            style: TextStyle(
              fontSize: 15,
              color: const Color.fromARGB(255, 212, 225, 231),
              //fontWeight: FontWeight.bold,
              fontStyle: FontStyle.italic,
            ),
          ),
          Image.asset('assets/flutter logo.png', height: 50),
          Image.asset(
            'assets/flutter logo.jpg',
            height: 400,
            fit: BoxFit.fill,
          ),
          Image.network(
            'https://images.unsplash.com/photo-1575936123452-b67c3203c357?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D&auto=format&fit=crop&q=60&w=500',
          ),
        ],
      ),
    );
  }
}
