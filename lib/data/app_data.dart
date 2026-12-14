import 'package:flutter/material.dart';

class Solution {
  final String title, subtitle; final IconData icon;
  const Solution(this.title, this.subtitle, this.icon);
}

const solutions = [
  Solution('Low Current', 'CCTV, access control, fire & BMS', Icons.shield_outlined),
  Solution('ICT', 'Networking, cabling, switching, IP telephony', Icons.hub_outlined),
  Solution('Data Centers', 'The physical layer', Icons.dns_outlined),
  Solution('Cyber Security', 'Protect your business', Icons.lock_outline),
  Solution('OT / IoT', 'Industrial security', Icons.settings_input_antenna),
  Solution('Professional Services', 'Design, install, operate', Icons.engineering_outlined),
];

class Project {
  final String name, client, ref, status; final double progress;
  const Project(this.name, this.client, this.ref, this.status, this.progress);
}

const projects = [
  Project('CCTV upgrade', 'Al Falah', '#2041', 'In progress', 0.6),
  Project('Access control rollout', 'Riyadh HQ', '#1987', 'In progress', 0.35),
  Project('Network refresh', 'Jeddah branch', '#1850', 'Done', 1.0),
];

const faultSystems = ['CCTV', 'Access control', 'Network', 'Fire alarm', 'Other'];
