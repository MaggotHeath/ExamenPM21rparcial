import 'package:flutter/material.dart';
import 'Views/calculo2.dart';
import 'Views/ingles.dart';
import 'Views/pm2.dart';
import 'Views/redes1.dart';
import 'Views/web2.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Control Academico',
      theme: ThemeData(
        
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Control Academico'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(
        
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 150,  
              height: 150,
              decoration: BoxDecoration(
                image:DecorationImage(image: NetworkImage("https://img.freepik.com/vector-premium/icono-perfil-avatar-predeterminado-imagen-usuario-redes-sociales-icono-avatar-gris-silueta-perfil-blanco-ilustracion-vectorial_561158-3467.jpg"), fit: BoxFit.fill),
                shape: BoxShape.circle,
                
              ),
            ),
            Text("Nombre de Estudiante: Mario Daniel Orellana Toro"),
            Text("Clases Cursadas:"),
            Text("- Calculo 2"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const Calc2()));}, 
            child: Text("Ir a calificaciones")),
            Text("- Redes 1"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const Red()));}, 
            child: Text("Ir a calificaciones")),
            Text("- Programacion Movil II"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const PM2()));}, 
            child: Text("Ir a calificaciones")),
            Text("- Desarrollo Web II"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const Web2()));}, 
            child: Text("Ir a calificaciones")),
            Text("- Ingles 6"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const Eng()));}, 
            child: Text("Ir a calificaciones")),

          ],
          
        ),
      ), 
    );
  }
}
