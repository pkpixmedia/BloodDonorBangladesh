import 'package:flutter/material.dart';

void main() => runApp(const BloodDonorApp());

const red = Color(0xFFD62828);
const green = Color(0xFF16803D);

class BloodDonorApp extends StatelessWidget {
  const BloodDonorApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Blood Donor Bangladesh',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: red),
          scaffoldBackgroundColor: const Color(0xFFF7F8FA), useMaterial3: true),
        home: const HomeShell(),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  final pages = const [HomePage(), SearchPage(), RequestPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Scaffold(
        body: pages[selected],
        bottomNavigationBar: NavigationBar(selectedIndex: selected,
          onDestinationSelected: (v) => setState(() => selected = v),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.search), label: 'Search'),
            NavigationDestination(icon: Icon(Icons.bloodtype_outlined), label: 'Requests'),
            NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
          ]),
      );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(child: ListView(padding: const EdgeInsets.all(18), children: [
    Row(children: [const Icon(Icons.favorite, color: red, size: 34), const SizedBox(width: 10),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Blood Donor', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19, color: red)),
        Text('Bangladesh', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19, color: green)),
      ])), IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))]),
    const SizedBox(height: 24),
    const Text('Welcome!', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
    const Text('Every drop of blood can save a life.'),
    const SizedBox(height: 18),
    Row(children: [Expanded(child: _ActionCard(title: 'Find Donors', subtitle: 'Search by location & blood group', icon: Icons.people, color: green)),
      const SizedBox(width: 12), Expanded(child: _ActionCard(title: 'Emergency Request', subtitle: 'Request blood for a patient', icon: Icons.bloodtype, color: red))]),
    const SizedBox(height: 22),
    const Text('Search by Blood Group', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    Wrap(spacing: 10, runSpacing: 10, children: ['A+','A−','B+','B−','O+','O−','AB+','AB−'].map((g) => SizedBox(width: (MediaQuery.of(context).size.width-66)/4, child: OutlinedButton(onPressed: () {}, style: OutlinedButton.styleFrom(foregroundColor: red), child: Text(g)))).toList()),
    const SizedBox(height: 24),
    const Text('Recent Blood Requests', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12),
    const RequestTile(group: 'A+', name: 'Sample Patient', hospital: 'Hospital name • Dhaka', bags: '2 Bags'),
    const RequestTile(group: 'O−', name: 'Urgent request', hospital: 'Hospital name • Chattogram', bags: '1 Bag'),
    const SizedBox(height: 24), const Center(child: Text('Developed by Legacy IT', style: TextStyle(color: green, fontWeight: FontWeight.w600))),
  ]));
}

class _ActionCard extends StatelessWidget {
  final String title, subtitle; final IconData icon; final Color color;
  const _ActionCard({required this.title, required this.subtitle, required this.icon, required this.color});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(16), height: 155,
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: Colors.white, size: 28), const SizedBox(height: 10),
      Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), const SizedBox(height: 5),
      Text(subtitle, style: const TextStyle(color: Colors.white, fontSize: 12)),]));
}

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Search Donors')), body: ListView(padding: const EdgeInsets.all(16), children: [
    const Text('Filter donors', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    const SizedBox(height: 12), const _DropdownField(label: 'Blood Group', items: ['A+','A−','B+','B−','O+','O−','AB+','AB−']),
    const _DropdownField(label: 'District', items: ['Dhaka','Chattogram','Rajshahi','Khulna','Sylhet','Barishal','Rangpur','Mymensingh']),
    const _DropdownField(label: 'Upazila', items: ['Select Upazila','Dhanmondi','Mirpur','Uttara']),
    const SizedBox(height: 12), FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.search), label: const Text('Search Donors')),
    const SizedBox(height: 20), const DonorTile(name: 'Demo Donor One', group: 'A+', area: 'Dhanmondi, Dhaka'),
    const DonorTile(name: 'Demo Donor Two', group: 'A+', area: 'Mirpur, Dhaka'),
    const DonorTile(name: 'Demo Donor Three', group: 'A+', area: 'Uttara, Dhaka'),
    const SizedBox(height: 12), const Text('Demo data only. Live donor search is not connected yet.', style: TextStyle(color: Colors.grey)),
  ]));
}

class _DropdownField extends StatefulWidget { final String label; final List<String> items; const _DropdownField({required this.label, required this.items}); @override State<_DropdownField> createState()=>_DropdownFieldState(); }
class _DropdownFieldState extends State<_DropdownField> { String? value; @override Widget build(BuildContext context)=>Padding(padding: const EdgeInsets.only(bottom:12), child: DropdownButtonFormField<String>(value:value, decoration:InputDecoration(labelText:widget.label, border:const OutlineInputBorder()), items:widget.items.map((e)=>DropdownMenuItem(value:e,child:Text(e))).toList(), onChanged:(v)=>setState(()=>value=v))); }

class DonorTile extends StatelessWidget { final String name,group,area; const DonorTile({super.key,required this.name,required this.group,required this.area}); @override Widget build(BuildContext context)=>Card(child:ListTile(leading:CircleAvatar(backgroundColor:green.withOpacity(.12),child:const Icon(Icons.person,color:green)),title:Text(name),subtitle:Text(area),trailing:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Text(group,style:const TextStyle(color:red,fontWeight:FontWeight.bold)),const Text('Demo',style:TextStyle(color:green,fontSize:12))]))); }

class RequestPage extends StatelessWidget { const RequestPage({super.key}); @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Blood Requests')),body:ListView(padding:const EdgeInsets.all(16),children:[const Text('Emergency blood request',style:TextStyle(fontSize:20,fontWeight:FontWeight.bold)),const SizedBox(height:8),const Text('This is a UI demo. Request submission is not connected.'),const SizedBox(height:12),const _FormField(label:'Patient Name'),const _DropdownField(label:'Blood Group',items:['A+','A−','B+','B−','O+','O−','AB+','AB−']),const _FormField(label:'Hospital Name'),const _FormField(label:'District'),const _FormField(label:'Upazila / Area'),const _FormField(label:'Required Date'),const _FormField(label:'Number of Bags'),const _FormField(label:'Contact Number'),const SizedBox(height:12),FilledButton(onPressed:null,child:Text('Submit Request (Demo)'))])); }
class _FormField extends StatelessWidget { final String label; const _FormField({required this.label}); @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:12),child:TextField(decoration:InputDecoration(labelText:label,border:const OutlineInputBorder()))); }

class ProfilePage extends StatelessWidget { const ProfilePage({super.key}); @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('Profile')),body:Center(child:Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisSize:MainAxisSize.min,children:[const CircleAvatar(radius:42,backgroundColor:green,child:Icon(Icons.person,color:Colors.white,size:40)),const SizedBox(height:16),const Text('Guest User',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const Text('Sign in and donor profile features will be added later.'),const SizedBox(height:20),const Text('Blood Donor Bangladesh',style:TextStyle(color:red,fontWeight:FontWeight.bold)),const Text('Developed by Legacy IT',style:TextStyle(color:green))])))); }

class RequestTile extends StatelessWidget { final String group,name,hospital,bags; const RequestTile({super.key,required this.group,required this.name,required this.hospital,required this.bags}); @override Widget build(BuildContext context)=>Card(child:ListTile(leading:Container(padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:red,borderRadius:BorderRadius.circular(10)),child:Text(group,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold))),title:Text(name),subtitle:Text(hospital),trailing:Text(bags,style:const TextStyle(color:red,fontWeight:FontWeight.bold)))); }
