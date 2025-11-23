class MedicalData {
  static const List<Map<String, dynamic>> medications = [
    // Analgésicos y Antipiréticos
    {
      'name': 'Paracetamol',
      'type': 'Analgésicos',
      'description':
          'Analgésico y antipirético. Inhibe la síntesis de prostaglandinas en el SNC.',
      'presentation': '1g/100ml (IV), 500mg (VO)',
      'dilution': 'Directo o diluido en 100ml SF',
      'administration': 'IV, VO, Rectal',
    },
    {
      'name': 'Ibuprofeno',
      'type': 'Analgésicos',
      'description': 'AINE. Analgésico, antiinflamatorio y antipirético.',
      'presentation': '400mg, 600mg (VO)',
      'dilution': 'No aplica para VO',
      'administration': 'VO',
    },
    {
      'name': 'Metamizol (Dipirona)',
      'type': 'Analgésicos',
      'description': 'Analgésico, antipirético y espasmolítico.',
      'presentation': '1g/2ml, 2g/5ml (Amp)',
      'dilution': 'Diluir en 50-100ml SF. Lento en 20-30 min.',
      'administration': 'IV, IM',
    },
    {
      'name': 'Ketorolaco',
      'type': 'Analgésicos',
      'description': 'AINE. Potente analgésico.',
      'presentation': '30mg/1ml (Amp), 10mg (Tab)',
      'dilution': 'Directo lento (min 15 seg) o diluido.',
      'administration': 'IV, IM, VO',
    },
    {
      'name': 'Morfina',
      'type': 'Analgésicos',
      'description': 'Opioide potente. Analgesia severa.',
      'presentation': '10mg/1ml (Amp)',
      'dilution': 'Diluir hasta 10-20ml SF. Lento.',
      'administration': 'IV, SC, IM',
    },
    {
      'name': 'Tramadol',
      'type': 'Analgésicos',
      'description': 'Opioide débil. Dolor moderado a severo.',
      'presentation': '50mg/1ml, 100mg/2ml (Amp)',
      'dilution': 'Diluir en 50-100ml SF.',
      'administration': 'IV, IM, VO',
    },

    // Antibióticos
    {
      'name': 'Amoxicilina',
      'type': 'Antibióticos',
      'description': 'Penicilina de amplio espectro.',
      'presentation': '500mg, 1g (Tab/Susp)',
      'dilution': 'Reconstituir con agua destilada.',
      'administration': 'VO',
    },
    {
      'name': 'Amoxicilina/Ácido Clavulánico',
      'type': 'Antibióticos',
      'description': 'Penicilina + Inhibidor de betalactamasas.',
      'presentation': '875mg/125mg (Tab), 1.2g (IV)',
      'dilution': 'Diluir en 50-100ml SF.',
      'administration': 'IV, VO',
    },
    {
      'name': 'Ceftriaxona',
      'type': 'Antibióticos',
      'description': 'Cefalosporina de 3ra generación.',
      'presentation': '1g (Vial)',
      'dilution': 'Reconstituir 1g en 10ml, luego en 50-100ml SF.',
      'administration': 'IV, IM',
    },
    {
      'name': 'Ciprofloxacino',
      'type': 'Antibióticos',
      'description': 'Fluoroquinolona.',
      'presentation': '200mg/100ml, 400mg/200ml (Bolsa)',
      'dilution': 'Ya viene diluido (bolsa) o VO.',
      'administration': 'IV, VO',
    },
    {
      'name': 'Metronidazol',
      'type': 'Antibióticos',
      'description': 'Antiprotozoario y antibacteriano (anaerobios).',
      'presentation': '500mg/100ml (Bolsa), 500mg (Tab)',
      'dilution': 'Listo para usar (500mg/100ml).',
      'administration': 'IV, VO',
    },
    {
      'name': 'Vancomicina',
      'type': 'Antibióticos',
      'description': 'Glucopéptido. Para MRSA.',
      'presentation': '500mg, 1g (Vial)',
      'dilution': 'Diluir 500mg en 100ml o 1g en 200ml SF. Pasar en >60 min.',
      'administration': 'IV',
    },
    {
      'name': 'Gentamicina',
      'type': 'Antibióticos',
      'description': 'Aminoglucósido.',
      'presentation': '80mg/2ml, 160mg/2ml (Amp)',
      'dilution': 'Diluir en 50-100ml SF. Pasar en 30-60 min.',
      'administration': 'IV, IM',
    },
    {
      'name': 'Meropenem',
      'type': 'Antibióticos',
      'description': 'Carbapenémico.',
      'presentation': '500mg, 1g (Vial)',
      'dilution': 'Reconstituir y diluir en 50-100ml SF.',
      'administration': 'IV',
    },

    // Antieméticos
    {
      'name': 'Ondansetrón',
      'type': 'Antiemético',
      'description': 'Antagonista 5-HT3. Prevención de náuseas/vómitos.',
      'presentation': '4mg/2ml, 8mg/4ml (Amp)',
      'dilution': 'Directo lento (2-5 min) o diluido en 50ml.',
      'administration': 'IV, VO',
    },
    {
      'name': 'Metoclopramida',
      'type': 'Antiemético',
      'description': 'Procinético y antiemético.',
      'presentation': '10mg/2ml (Amp)',
      'dilution': 'Directo lento o diluido en 50ml SF.',
      'administration': 'IV, IM, VO',
    },

    // Espasmolíticos
    {
      'name': 'Butilhioscina (Buscapina)',
      'type': 'Espasmolíticos',
      'description': 'Antiespasmódico abdominal.',
      'presentation': '20mg/1ml (Amp)',
      'dilution': 'Directo lento.',
      'administration': 'IV, IM, VO',
    },

    // Antihistamínicos
    {
      'name': 'Difenhidramina',
      'type': 'Antihistamínicos',
      'description': 'Antihistamínico H1. Reacciones alérgicas.',
      'presentation': '10mg/1ml, 50mg/1ml (Amp)',
      'dilution': 'Directo o diluido.',
      'administration': 'IV, IM, VO',
    },
    {
      'name': 'Clorfenamina',
      'type': 'Antihistamínicos',
      'description': 'Antihistamínico H1.',
      'presentation': '10mg/1ml (Amp)',
      'dilution': 'Directo lento.',
      'administration': 'IV, IM, VO',
    },

    // Corticoesteroides
    {
      'name': 'Dexametasona',
      'type': 'Cortico esteroides',
      'description': 'Potente antiinflamatorio esteroideo.',
      'presentation': '4mg/1ml, 8mg/2ml (Amp)',
      'dilution': 'Directo lento o diluido.',
      'administration': 'IV, IM, VO',
    },
    {
      'name': 'Hidrocortisona',
      'type': 'Cortico esteroides',
      'description': 'Corticosteroide de acción rápida.',
      'presentation': '100mg, 500mg (Vial)',
      'dilution': 'Reconstituir y diluir. Dosis altas lento.',
      'administration': 'IV, IM',
    },
    {
      'name': 'Metilprednisolona',
      'type': 'Cortico esteroides',
      'description': 'Glucocorticoide.',
      'presentation': '40mg, 500mg (Vial)',
      'dilution': 'Reconstituir y diluir.',
      'administration': 'IV, IM',
    },

    // Diuréticos
    {
      'name': 'Furosemida',
      'type': 'Diurético',
      'description': 'Diurético de asa.',
      'presentation': '20mg/2ml (Amp)',
      'dilution': 'Directo lento (20mg/min) o infusión.',
      'administration': 'IV, IM, VO',
    },

    // Antivirales
    {
      'name': 'Aciclovir',
      'type': 'Antiviral',
      'description': 'Para Herpes simple y Varicela-Zóster.',
      'presentation': '250mg (Vial)',
      'dilution': 'Diluir en 100ml SF. Pasar en 1 hora (evita nefrotoxicidad).',
      'administration': 'IV, VO',
    },

    // Antifúngicos
    {
      'name': 'Fluconazol',
      'type': 'Anti fúngico',
      'description': 'Triazol antifúngico.',
      'presentation': '200mg/100ml (Bolsa)',
      'dilution': 'Listo para usar (200mg/100ml).',
      'administration': 'IV, VO',
    },

    // Antiepilépticos
    {
      'name': 'Fenitoína',
      'type': 'Antiepiléptico',
      'description': 'Anticonvulsivante.',
      'presentation': '250mg/5ml (Amp)',
      'dilution': 'SOLO en Solución Salina (precipita en Glucosa). Lento.',
      'administration': 'IV',
    },
    {
      'name': 'Diazepam',
      'type': 'Antiepiléptico',
      'description': 'Benzodiacepina. Sedante y anticonvulsivante.',
      'presentation': '10mg/2ml (Amp)',
      'dilution': 'No diluir (precipita). Directo muy lento.',
      'administration': 'IV, Rectal',
    },
  ];

  static const List<Map<String, dynamic>> vaccines = [
    {
      'name': 'BCG',
      'site': 'Intradérmica (Deltoides derecho)',
      'dose': '0.1 ml',
      'temperature': '+2°C a +8°C',
      'schedule': 'Al nacer (Dosis única)',
    },
    {
      'name': 'Hepatitis B',
      'site': 'IM (Muslo izquierdo <18m, Deltoides >18m)',
      'dose': '0.5 ml (<10 años) / 1.0 ml (>11 años)',
      'temperature': '+2°C a +8°C',
      'schedule': 'Al nacer, 2 y 6 meses',
    },
    {
      'name': 'Hexavalente (DTPa+VIP+Hib+HepB)',
      'site': 'IM (Muslo derecho <18m)',
      'dose': '0.5 ml',
      'temperature': '+2°C a +8°C',
      'schedule': '2, 4, 6 y 18 meses',
    },
    {
      'name': 'Rotavirus',
      'site': 'Oral',
      'dose': '1.5 - 2 ml (según lab)',
      'temperature': '+2°C a +8°C',
      'schedule': '2 y 4 meses',
    },
    {
      'name': 'Neumococo Conjugada',
      'site': 'IM (Muslo derecho <18m)',
      'dose': '0.5 ml',
      'temperature': '+2°C a +8°C',
      'schedule': '2, 4 y 12 meses',
    },
    {
      'name': 'Influenza',
      'site': 'IM (Muslo izquierdo <18m, Deltoides >18m)',
      'dose': '0.25 ml (6-35m) / 0.5 ml (>36m)',
      'temperature': '+2°C a +8°C',
      'schedule': '6 y 7 meses (primera vez), luego anual',
    },
    {
      'name': 'SRP (Triple Viral)',
      'site': 'Subcutánea (Tríceps izquierdo)',
      'dose': '0.5 ml',
      'temperature': '+2°C a +8°C',
      'schedule': '12 meses y 18 meses (o 6 años)',
    },
    {
      'name': 'DPT (Refuerzo)',
      'site': 'IM (Deltoides izquierdo)',
      'dose': '0.5 ml',
      'temperature': '+2°C a +8°C',
      'schedule': '4 años',
    },
    {
      'name': 'VPH',
      'site': 'IM (Deltoides)',
      'dose': '0.5 ml',
      'temperature': '+2°C a +8°C',
      'schedule': 'Niñas 10-14 años (0, 6 meses) o esquema 3 dosis',
    },
    {
      'name': 'Covid-19',
      'site': 'IM (Deltoides)',
      'dose': 'Varía según laboratorio',
      'temperature': 'Varía (Congelación o +2 a +8)',
      'schedule': 'Según normativa vigente',
    },
  ];

  static const List<Map<String, dynamic>> insulin = [
    {
      'name': 'Insulina Regular (Humulin R / Actrapid)',
      'image': 'assets/images/insulin_regular.png',
      'type': 'Acción rápida',
      'onset': '30-60 minutos',
      'peak': '2-4 horas',
      'duration': '5-8 horas',
      'administration': 'Subcutánea, IV',
    },
    {
      'name': 'Insulina NPH (Humulin N / Insulatard)',
      'image': 'assets/images/insulin_nph.png',
      'type': 'Acción intermedia',
      'onset': '1-2 horas',
      'peak': '4-12 horas',
      'duration': '18-24 horas',
      'administration': 'Subcutánea',
    },
    {
      'name': 'Insulina Lispro (Humalog)',
      'image': 'assets/images/insulin_lispro.png',
      'type': 'Acción ultrarrápida',
      'onset': '10-15 minutos',
      'peak': '1-2 horas',
      'duration': '3-5 horas',
      'administration': 'Subcutánea, IV (bomba)',
    },
    {
      'name': 'Insulina Aspart (NovoRapid)',
      'image': 'assets/images/insulin_aspart.png',
      'type': 'Acción ultrarrápida',
      'onset': '10-20 minutos',
      'peak': '1-3 horas',
      'duration': '3-5 horas',
      'administration': 'Subcutánea, IV (bomba)',
    },
    {
      'name': 'Insulina Glulisina (Apidra)',
      'image': 'assets/images/insulin_glulisina.png',
      'type': 'Acción ultrarrápida',
      'onset': '10-15 minutos',
      'peak': '1-1.5 horas',
      'duration': '3-5 horas',
      'administration': 'Subcutánea, IV (bomba)',
    },
    {
      'name': 'Insulina Glargina (Lantus / Toujeo)',
      'image': 'assets/images/insulin_glargine.png',
      'type': 'Acción prolongada',
      'onset': '1-2 horas',
      'peak': 'Sin pico definido',
      'duration': '20-24 horas',
      'administration': 'Subcutánea',
    },
    {
      'name': 'Insulina Detemir (Levemir)',
      'image': 'assets/images/insulin_nph.png', // Placeholder: Greenish
      'type': 'Acción prolongada',
      'onset': '1-2 horas',
      'peak': 'Mínimo o sin pico',
      'duration': '12-24 horas',
      'administration': 'Subcutánea',
    },
    {
      'name': 'Insulina Degludec (Tresiba)',
      'image': 'assets/images/insulin_nph.png', // Placeholder: Greenish
      'type': 'Acción ultraprolongada',
      'onset': '30-90 minutos',
      'peak': 'Sin pico',
      'duration': 'Más de 42 horas',
      'administration': 'Subcutánea',
    },
    {
      'name': 'Insulina 70/30 (Humulin 70/30)',
      'image': 'assets/images/insulin_regular.png', // Placeholder: Mix
      'type': 'Mezcla (70% NPH + 30% Regular)',
      'onset': '30-60 minutos',
      'peak': '2-12 horas (dual)',
      'duration': '18-24 horas',
      'administration': 'Subcutánea',
    },
    {
      'name': 'Insulina 50/50 (Humulin 50/50)',
      'image': 'assets/images/insulin_glargine.png', // Placeholder: Greyish
      'type': 'Mezcla (50% NPH + 50% Regular)',
      'onset': '30-60 minutos',
      'peak': '2-12 horas (dual)',
      'duration': '18-24 horas',
      'administration': 'Subcutánea',
    },
  ];
}
