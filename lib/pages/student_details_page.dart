import 'package:classwork_3/model/student.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsView extends StatefulWidget {
  const StudentDetailsView({super.key});

  @override
  State<StudentDetailsView> createState() => _StudentDetailsViewState();
}

class _StudentDetailsViewState extends State<StudentDetailsView> {
  final _gap = const SizedBox(height: 8);
  final items = [
    const DropdownMenuItem(value: 'Kathmandu', child: Text('Kathmandu')),
    const DropdownMenuItem(value: 'Pokhara', child: Text('Pokhara')),
    const DropdownMenuItem(value: 'Chitwan', child: Text('Chitwan')),
  ];

  List<Student> lstudent = [];

  String? selectedCity;

  //controllers

  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(10),

        child: Column(
          children: [
            TextFormField(
              controller: _fnameController,
              decoration: const InputDecoration(
                labelText: 'Enter Fname',
                border: OutlineInputBorder(),
              ),
            ),

            _gap,
            TextFormField(
              controller: _lnameController,
              decoration: const InputDecoration(
                labelText: 'Enter Lname',
                border: OutlineInputBorder(),
              ),
            ),
            _gap,
            DropdownButtonFormField(
              icon: const Icon(Icons.arrow_drop_down),
              items: items,
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Select City',
                border: OutlineInputBorder(),
              ),
            ),
            _gap,
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Student student = Student(
                    fname: _fnameController.text,
                    lname: _lnameController.text,
                    city: selectedCity!,
                  );
                  setState(() {
                    lstudent.add(student);
                  });
                },
                child: const Text('Add Student'),
              ),
            ),
            // _gap,
            // SizedBox(
            //   width: double.infinity,
            //   child: ElevatedButton(
            //     onPressed: () {
            //       Navigator.pushNamed(context, '/output', arguments: lstudent);
            //     },
            //     child: const Text('Add Student'),
            //   ),
            // ),

            //Displeay Student details in listview
            lstudent.isEmpty
                ? const Text('No data')
                : Expanded(
                    child: ListView.builder(
                      itemCount: lstudent.length,
                      itemBuilder: (context, index) {
                        final student = lstudent[index];
                        return ListTile(
                          title: Text('${student.fname} ${student.lname}'),
                          subtitle: Text(student.city),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }

   @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }
}