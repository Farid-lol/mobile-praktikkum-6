import 'package:flutter/material.dart';
import 'package:jurnal_modul_6/tech_model.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<TechModel> dataTech = [] ;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:  ListView.builder(
        itemCount: dataTech.length,
        itemBuilder: (context, index) {
          TechModel item = dataTech[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(item.color!),

            ),
            title: Text("PLatform: ${item.name}"),
            subtitle: Column(
              children: [
                Text("PLatform: ${item.platform} | ${item.lang}"),
                Text("${item.date}/${item.date?.month}/${item.date?.year}")
              ],
            ),
          );
        },),
      



        floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
          onPressed:(){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("fab clicked"),
                action :SnackBarAction(label:"add",onPressed:(){
                    _showAddFormDialog(context);
                }),
                duration :Duration(seconds: 3),
              ));
          }),
    );
  }

  void _showAddFormDialog(BuildContext context) {
    final nameControler = TextEditingController();
    final platformControler = TextEditingController();
    final langControler = TextEditingController();

    DateTime? selectedDate = null;
    int? selectedColor = null;

    List<Color> listWarna = [
      Colors.red,
      Colors.black,
      Colors.blue,
      Colors.green
    ];

    showDialog(context: context,
      builder: (BuildContext contex){
        return StatefulBuilder(builder: (contex,setDialogState){
            return Dialog(
              backgroundColor: Colors.white,
              shape:RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(20)
              ),
              child: Column(
                children: [
                  Text("add new Tech"),
                  TextField(
                    controller: nameControler,
                    decoration: InputDecoration(
                      hintText: "Tech name"
                    ),
                  ),
                  TextField(
                    controller: platformControler,
                    decoration: InputDecoration(
                      hintText: "platform"
                    ),
                  ),TextField(
                    controller: langControler,
                    decoration: InputDecoration(
                      hintText: "Lang"
                    ),
                  ),

                  Row(
                    children: [
                      Text(selectedDate==null ? "No Date Selected" : "${selectedDate?.day}/${selectedDate?.month}/${selectedDate?.year}"
                      ),
                      OutlinedButton(
                        onPressed:() async{
                        final DateTime? picked = await showDatePicker(
                          context: context, 
                          initialDate:DateTime.now(),
                          firstDate: DateTime(999),
                           lastDate: DateTime(9999)
                        );

                        if(picked != null){
                          setDialogState((){
                            selectedDate = picked;
                          });
                        };
                      }, child: Text("Selected Date"),
                      ),
                    ],
                  ),
                  
                  DropdownButtonFormField<Color>(
                    items: listWarna.map((Color color){
                      return DropdownMenuItem<Color>(
                        value:color,
                        child: Row(
                          children: [
                            Container(width: 20,height: 29,decoration: BoxDecoration(color:color),
                            )
                          ],
                        ),
                      );
                    }).toList(), onChanged: (color){
                      setDialogState(){
                        selectedColor = color?.value;
                      }
                  }),

                  Row(children: [
                    TextButton(onPressed: (){
                      Navigator.pop(contex);
                    }, 
                    child: Text("Cancel")
                    ),
                    FilledButton(
                      onPressed: (){
                          if(nameControler.text.isEmpty){
                            return ;
                          }
                          if(langControler.text.isEmpty){
                            return ;
                          }
                          if(platformControler.text.isEmpty){
                            return ;
                          }
                          if(selectedColor == null){
                            return ;
                          }
                          if(selectedDate== null){
                            return ;
                          }

                          setState(() {
                            dataTech.add(TechModel(
                              name: nameControler.text, 
                              platform: platformControler.text,
                              lang: langControler.text, 
                              date:selectedDate, 
                              color: selectedColor));
                          });
                          Navigator.pop(context);
                      }, child: Text("save"))
                  ],)

                ],
              ),
            );
        });
      }
    );

  }
}