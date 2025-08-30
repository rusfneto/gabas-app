import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class FormModel extends Equatable {
  final String? id;
  final String title;
  final String description;
  final DateTime expirationDate;

  const FormModel({
    this.id,
    required this.title,
    required this.description,
    required this.expirationDate,
  });

  factory FormModel.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return FormModel(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      expirationDate: (data['expirationDate'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'expirationDate': Timestamp.fromDate(expirationDate),
    };
  }

  @override
  List<Object?> get props => [id, title, description, expirationDate];
}
