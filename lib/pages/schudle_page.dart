import 'package:flutter/material.dart';
import 'package:iluminarias/providers/base_provider.dart';
import 'package:provider/provider.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});
  @override State<ScheduleScreen> createState()=>_S();
}
class _S extends State<ScheduleScreen>{
  //
  final _am=TextEditingController(text:"7");
  final _md=TextEditingController(text:"12");
  final _ev=TextEditingController(text:"17");
  //
  @override Widget build(BuildContext ctx){
    //
    final c=Provider.of<BaseProvider>(ctx, listen:false);
    //
    return Scaffold(
      appBar:AppBar(
        title:Text("Horarios de encendido", 
        style: TextStyle(
          color: Colors.white, 
          fontWeight: FontWeight.w100
          ),
        ), backgroundColor:Colors.deepOrange, 
        centerTitle:true),
      body:Padding(padding:EdgeInsets.all(36), child:Column(
        children:[
          TextField(controller:_am, decoration:InputDecoration(labelText:"Jornada de la Mañana")),
          TextField(controller:_md, decoration:InputDecoration(labelText:"Jornada del Medio dia")),
          TextField(controller:_ev, decoration:InputDecoration(labelText:"Joranada de la Tarde")),
          SizedBox(height:20),
          ElevatedButton(onPressed:(){
            c.setSchedule(int.parse(_am.text),int.parse(_md.text),int.parse(_ev.text));
            ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content:Text("Aplicar cambios")));
          }, child:Text("Actualizar Horarios", style: TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.w100),)),
        ]
      )),
    );
  }
}