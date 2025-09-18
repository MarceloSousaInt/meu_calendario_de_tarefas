import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'task_list_screen.dart'; // Importa a tela da lista de tarefas

class CalendarScreen extends StatefulWidget {
  final String userName;
  const CalendarScreen({super.key, required this.userName});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  // Estado para controlar o dia focado e o dia selecionado no calendário
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay; // Inicializa o dia selecionado como o dia atual
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Bem Vindo, ${widget.userName}!'),
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Card que envolve o calendário para um visual mais limpo
          Card(
            margin: const EdgeInsets.all(16.0),
            elevation: 5,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              // Widget do calendário
              child: TableCalendar(
                locale: 'pt_BR', // Define o idioma para português
                firstDay: DateTime.utc(2020, 1, 1),
                lastDay: DateTime.utc(2030, 12, 31),
                focusedDay: _focusedDay,
                selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                // Lógica para quando um dia é selecionado
                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    _selectedDay = selectedDay;
                    _focusedDay = focusedDay;
                  });
                  // Navega para a tela de tarefas ao selecionar um dia
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (ctx) =>
                          TaskListScreen(selectedDate: selectedDay),
                    ),
                  );
                },
                // Estilização do calendário
                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Theme.of(context).hintColor.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  selectedDecoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    shape: BoxShape.circle,
                  ),
                ),
                headerStyle: HeaderStyle(
                  titleCentered: true,
                  formatButtonVisible:
                      false, // Esconde o botão de formato (2 semanas, mês)
                  titleTextStyle: TextStyle(
                    color: Theme.of(context).primaryColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          // Seção informativa
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(
              'Selecione um dia no calendário para ver e adicionar suas tarefas diárias.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
