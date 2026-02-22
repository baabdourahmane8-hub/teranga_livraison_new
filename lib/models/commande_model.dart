
class CommandeModel {
  final int? id;
  final String clientId;
  final String livreurId;
  final String typeCommande;
  final String depart;
  final String destination;
  final String description;
  final String modeLivraison;
  final String statut;
  final String dateCreation;

  CommandeModel({
    this.id,
    required this.clientId,
    required this.livreurId,
    required this.typeCommande,
    required this.depart,
    required this.destination,
    required this.description,
    required this.modeLivraison,
    required this.statut,
    required this.dateCreation,
  });

  ///  Objet → SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'client_id': clientId,
      'livreur_id': livreurId,
      'type_commande': typeCommande,
      'depart': depart,
      'destination': destination,
      'description': description,
      'mode_livraison': modeLivraison,
      'statut': statut,
      'date_creation': dateCreation,
    };
  }

  ///  SQLite → Objet
  factory CommandeModel.fromMap(Map<String, dynamic> map) {
    return CommandeModel(
      id: map['id'],
      clientId: map['client_id'],
      livreurId: map['livreur_id'],
      typeCommande: map['type_commande'],
      depart: map['depart'],
      destination: map['destination'],
      description: map['description'],
      modeLivraison: map['mode_livraison'],
      statut: map['statut'],
      dateCreation: map['date_creation'],
    );
  }
}
