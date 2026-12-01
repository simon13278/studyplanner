import 'package:material_ui/material_ui.dart';

class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() => _AddGoalScreenState();
}

class _AddGoalScreenState extends State<AddGoalScreen> {

  final TextEditingController subjectController = TextEditingController();
  final TextEditingController hoursController = TextEditingController();

  String? subjectError;
  String? hoursError;
   
    @override   
    void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  } 

   void saveGoal(){
    final String  subject =  subjectController.text.trim();
    final int?    hours   =  int.tryParse(hoursController.text.trim());
    
    final String? newSubjectError = subject.isEmpty ? 'Subject must not be empty ' : null;
    final String? newHoursError   = (hours == null || hours <= 0) ? "Hours must not be empty and greater than 0" : null;

    setState(() {
       subjectError = newSubjectError;
       hoursError   = newHoursError;
    });

    if (newHoursError != null || newSubjectError != null) return;

    Navigator.pop(context,<String, dynamic>{
      'subject' : subject,
      'hours'   : hours,
      'done'    : false

    });
   }  
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       appBar : AppBar(title: const Text('Add Study Goal'), centerTitle: true, backgroundColor: Colors.indigo, foregroundColor: Colors.white, ),
       body   : Padding(padding:  const EdgeInsets.all(16),
                        child : Column(
        children: [
          TextField(
                   controller: subjectController,  decoration: InputDecoration( labelText: 'Subject',
                     border  : const OutlineInputBorder(),  errorText: subjectError,  ), ), const SizedBox(height: 16),

         TextField(
                   controller: hoursController, keyboardType: TextInputType.number, decoration: InputDecoration(  labelText: 'Hours',
                     border  : const OutlineInputBorder(),errorText: hoursError,), ),const SizedBox(height: 24),

         ElevatedButton(onPressed: saveGoal, style: ElevatedButton.styleFrom( backgroundColor: const Color.fromARGB(255, 4, 30, 150),
                          foregroundColor: const Color.fromARGB(255, 235, 229, 229),), child: const Text("Save"),
            
            )
        ],
       )),
    );
  }
}