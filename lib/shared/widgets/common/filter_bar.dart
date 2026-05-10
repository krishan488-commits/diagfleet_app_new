class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Wrap(
        spacing: 10,
        children: [
          DropdownButton(items: [], onChanged: (_) {}, hint: Text("Today")),
          DropdownButton(items: [], onChanged: (_) {}, hint: Text("Status")),
          DropdownButton(items: [], onChanged: (_) {}, hint: Text("Lab")),
          DropdownButton(items: [], onChanged: (_) {}, hint: Text("Village")),
          DropdownButton(items: [], onChanged: (_) {}, hint: Text("Assigned User")),
          ElevatedButton(onPressed: () {}, child: Text("Apply")),
          OutlinedButton(onPressed: () {}, child: Text("Reset")),
        ],
      ),
    );
  }
}