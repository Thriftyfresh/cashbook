import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../rent_entry_cubit.dart';
import '../rent_entry_state.dart';
import '../../../domain/entities/rent_entry.dart';
import '../../../services/pdf_service.dart';

class MonthDetailPage extends StatelessWidget {
  final String monthTitle;

  const MonthDetailPage({super.key, required this.monthTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.calendar_today,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                monthTitle,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                  color: Colors.white,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
            onPressed: () => _exportToPdf(context),
          ),
        ],
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple.shade700, Colors.deepPurple.shade500],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: BlocBuilder<RentEntryCubit, RentEntryState>(
        builder: (context, state) {
          if (state is RentEntryLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is RentEntryLoaded) {
            final monthEntries = state.entries.where((entry) => 
              entry.description.contains(monthTitle)).toList();
            
            if (monthEntries.isEmpty) {
              return const Center(
                child: Text('No entries for this month\nTap + to add an entry'),
              );
            }
            
            final totalAmount = monthEntries.fold<double>(0, (sum, entry) => sum + entry.amount);
            
            return Column(
              children: [
                Container(
                  margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.05),
                  padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.06),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.green.shade700, Colors.green.shade500],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.green.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      Text(
                        'Rs ${totalAmount.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: monthEntries.length,
                    itemBuilder: (context, index) {
                      final entry = monthEntries[index];
                      return Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: MediaQuery.of(context).size.width * 0.04,
                          vertical: 4,
                        ),
                        child: Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(16),
                            onTap: () => _showEditEntryDialog(context, entry),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: Colors.blue.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: const Icon(Icons.person, color: Colors.blue),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          entry.tenantName,
                                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          entry.description,
                                          style: TextStyle(color: Colors.grey.shade400),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Text(
                                    '\$${entry.amount.toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          } else if (state is RentEntryError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }
          return const Center(child: Text('Loading...'));
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddEntryDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add Entry'),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }

  void _showAddEntryDialog(BuildContext context) {
    final nameController = TextEditingController();
    final amountController = TextEditingController();
    final descriptionController = TextEditingController();
    final cubit = BlocProvider.of<RentEntryCubit>(context);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Add Entry for $monthTitle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Tenant Name'),
            ),
            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: '$monthTitle - Shop details',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final entry = RentEntry(
                tenantName: nameController.text,
                amount: double.tryParse(amountController.text) ?? 0,
                date: DateTime.now(),
                description: '$monthTitle - ${descriptionController.text}',
              );
              cubit.addEntry(entry);
              Navigator.pop(dialogContext);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  void _showEditEntryDialog(BuildContext context, RentEntry entry) {
    final nameController = TextEditingController(text: entry.tenantName);
    final amountController = TextEditingController(text: entry.amount.toString());
    final descriptionController = TextEditingController(text: entry.description.replaceFirst('$monthTitle - ', ''));
    final cubit = BlocProvider.of<RentEntryCubit>(context);

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Edit Entry for $monthTitle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Tenant Name'),
            ),
            TextField(
              controller: amountController,
              decoration: const InputDecoration(labelText: 'Amount'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Description',
                hintText: '$monthTitle - Shop details',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              if (entry.id != null) {
                cubit.deleteEntry(entry.id!);
              }
              Navigator.pop(dialogContext);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
          TextButton(
            onPressed: () {
              final updatedEntry = RentEntry(
                id: entry.id,
                tenantName: nameController.text,
                amount: double.tryParse(amountController.text) ?? 0,
                date: entry.date,
                description: '$monthTitle - ${descriptionController.text}',
              );
              cubit.updateEntry(updatedEntry);
              Navigator.pop(dialogContext);
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }

  void _exportToPdf(BuildContext context) async {
    final cubit = BlocProvider.of<RentEntryCubit>(context);
    final state = cubit.state;
    
    if (state is RentEntryLoaded) {
      final monthEntries = state.entries.where((entry) => 
        entry.description.contains(monthTitle)).toList();
      
      if (monthEntries.isNotEmpty) {
        try {
          final filePath = await PdfService.generateMonthlyReport(monthTitle, monthEntries);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('PDF saved to: $filePath')),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error generating PDF: $e')),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No entries to export')),
        );
      }
    }
  }
}