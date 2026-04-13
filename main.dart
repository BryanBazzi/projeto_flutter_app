import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

void main() {
  runApp(const MeuApp());
}

// Cor principal: Verde Vibrante definida pelo usuário
const Color corPrincipal = Color(0xFF00E676);
const Color corFundo = Color(0xFFF5F5F5);

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: corPrincipal,
        scaffoldBackgroundColor: corFundo,
        colorScheme: ColorScheme.fromSeed(seedColor: corPrincipal),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: corPrincipal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ),
      home: const TelaLogin(),
    );
  }
}

// --- MODELO DE TAREFA ---
class Tarefa {
  String id;
  String titulo;
  bool concluida;

  Tarefa({required this.id, required this.titulo, this.concluida = false});
}

// --- BANCO DE DADOS MOCK (Memória Local) ---
class BancoDeDadosMock {
  static final Map<DateTime, List<Tarefa>> tarefasPorDia = {};
}

// --- TELA DE LOGIN / CADASTRO ---
class TelaLogin extends StatefulWidget {
  const TelaLogin({super.key});

  @override
  State<TelaLogin> createState() => _TelaLoginState();
}

class _TelaLoginState extends State<TelaLogin> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Bem Vindo,\nBryan!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: corPrincipal,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'MEU RA: 12345678', // Verifique se este é o RA do seu print
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: corPrincipal,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: corPrincipal.withOpacity(0.4),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Icon(Icons.list_alt_rounded, size: 60, color: Colors.white),
                      const SizedBox(height: 20),
                      TextField(
                        decoration: InputDecoration(
                          hintText: 'Email',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: 'Senha',
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 25),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black87,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const TelaCalendario()),
                          );
                        },
                        child: Text(
                          isLogin ? 'Entrar' : 'Cadastrar',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextButton(
                        onPressed: () {
                          setState(() {
                            isLogin = !isLogin;
                          });
                        },
                        child: Text(
                          isLogin ? 'Não é cadastrado?\nCadastre-se' : 'Já tem conta?\nEntre',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Colors.white),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// --- TELA DO CALENDÁRIO ---
class TelaCalendario extends StatefulWidget {
  const TelaCalendario({super.key});

  @override
  State<TelaCalendario> createState() => _TelaCalendarioState();
}

class _TelaCalendarioState extends State<TelaCalendario> {
  DateTime _diaSelecionado = DateTime.now();
  DateTime _diaFocado = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Selecione o Dia', style: TextStyle(color: Colors.black87)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: TableCalendar(
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _diaFocado,
                selectedDayPredicate: (day) => isSameDay(_diaSelecionado, day),
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _diaSelecionado = selectedDay;
                    _diaFocado = focusedDay;
                  });
                },
                calendarStyle: const CalendarStyle(
                  selectedDecoration: BoxDecoration(color: corPrincipal, shape: BoxShape.circle),
                  todayDecoration: BoxDecoration(color: Colors.black26, shape: BoxShape.circle),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TelaListaTarefas(dataSelecionada: _diaSelecionado),
                    ),
                  );
                },
                child: const Text('Ver Tarefas do Dia', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// --- TELA DE LISTA DE TAREFAS ---
class TelaListaTarefas extends StatefulWidget {
  final DateTime dataSelecionada;
  const TelaListaTarefas({super.key, required this.dataSelecionada});

  @override
  State<TelaListaTarefas> createState() => _TelaListaTarefasState();
}

class _TelaListaTarefasState extends State<TelaListaTarefas> {
  late List<Tarefa> tarefasDesteDia;

  @override
  void initState() {
    super.initState();
    _carregarTarefas();
  }

  void _carregarTarefas() {
    DateTime chaveData = DateTime(widget.dataSelecionada.year, widget.dataSelecionada.month, widget.dataSelecionada.day);
    tarefasDesteDia = BancoDeDadosMock.tarefasPorDia[chaveData] ?? [];
    _ordenarTarefas();
  }

  void _ordenarTarefas() {
    tarefasDesteDia.sort((a, b) {
      if (a.concluida == b.concluida) {
        return a.titulo.toLowerCase().compareTo(b.titulo.toLowerCase());
      }
      return a.concluida ? 1 : -1;
    });
  }

  void _mostrarDialogoAdicionar() {
    TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Nova Tarefa'),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() {
                  tarefasDesteDia.add(Tarefa(id: DateTime.now().toString(), titulo: controller.text));
                  _ordenarTarefas();
                });
                DateTime chaveData = DateTime(widget.dataSelecionada.year, widget.dataSelecionada.month, widget.dataSelecionada.day);
                BancoDeDadosMock.tarefasPorDia[chaveData] = tarefasDesteDia;
              }
              Navigator.pop(context);
            },
            child: const Text('Adicionar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minhas Tarefas'), backgroundColor: corPrincipal),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: tarefasDesteDia.length,
        itemBuilder: (context, index) {
          final tarefa = tarefasDesteDia[index];
          return Card(
            child: ListTile(
              leading: Checkbox(
                value: tarefa.concluida,
                onChanged: (val) => setState(() {
                  tarefa.concluida = val!;
                  _ordenarTarefas();
                }),
              ),
              title: Text(tarefa.titulo, style: TextStyle(decoration: tarefa.concluida ? TextDecoration.lineThrough : null)),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () => setState(() => tarefasDesteDia.remove(tarefa)),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarDialogoAdicionar,
        backgroundColor: Colors.black87,
        child: const Icon(Icons.add, color: corPrincipal),
      ),
    );
  }
}
