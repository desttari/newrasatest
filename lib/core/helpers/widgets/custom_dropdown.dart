import 'package:flutter/material.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:rasa_app/core/utils/constant/app_colors.dart';

class CustomDropdown extends StatefulWidget {
  final List<String>? items;
  final String? title;
  final String? selectedValue;
  final Function(String)? onChanged; // <-- Tambahkan ini

  const CustomDropdown({
    super.key,
    required this.items,
    required this.title,
    this.selectedValue,
    this.onChanged,
  });

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  late String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.selectedValue;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title ?? 'Pilih Opsi',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 8),
        DropdownButtonHideUnderline(
          child: DropdownButton2<String>(
            isExpanded: true,
            hint: const Text(
              'Pilih',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
            items: widget.items!
                .map((item) => DropdownMenuItem(
                      value: item,
                      child: Text(
                        item,
                        style: const TextStyle(
                          fontSize: 14,
                        ),
                      ),
                    ))
                .toList(),
            value: _selected,
            onChanged: (value) {
              setState(() {
                _selected = value;
              });

              if (value != null) {
                widget.onChanged?.call(value); // <-- panggil callback
              }
            },
            buttonStyleData: ButtonStyleData(
              height: 60,
              padding: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColor.primaryWhite,
              ),
            ),
            iconStyleData: const IconStyleData(
              icon: Icon(Icons.keyboard_arrow_down_rounded),
              iconSize: 24,
              iconEnabledColor: Colors.black,
            ),
            dropdownStyleData: DropdownStyleData(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
