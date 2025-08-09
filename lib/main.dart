import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

void main() {
	runApp(const DenonRemoteApp());
}

class DenonRemoteApp extends StatelessWidget {
	const DenonRemoteApp({super.key});

	@override
	Widget build(BuildContext context) {
			return MaterialApp(
				title: 'Remote Control',
				theme: ThemeData(
					colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
					useMaterial3: true,
				),
				home: const RemoteControlPage(),
				routes: {
					'/benq': (context) => const BenqRemotePage(),
					'/denon': (context) => const RemoteControlPage(),
				},
			);
	}
}

class RemoteButton extends StatelessWidget {
	final IconData icon;
	final String label;
	final String endpoint;
	const RemoteButton({super.key, required this.icon, required this.label, required this.endpoint});

	Future<void> sendCommand(BuildContext context) async {
		final url = Uri.parse('http://localhost:1234$endpoint');
		try {
			final response = await http.post(
				url,
				headers: {'Content-Type': 'application/json'},
				body: jsonEncode({'command': label}),
			);
			if (response.statusCode == 200) {
				ScaffoldMessenger.of(context).showSnackBar(
					SnackBar(content: Text('Sent: $label')),
				);
			} else {
				ScaffoldMessenger.of(context).showSnackBar(
					SnackBar(content: Text('Error: ${response.statusCode}')),
				);
			}
		} catch (e) {
			ScaffoldMessenger.of(context).showSnackBar(
				SnackBar(content: Text('Failed: $e')),
			);
		}
	}

	@override
	Widget build(BuildContext context) {
		return Tooltip(
			message: label,
			child: ElevatedButton(
				style: ElevatedButton.styleFrom(
					shape: const CircleBorder(),
					padding: const EdgeInsets.all(20),
					backgroundColor: Colors.blueGrey[700],
					foregroundColor: Colors.white,
				),
				onPressed: () => sendCommand(context),
				child: Icon(icon, size: 32),
			),
		);
	}
}

class RemoteControlPage extends StatelessWidget {
	const RemoteControlPage({super.key});

	@override
	Widget build(BuildContext context) {
			const endpoint = '/remote/denon';
			return Scaffold(
				appBar: AppBar(
					title: const Text('DENON Remote'),
					backgroundColor: Colors.blueGrey,
				),
				body: Center(
					child: Container(
						constraints: const BoxConstraints(maxWidth: 350, maxHeight: 700),
						decoration: BoxDecoration(
							color: Colors.blueGrey[900],
							borderRadius: BorderRadius.circular(40),
							boxShadow: [
								BoxShadow(
									color: Colors.black.withOpacity(0.2),
									blurRadius: 16,
									offset: const Offset(0, 8),
								),
							],
						),
						padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
						child: Column(
							mainAxisAlignment: MainAxisAlignment.spaceBetween,
							children: [
								Row(
									mainAxisAlignment: MainAxisAlignment.center,
									children: [
										RemoteButton(icon: Icons.power_settings_new, label: 'Power', endpoint: endpoint),
										const SizedBox(width: 48),
										RemoteButton(icon: Icons.volume_off, label: 'Mute', endpoint: endpoint),
									],
								),
								SizedBox(
									height: 180,
									width: 260,
									child: Stack(
										children: [
											Positioned(
												left: 90,
												top: 10,
												child: RemoteButton(icon: Icons.arrow_upward, label: 'Up', endpoint: endpoint),
											),
											Positioned(
												left: 90,
												top: 70,
												child: RemoteButton(icon: Icons.check, label: 'Enter', endpoint: endpoint),
											),
											Positioned(
												left: 90,
												top: 130,
												child: RemoteButton(icon: Icons.arrow_downward, label: 'Down', endpoint: endpoint),
											),
											Positioned(
												left: 10,
												top: 70,
												child: RemoteButton(icon: Icons.arrow_back, label: 'Left', endpoint: endpoint),
											),
											Positioned(
												right: 10,
												top: 70,
												child: RemoteButton(icon: Icons.arrow_forward, label: 'Right', endpoint: endpoint),
											),
										],
									),
								),
								Row(
									mainAxisAlignment: MainAxisAlignment.center,
									children: [
										RemoteButton(icon: Icons.volume_up, label: 'Vol +', endpoint: endpoint),
										const SizedBox(width: 32),
										RemoteButton(icon: Icons.volume_down, label: 'Vol -', endpoint: endpoint),
									],
								),
								Row(
									mainAxisAlignment: MainAxisAlignment.spaceEvenly,
									children: [
										RemoteButton(icon: Icons.tv, label: 'TV', endpoint: endpoint),
										RemoteButton(icon: Icons.music_note, label: 'CD', endpoint: endpoint),
										RemoteButton(icon: Icons.radio, label: 'Tuner', endpoint: endpoint),
										RemoteButton(icon: Icons.input, label: 'Aux', endpoint: endpoint),
									],
								),
								Row(
									mainAxisAlignment: MainAxisAlignment.spaceEvenly,
									children: [
										RemoteButton(icon: Icons.menu, label: 'Menu', endpoint: endpoint),
										RemoteButton(icon: Icons.settings, label: 'Setup', endpoint: endpoint),
										RemoteButton(icon: Icons.exit_to_app, label: 'Exit', endpoint: endpoint),
									],
								),
								const SizedBox(height: 24),
								ElevatedButton.icon(
									icon: const Icon(Icons.video_settings),
									label: const Text('Go to BenQ Projector'),
									onPressed: () {
										Navigator.of(context).pushNamed('/benq');
									},
								),
							],
						),
					),
				),
			);
	}
}

class BenqRemotePage extends StatelessWidget {
	const BenqRemotePage({super.key});

	@override
	Widget build(BuildContext context) {
				const endpoint = '/remote/benq';
					return Scaffold(
						appBar: AppBar(
							title: const Text('BenQ Projector Remote'),
							backgroundColor: Colors.blueGrey[800],
							leading: IconButton(
								icon: const Icon(Icons.arrow_back),
								onPressed: () {
									Navigator.of(context).pushNamed('/denon');
								},
							),
						),
						body: Center(
							child: Container(
								constraints: const BoxConstraints(maxWidth: 350, maxHeight: 700),
								decoration: BoxDecoration(
									color: Colors.blueGrey[700],
									borderRadius: BorderRadius.circular(40),
									boxShadow: [
										BoxShadow(
											color: Colors.black.withOpacity(0.2),
											blurRadius: 16,
											offset: const Offset(0, 8),
										),
									],
								),
								padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
								child: Column(
									mainAxisAlignment: MainAxisAlignment.center,
									children: [
										Row(
											mainAxisAlignment: MainAxisAlignment.center,
											children: [
												RemoteButton(icon: Icons.power_settings_new, label: 'Projector Power', endpoint: endpoint),
												const SizedBox(width: 48),
												RemoteButton(icon: Icons.volume_off, label: 'Mute', endpoint: endpoint),
											],
										),
										const SizedBox(height: 32),
										Row(
											mainAxisAlignment: MainAxisAlignment.center,
											children: [
												RemoteButton(icon: Icons.input, label: 'Source', endpoint: endpoint),
												const SizedBox(width: 32),
												RemoteButton(icon: Icons.settings, label: 'Menu', endpoint: endpoint),
											],
										),
										const SizedBox(height: 32),
										Row(
											mainAxisAlignment: MainAxisAlignment.center,
											children: [
												RemoteButton(icon: Icons.arrow_upward, label: 'Up', endpoint: endpoint),
												const SizedBox(width: 32),
												RemoteButton(icon: Icons.arrow_downward, label: 'Down', endpoint: endpoint),
											],
										),
										const SizedBox(height: 32),
										Row(
											mainAxisAlignment: MainAxisAlignment.center,
											children: [
												RemoteButton(icon: Icons.arrow_back, label: 'Left', endpoint: endpoint),
												const SizedBox(width: 32),
												RemoteButton(icon: Icons.check, label: 'Enter', endpoint: endpoint),
												const SizedBox(width: 32),
												RemoteButton(icon: Icons.arrow_forward, label: 'Right', endpoint: endpoint),
											],
										),
									],
								),
							),
						),
					);
	}
}
