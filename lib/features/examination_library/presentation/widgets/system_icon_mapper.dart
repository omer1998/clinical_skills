import 'package:flutter/material.dart';

/// Maps a clinical system's stable `iconKey` to a Material icon.
IconData iconForClinicalSystem(String iconKey) {
  return switch (iconKey) {
    'cardiovascular' => Icons.favorite_outline,
    'respiratory' => Icons.air_outlined,
    'abdominal' => Icons.medical_information_outlined,
    'neurological' => Icons.psychology_outlined,
    'musculoskeletal' => Icons.accessibility_new_outlined,
    'endocrine' => Icons.science_outlined,
    _ => Icons.local_hospital_outlined,
  };
}
