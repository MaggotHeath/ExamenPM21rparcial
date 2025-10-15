import 'package:flutter/material.dart';
import 'package:mi_control_academico/main.dart';

void main() {
  runApp(const PM2());
}

class PM2 extends StatelessWidget {
  const PM2({super.key});

  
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
  double p1 = 0;
  double p2 = 0;
  double p3 = 0;
  double resultado = 0;

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        
        title: Text(widget.title),
      ),
      body: Center(
        
        child: Column(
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
            Text("- Progamacion Movil 2"),
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nota del Primer Parcial"
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) => p1 = double.tryParse(value) ?? 0,
              ),
              TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nota del Segundo Parcial"
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) => p2 = double.tryParse(value) ?? 0,
              ),
              TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Nota del Tercer Parcial"
              ),
              keyboardType: TextInputType.number,
              onChanged: (value) => p3 = double.tryParse(value) ?? 0,
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    resultado = (p1+p2+p3)/3;
                  });
                }, 
                child: Text("Calcular")),
              Text("EL promedio es de: $resultado"),
            ElevatedButton(onPressed: (){Navigator.push(context, MaterialPageRoute(builder: (context) => const MyApp()));}, 
            child: Text("Ir a Inicio")),
            
          ],
          
        ),
      ), 
    );
  }
}