import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 66, 87, 94),
        foregroundColor: const Color.fromARGB(255, 216, 223, 220),
        title: const Text("My First Flutter Project"),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.person)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: "Add",
        elevation: 50,
        child: const Icon(Icons.add),
      ),
      drawer: NavigationDrawer(
        children: [
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color.fromARGB(255, 74, 126, 119)),
              accountName: const Text("Name"),
              accountEmail: const Text("Email"),
            ),
          ),
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.home),
            title: const Text("HomePage"),
          ),
          const Divider(),
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.person),
            title: const Text("ProfilePage"),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              "Hello, This is Sparta!",
              style: TextStyle(
                fontSize: 15,
                color: Color.fromARGB(255, 212, 225, 231),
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
              'https://images.unsplash.com/photo-1575936123452-b67c3203c357?ixlib=rb-4.0&auto=format&fit=crop&q=60&w=500',
            ),
          ],
        ),
      ),
    );
  }
}