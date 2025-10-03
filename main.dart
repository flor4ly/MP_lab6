import 'package:flutter/material.dart';

import 'package:provider/provider.dart';


void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CounterModel()),
        ChangeNotifierProvider(create: (_) => UserModel()),
        ChangeNotifierProvider(create: (_) => ThemeModel()),
        ChangeNotifierProvider(create: (_) => TodoListModel()),
      ],

      child: const MyThemeApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 6',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class MyThemeApp extends StatelessWidget {
  const MyThemeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeModel>(
      builder: (context, themeModel, child) {
        return MaterialApp(
          title: 'Lab 6',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          themeMode: themeModel.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const HomeScreen(),
        );
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Lab 6 - Flutter Tasks'),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Section 1: Basic Widgets',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Task 1: State Example'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Task1Widget())),
          ),
          ListTile(
            title: const Text('Task 2: Product Card'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Task2Widget())),
          ),
          ListTile(
            title: const Text('Task 3: Like Button'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Task3Widget())),
          ),
          ListTile(
            title: const Text('Task 4: Interactive Like Button'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Task4Widget())),
          ),
          ListTile(
            title: const Text('Task 5: Username Input'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Task5Widget())),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Section 2: State Management',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Task 2: Counter +/-'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section2Task2Widget())),
          ),
          ListTile(
            title: const Text('Task 3: Toggle Visibility'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section2Task3Widget())),
          ),
          ListTile(
            title: const Text('Task 4: Dynamic List'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section2Task4Widget())),
          ),
          ListTile(
            title: const Text('Task 5: Color Box'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section2Task5Widget())),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Section 3: Widget Composition',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Task 2: Greeting'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section3Task2Widget())),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Section 4: Provider State Management',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            title: const Text('Provider Tasks'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const Section4Screen())),
          ),
        ],
      ),
    );
  }
}

class Task1Widget extends StatelessWidget {
  const Task1Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 1: State Example")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            StaticProfileCard(),
            SizedBox(height: 20),
            InteractiveProfileCard(),
          ],
        ),
      ),
    );
  }
}


class StaticProfileCard extends StatelessWidget {
  const StaticProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text('John Doe'),
        subtitle: Text('john.doe@email.com'),
      ),
    );
  }
}


class InteractiveProfileCard extends StatefulWidget {
  const InteractiveProfileCard({super.key});

  @override
  State<InteractiveProfileCard> createState() => _InteractiveProfileCardState();
}

class _InteractiveProfileCardState extends State<InteractiveProfileCard> {
  String name = "Jane Smith";
  String email = "jane.smith@email.com";

  void changeProfile() {
    setState(() {
      name = "Gulira'no";
      email = "gulira.no@email.com";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.person),
            title: Text(name),
            subtitle: Text(email),
          ),
        ),
        ElevatedButton(
          onPressed: changeProfile,
          child: const Text("Change Profile"),
        ),
      ],
    );
  }

}
class Task2Widget extends StatelessWidget {
  const Task2Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 2: Product Card")),
      body: Center(
        child: ProductCard(productName: "iPhone 15", price: 999.99),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String productName;
  final double price;

  const ProductCard({
    super.key,
    required this.productName,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              productName,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "\$${price.toStringAsFixed(2)}",
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
// Task 3
class Task3Widget extends StatelessWidget {
  const Task3Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 3: Like Button")),
      body: const Center(
        child: LikeButton(),
      ),
    );
  }
}

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() => _LikeButtonState();
}

class _LikeButtonState extends State<LikeButton> {
  bool _isLiked = false; 

  @override
  Widget build(BuildContext context) {
    return Icon(
      _isLiked ? Icons.favorite : Icons.favorite_border,
      color: Colors.red,
      size: 40,
    );
  }
}
// Task 4
class Task4Widget extends StatelessWidget {
  const Task4Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 4: Interactive Like Button")),
      body: const Center(
        child: LikeButtonInteractive(),
      ),
    );
  }
}

class LikeButtonInteractive extends StatefulWidget {
  const LikeButtonInteractive({super.key});

  @override
  State<LikeButtonInteractive> createState() => _LikeButtonInteractiveState();
}

class _LikeButtonInteractiveState extends State<LikeButtonInteractive> {
  bool _isLiked = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isLiked ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
        size: 40,
      ),
      onPressed: () {
        setState(() {
          _isLiked = !_isLiked; 
        });
      },
    );
  }
}
// Task 5
class Task5Widget extends StatelessWidget {
  const Task5Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task 5: Username Input")),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: UserNameInput(),
        ),
      ),
    );
  }
}

class UserNameInput extends StatefulWidget {
  const UserNameInput({super.key});

  @override
  State<UserNameInput> createState() => _UserNameInputState();
}

class _UserNameInputState extends State<UserNameInput> {

  String _userName = '';

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
      
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Enter your name',
            border: OutlineInputBorder(),
            hintText: 'Type here...',
          ),
    
          onChanged: (value) {
            setState(() {
              _userName = value; 
            });
          },
        ),
        const SizedBox(height: 20),
  
        Text(
          'Current username: $_userName',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        Text(
          'Characters: ${_userName.length}',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
        ),
      ],
    );
  }
}



// Task 2 
class Section2Task2Widget extends StatelessWidget {
  const Section2Task2Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Section 2 - Task 2: Counter +/-")),
      body: const CounterPageWithDecrement(),
    );
  }
}

class CounterPageWithDecrement extends StatefulWidget {
  const CounterPageWithDecrement({super.key});

  @override
  State<CounterPageWithDecrement> createState() => _CounterPageWithDecrementState();
}

class _CounterPageWithDecrementState extends State<CounterPageWithDecrement> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          'Count: $_counter',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            heroTag: 'decrement',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 16),
          FloatingActionButton(
            onPressed: _incrementCounter,
            heroTag: 'increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}

// Task 3
class Section2Task3Widget extends StatelessWidget {
  const Section2Task3Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Section 2 - Task 3: Toggle Visibility")),
      body: const VisibilityToggle(),
    );
  }
}

class VisibilityToggle extends StatefulWidget {
  const VisibilityToggle({super.key});

  @override
  State<VisibilityToggle> createState() => _VisibilityToggleState();
}

class _VisibilityToggleState extends State<VisibilityToggle> {
  bool _isVisible = true;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (_isVisible)
            Text(
              'I am visible!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          
          const SizedBox(height: 20),
          
          ElevatedButton(
            onPressed: () {
              setState(() {
                _isVisible = !_isVisible;
              });
            },
            child: Text(_isVisible ? 'Hide Text' : 'Show Text'),
          ),
        ],
      ),
    );
  }
}

// Task 4 
class Section2Task4Widget extends StatelessWidget {
  const Section2Task4Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Section 2 - Task 4: Dynamic List")),
      body: const DynamicListScreen(),
    );
  }
}

class DynamicListScreen extends StatefulWidget {
  const DynamicListScreen({super.key});

  @override
  State<DynamicListScreen> createState() => _DynamicListScreenState();
}

class _DynamicListScreenState extends State<DynamicListScreen> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _items.add(_controller.text);
        _controller.clear();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Enter item',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addItem(), 
                ),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: _addItem,
                child: const Text('Add'),
              ),
            ],
          ),
        ),
        Expanded(
          child: _items.isEmpty
              ? const Center(
                  child: Text(
                    'No items yet. Add some!',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(_items[index]),
                      leading: const Icon(Icons.check_circle, color: Colors.green),
                      trailing: Text(
                        '#${index + 1}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

// Task 5 
class Section2Task5Widget extends StatelessWidget {
  const Section2Task5Widget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Section 2 - Task 5: Color Box")),
      body: const ColorBoxScreen(),
    );
  }
}

class ColorBoxScreen extends StatefulWidget {
  const ColorBoxScreen({super.key});

  @override
  State<ColorBoxScreen> createState() => _ColorBoxScreenState();
}

class _ColorBoxScreenState extends State<ColorBoxScreen> {
  Color _boxColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: _boxColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: _boxColor.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _boxColor = Colors.red;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('Red'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _boxColor = Colors.green;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('Green'),
              ),
              const SizedBox(width: 16),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _boxColor = Colors.blue;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                child: const Text('Blue'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// SECTION 3 - Task 2
class Section3Task2Widget extends StatelessWidget {
  const Section3Task2Widget({super.key});

  @override
  Widget build(BuildContext context) {
    const String name = "Guest";
    return Scaffold(
      appBar: AppBar(title: const Text("Section 3 Task 2: Greeting")),
      body: const Center(
        child: Greeting(name: name),
      ),
    );
  }
}

class Greeting extends StatelessWidget {
  final String name;
  const Greeting({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text(
      "Hello, $name",
      style: const TextStyle(fontSize: 24),
    );
  }
}
// SECTION 4
class Section4Screen extends StatelessWidget {
  const Section4Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Section 4: Provider')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Task 1: Counter with Provider'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CounterScreen())),
          ),
          ListTile(
            title: const Text('Task 2: User Model'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const UserScreen())),
          ),
          ListTile(
            title: const Text('Task 3: Counter with Decrement & Reset'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ExtendedCounterScreen())),
          ),
          ListTile(
            title: const Text('Task 4: Theme Switcher'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ThemeSwitcherScreen())),
          ),
          ListTile(
            title: const Text('Task 5: Todo List'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TodoListScreen())),
          ),
        ],
      ),
    );
  }
}



class CounterModel extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  void increment() {
    _count++;
    notifyListeners();
  }

  void decrement() {
    _count--;
    notifyListeners();
  }

  void reset() {
    _count = 0;
    notifyListeners();
  }
}

class UserModel extends ChangeNotifier {
  String _username = 'Guest';
  String get username => _username;

  void changeUsername(String newName) {
    _username = newName;
    notifyListeners();
  }
}

class ThemeModel extends ChangeNotifier {
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }
}

class TodoListModel extends ChangeNotifier {
  final List<String> _tasks = [];
  List<String> get tasks => List.unmodifiable(_tasks);

  void addTask(String task) {
    _tasks.add(task);
    notifyListeners();
  }

  void removeTask(int index) {
    _tasks.removeAt(index);
    notifyListeners();
  }
}

// Task 1 
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Provider Counter')),
      body: Center(
        child: Consumer<CounterModel>(
          builder: (context, counter, child) => Text(
            'Count: ${counter.count}',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Provider.of<CounterModel>(context, listen: false).increment();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// Task 2
class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Model')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<UserModel>(
              builder: (context, user, child) => Text(
                'Current User: ${user.username}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Provider.of<UserModel>(context, listen: false).changeUsername('Admin');
              },
              child: const Text('Change to Admin'),
            ),
            ElevatedButton(
              onPressed: () {
                Provider.of<UserModel>(context, listen: false).changeUsername('Guest');
              },
              child: const Text('Change to Guest'),
            ),
          ],
        ),
      ),
    );
  }
}

// Task 3 
class ExtendedCounterScreen extends StatelessWidget {
  const ExtendedCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extended Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Consumer<CounterModel>(
              builder: (context, counter, child) => Text(
                'Count: ${counter.count}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).decrement();
                  },
                  child: const Text('Decrement'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).increment();
                  },
                  child: const Text('Increment'),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Provider.of<CounterModel>(context, listen: false).reset();
                  },
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Task 4 
class ThemeSwitcherScreen extends StatelessWidget {
  const ThemeSwitcherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Theme Switcher')),
      body: Center(
        child: Consumer<ThemeModel>(
          builder: (context, themeModel, child) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                themeModel.isDarkMode ? 'Dark Mode' : 'Light Mode',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 32),
              Switch(
                value: themeModel.isDarkMode,
                onChanged: (value) {
                  themeModel.toggleTheme();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Task 5 - Todo List
class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Todo List')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Enter task',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTask(),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: _addTask,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: Consumer<TodoListModel>(
              builder: (context, todoModel, child) {
                if (todoModel.tasks.isEmpty) {
                  return const Center(
                    child: Text(
                      'No tasks yet. Add some!',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: todoModel.tasks.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(todoModel.tasks[index]),
                      leading: const Icon(Icons.check_circle_outline, color: Colors.green),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          todoModel.removeTask(index);
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _addTask() {
    if (_controller.text.isNotEmpty) {
      Provider.of<TodoListModel>(context, listen: false).addTask(_controller.text);
      _controller.clear();
    }
  }
}