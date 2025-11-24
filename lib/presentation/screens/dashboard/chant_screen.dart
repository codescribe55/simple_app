import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:simple/presentation/widgets/custom_button.dart';
import 'package:simple/presentation/widgets/custom_text_widget.dart';
import 'package:simple/services/app_colour.dart';
import '../../../bloc/chanting_bloc/bloc/chanting_bloc.dart';
import '../../../bloc/chanting_bloc/bloc/chanting_event.dart';
import '../../../bloc/chanting_bloc/bloc/chanting_state.dart';
import '../../../data/chanting_repository.dart';
import '../../widgets/custom_card_widget.dart';

class ChantScreen extends StatefulWidget {
  const ChantScreen({super.key});

  @override
  State<ChantScreen> createState() => _ChantScreenState();
}

class _ChantScreenState extends State<ChantScreen> {
  late DateTime _selectedDate;
  final TextEditingController _roundsController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
  }

  /* --------------------------------------------------------------------------
    🗓 DATE PICKER
  -------------------------------------------------------------------------- */
  Future<void> _pickDate(BuildContext context) async {
    final results = await showCalendarDatePicker2Dialog(
      context: context,
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.single,
        selectedDayHighlightColor: AppColour.hkmUdaipur,
        centerAlignModePicker: true,
        firstDate: DateTime(2024),
        lastDate: DateTime(2026),
      ),
      dialogSize: const Size(325, 400),
      borderRadius: BorderRadius.circular(15),
      value: [_selectedDate],
    );

    if (results != null && results.isNotEmpty) {
      setState(() {
        _selectedDate = results.first!;
      });
    }
  }

  void _onSubmit(BuildContext context) {
    final rounds = int.tryParse(_roundsController.text.trim());

    if (rounds == null || rounds <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a valid number of malas")),
      );
      return;
    }

    context.read<ChantingBloc>().add(
          SubmitChantingEvent(rounds: rounds, date: _selectedDate),
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChantingBloc(ChantingRepository()),
      child: BlocConsumer<ChantingBloc, ChantingState>(
        listener: (context, state) {
          if (state is ChantingSuccess) {
            // Backend returns:
            // data.entry (rounds, entry_id)
            // data.streaks (currentStreak, longestStreak)

            final entry = state.result["entry"];
            final streaks = state.result["streaks"];

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "✅ Saved ${entry['rounds']} rounds for "
                  "${DateFormat('MMM dd').format(_selectedDate)}\n"
                  "🔥 Streak: ${streaks['currentStreak']} days",
                ),
              ),
            );

            _roundsController.clear();
          }
          else if (state is ChantingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("❌ ${state.message}")),
            );
          }
        },

        builder: (context, state) {
          final isLoading = state is ChantingLoading;

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: CommonCardComponent(
                padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const CustomTextWidget(
                      "Date of Chanting",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),

                    GestureDetector(
                      onTap: () => _pickDate(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 14, horizontal: 12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today_rounded,
                                color: AppColour.hkmUdaipur, size: 20),
                            const SizedBox(width: 12),
                            Expanded(
                              child: CustomTextWidget(
                                DateFormat("MMMM dd, yyyy").format(_selectedDate),
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    const CustomTextWidget(
                      "Chanting Rounds",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),

                    TextField(
                      controller: _roundsController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        prefixIcon: Icon(Icons.tag_rounded,
                            color: AppColour.hkmUdaipur.withOpacity(0.8)),
                        hintText: "Enter number of malas chanted",
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                              color: AppColour.hkmUdaipur, width: 1.5),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    Center(
                      child: CustomButton(
                        label:
                            isLoading ? "Submitting..." : "Submit Chanting Entry",
                        onPressed: () {
                          if (!isLoading) _onSubmit(context);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
