// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:iluminarias/pages/colorpicker_widget.dart';
import 'package:iluminarias/pages/schudle_page.dart';
import 'package:iluminarias/providers/base_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext ctx){
    final c = Provider.of<BaseProvider>(ctx, listen:false);
    return Scaffold(
      appBar: AppBar(
        backgroundColor:  Colors.deepOrange,
        centerTitle: true,
        title: Text("iluminarias", style: TextStyle(color: Colors.white),),
        actions: [
          IconButton(icon: Icon(Icons.schedule), onPressed: () => Navigator.push(ctx, MaterialPageRoute(builder:(_) => ScheduleScreen()))),
          IconButton(icon: Icon(Icons.info), onPressed: () async {
            final s = await c.getStatus();
            showDialog(context:ctx, builder:(_)=>AlertDialog(
              title:Text("Datos de la red:"), 
              content:Text("IP server:${s['ip']}\nSSID host:${s['ssid']}")));
          })
        ],
      ),
      body: SingleChildScrollView(padding: EdgeInsets.all(16), child: Column(
        children:[
          ColorPickerWidget(),
          SizedBox(height:20),
          Text("Tren de animaciones",style:TextStyle(fontSize:18)),
          SizedBox(height:20),
          Wrap(spacing:10, children:[
            ElevatedButton(onPressed:()=>c.runEffect("blink"),child:Text("Blink")),
            ElevatedButton(onPressed:()=>c.runEffect("rainbow"),child:Text("Rainbow")),
            ElevatedButton(onPressed:()=>c.runEffect("wave"),child:Text("Wave")),
            ElevatedButton(onPressed:()=>c.runEffect("fade"),child:Text("Fade")),
          ]),
        ],
      )),
    );
  }
}