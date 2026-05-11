class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. Sabse neeche Image
          Positioned.fill(
            child: Image.asset(
              'assets/images/bg.png', // Tumhari image ka path
              fit: BoxFit.cover, // Puri screen cover karne ke liye
            ),
          ),

          // 2. Image ke upar Dark Overlay - Taake text readable rahe
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.4), // 40% kala
            ),
          ),

          // 3. Text aur Button Center me
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to Fitness App',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    context.read<ThemeProvider>().toggleTheme();
                  },
                  child: Text('Change Theme'),
                ),
                IconButton(
                  icon: Icon(
                    context.watch<ThemeProvider>().isDark
                        ? Icons.wb_sunny_outlined
                        : Icons.nightlight_round,
                    color: Colors.white,
                    size: 40,
                  ),
                  onPressed: () {
                    context.read<ThemeProvider>().toggleTheme();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
