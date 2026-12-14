# MLD – Base de données de la clinique

Convention : clé primaire en premier, clés étrangères précédées de #.

- Service (id_service, nom, localisation)
- Medecin (id_medecin, nom, prenom, specialite, #id_service)
- Patient (id_patient, nom, prenom, date_naissance, sexe, telephone, adresse)
- RendezVous (id_rdv, date_heure, statut, motif, #id_medecin, #id_patient)
- Consultation (id_consultation, diagnostic, observations, tarif, #id_rdv)
- Medicament (id_medicament, nom, forme, dosage)
- Prescription (#id_consultation, #id_medicament, posologie)

## Règles appliquées

- Chaque entité du MCD devient une table, son identifiant devient la clé primaire.
- Association avec un côté 1,1 : clé étrangère dans la table côté 1,1.
- Association n,n (prescrit) : table Prescription, clé primaire composée des deux clés étrangères.
- Consultation.id_rdv est UNIQUE : un rendez-vous donne au plus une consultation (cardinalité 0,1).