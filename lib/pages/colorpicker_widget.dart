import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:iluminarias/providers/base_provider.dart';
import 'package:provider/provider.dart';

class ColorPickerWidget extends StatefulWidget {
  const ColorPickerWidget({super.key});
  @override
  State<ColorPickerWidget> createState()=>_C();
}
class _C extends State<ColorPickerWidget>{
  Color col = const Color.fromARGB(255, 219, 213, 213);
  List<Color> grad = List.generate(5, (i)=>const Color.fromARGB(255, 231, 227, 227));

  @override
  Widget build(BuildContext ctx){
    final c  = Provider.of<BaseProvider>(ctx, listen:false);
    return Card(
      elevation:4, 
      child:Padding(
        padding:EdgeInsets.all(12), 
        child:Column(
      crossAxisAlignment:CrossAxisAlignment.center,
      children:[
        Text("Escoger color solido:", style:TextStyle(fontSize:16,fontWeight:FontWeight.w400)),
        //
        SizedBox(height:15),
        //
        Row(
          children:[
          GestureDetector(
            onTap:() async{
              final picked = await showDialog<Color>(context:ctx, builder:(_)=>AlertDialog(
                title:Text("Paleta de colores:"),
                content:ColorPicker(pickerColor: col, onColorChanged:(c2)=> col = c2),
                actions:[TextButton(child:Text("Aceptar"), 
                onPressed:() => Navigator.pop(ctx, col))]
              ));
              if(picked != null) setState(()=> col = picked);
            },
            child:Container(width:200, height:130, color: col, margin: EdgeInsets.fromLTRB(10, 0, 0, 0),),
          ),
          //
          Spacer(),
          //
          ElevatedButton( onPressed:()=>c.setColor(col), child:Text("Aplicar Color", style: TextStyle(color: Colors.deepOrange),))
        ]),
        //
        SizedBox(height:15),
        //
        //
        Divider(),
        //
        SizedBox(height:15),
        //
        //
        Text("Escoger color Gradiente:", style:TextStyle(fontSize:16,fontWeight:FontWeight.w400), textAlign: TextAlign.left,),
        //
        SizedBox(height:15),
        //
        Container(
          height:40, 
          decoration:BoxDecoration(
          gradient:LinearGradient(colors:grad),
          borderRadius:BorderRadius.circular(15),
        )),
        //
        SizedBox(height:10),
        //
        Wrap(children:List.generate(5,(i){
          return GestureDetector(
            onTap:() async{
              final p=await showDialog<Color>(context:ctx, builder:(_)=>AlertDialog(
                title:Text("Gradient #${i+1}"),
                content: ColorPicker(pickerColor:grad[i],onColorChanged:(c2)=>grad[i]=c2),
                actions:[TextButton(child:Text("Aceptar"),onPressed:()=>Navigator.pop(ctx,grad[i]))]
              ));
              if(p!=null) setState(()=>grad[i]=p);
            },
            child:Container(
              color:grad[i],
              width:50,
              height:50,
              // ignore: sort_child_properties_last
              child:Center(child:Text("${i+1}", style:TextStyle(color:Colors.black87, fontWeight:FontWeight.w300))),
              margin:EdgeInsets.all(10)),
          );
        })),

        SizedBox(height:10),

        ElevatedButton(onPressed:()=>c.setGradient(grad), child:Text("Aplicar colores gradiente", style: TextStyle(color: Colors.deepOrange, fontWeight:FontWeight.w200),))
      ]
    )));
  }
}