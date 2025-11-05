import 'package:flutter/material.dart';
import 'package:semana11_2/preferences/preferences.dart';

class viewConfig extends StatefulWidget {
  const viewConfig({super.key});

  @override
  State<viewConfig> createState() => _viewConfigState();
}

class _viewConfigState extends State<viewConfig> {

  preferences pref = preferences();
  late TextEditingController redController;

  @override
  void initState() {
    super.initState();
    redController = TextEditingController();
    pref.init().then((value) {
      setState(() {
        pref = value;
        redController.text = pref.red;
      });
    });
  }

  @override
  void dispose() {
    redController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('SHARED PREFERENCES'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: ListView(
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.wifi),
                ),
                const Expanded(child: Text('Turn on Wifi')),
                Switch(
                  value: pref.wifi,
                  onChanged: (value) {
                    setState(() {
                      pref.wifi = value;
                      pref.activateWifi();
                    });
                  },
                )
              ],
            ),

            const SizedBox(height: 20),

            // Network name as editable text (instead of a switch)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Text('Network name', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            TextField(
              controller: redController,
              decoration: const InputDecoration(
                labelText: 'Red',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ElevatedButton(
                  onPressed: () async {
                    final newRed = redController.text.trim();
                    await pref.setRed(newRed);
                    setState(() {
                      pref.red = newRed;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Network name saved')),
                    );
                  },
                  child: const Text('Save'),
                ),
                const SizedBox(width: 12),
                Text('Current: ${pref.red}'),
              ],
            ),

            const SizedBox(height: 24),

            Row(
              children: [
                const Padding(padding: EdgeInsets.all(8.0), child: Icon(Icons.bluetooth)),
                const Expanded(child: Text('Save Bluetooth')),
                Switch(
                  value: pref.bluetooth,
                  onChanged: (value) {
                    setState(() {
                      pref.bluetooth = value;
                      pref.activateBluetooth();
                    });
                  },
                ),
              ],
            ),

          ],
        ),
      ),
    );
  }
}
