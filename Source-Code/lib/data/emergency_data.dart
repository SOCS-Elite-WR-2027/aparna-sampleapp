class EmergencyStep {
  final int number;
  final String title;
  final String description;

  const EmergencyStep({
    required this.number,
    required this.title,
    required this.description,
  });
}

class PoisonControlContact {
  final String name;
  final String phone;
  final String note;

  const PoisonControlContact({
    required this.name,
    required this.phone,
    required this.note,
  });
}

class EmergencyData {
  static const List<EmergencyStep> steps = [
    EmergencyStep(
      number: 1,
      title: 'Remove the plant immediately',
      description:
          'Gently move your pet away from the plant and clear any visible pieces from their mouth or fur if it is safe to do so.',
    ),
    EmergencyStep(
      number: 2,
      title: 'Contact a veterinarian right away',
      description:
          'Call your local veterinarian, an emergency animal hospital, or a pet poison helpline immediately. Do not wait for symptoms to appear.',
    ),
    EmergencyStep(
      number: 3,
      title: 'Identify the plant and amount',
      description:
          'Save a photo, the plant tag, or a sample in a sealed bag so the vet can identify the exact species and estimate how much was ingested.',
    ),
    EmergencyStep(
      number: 4,
      title: 'Do NOT use unverified home remedies',
      description:
          'Never induce vomiting or give milk, oils, salt, or home remedies unless a licensed veterinarian specifically instructs you to do so.',
    ),
    EmergencyStep(
      number: 5,
      title: 'Monitor and note symptoms',
      description:
          'Watch for vomiting, drooling, pawing at the mouth, lethargy, tremors, or breathing changes and report the exact time to your vet.',
    ),
  ];

  static const List<PoisonControlContact> contacts = [
    PoisonControlContact(
      name: 'ASPCA Animal Poison Control Center (US)',
      phone: '+1-888-426-4435',
      note: '24/7 veterinary toxicology hotline (consultation fee may apply).',
    ),
    PoisonControlContact(
      name: 'Pet Poison Helpline (US & Canada)',
      phone: '+1-855-764-7661',
      note: '24/7 animal poison control service (consultation fee may apply).',
    ),
    PoisonControlContact(
      name: 'Animal PoisonLine (UK)',
      phone: '+44-1202-509000',
      note: '24/7 triage advice from veterinary professionals.',
    ),
  ];
}
