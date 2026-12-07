
import 'package:material_ui/material_ui.dart';

class TrangHoSo extends StatelessWidget {
  const TrangHoSo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hồ sơ cá nhân'),
        centerTitle: true,
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 65,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/300',
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'NGUYỄN VĂN A',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Sinh viên Công nghệ thông tin',
                style: TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 25),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.school,
                    color: Colors.teal,
                  ),
                  title: Text('Lớp'),
                  subtitle: Text('Công nghệ thông tin'),
                ),
              ),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.email,
                    color: Colors.teal,
                  ),
                  title: Text('Email'),
                  subtitle: Text('nguyenvana@gmail.com'),
                ),
              ),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.phone,
                    color: Colors.teal,
                  ),
                  title: Text('Điện thoại'),
                  subtitle: Text('0123 456 789'),
                ),
              ),

              const SizedBox(height: 20),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email, color: Colors.teal),
                  SizedBox(width: 8),
                  Text('nguyenvana@gmail.com'),
                ],
              ),

              const SizedBox(height: 12),

              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone, color: Colors.teal),
                  SizedBox(width: 8),
                  Text('0123 456 789'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
