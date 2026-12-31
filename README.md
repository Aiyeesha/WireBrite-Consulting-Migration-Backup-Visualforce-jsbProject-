# WireBrite – Visualforce to Lightning migration

[English](#english) · [Français](#français)

Prototype migrating two Salesforce Classic components to Lightning Experience: a Visualforce page rebuilt as a Lightning Web Component, and a JavaScript button rebuilt as an Aura quick action.

---

## English

### Context

EG Manufacture, a tapestry manufacturer, manages its leads and accounts in Salesforce Classic. Two customisations need to be rebuilt for Lightning Experience. This repository holds the original components and their Lightning replacements, side by side.

> **Project nature.** Training project (OpenClassrooms, French RNCP level 6 qualification) with a set scenario and starting components. It is a prototype of the two components, not a migration of the whole application, and it has never run in production.

### Before and after

| Need                                     | Salesforce Classic                                              | Lightning Experience                                                                         |
| ---------------------------------------- | --------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| Search the opportunities of an account   | `VFOpptSearchPage` (Visualforce), `OpportunitySearchController` | `accountOpportunitiesSearch` (LWC), `AccountOpportunitiesController`                         |
| Update the status of a lead in one click | `Update_Lead_Status` (JavaScript button)                        | `UpdateLeadStatus` (Aura), `LeadStatusController`, quick action `Update_Status_to_Contacted` |

### Technical notes

- **LWC search.** The Apex method is `cacheable=true` and called through `@wire`, so the list refreshes as the user types.
- **Lead status.** The quick action updates the record, refreshes the view, and shows a toast if the update fails.
- **Security.** All three controllers use `with sharing`, and search text is always passed as a bind variable. The original Visualforce controller concatenated it into the query, which allowed SOQL injection. It has been fixed here.

### Known limits

- No Apex or Jest tests are included.
- The controllers do not check object and field permissions (CRUD/FLS).
- If the search fails, the LWC only writes the error to the browser console.

### Try it

Requires the [Salesforce CLI](https://developer.salesforce.com/tools/salesforcecli) and a development org. The [setup manual](https://s3-eu-west-1.amazonaws.com/course.oc-static.com/projects/Salesforce_P7_FR/Manuel+d'installation+EG+Manufacturing+.pdf) (in French) describes the starting org.

```bash
git clone https://github.com/Aiyeesha/WireBrite-Consulting-Migration-Backup-Visualforce-jsbProject-.git wirebrite
cd wirebrite
sf org login web --alias wirebrite-dev
sf project deploy start --metadata ApexClass --metadata ApexPage --metadata AuraDefinitionBundle --metadata LightningComponentBundle --metadata QuickAction --target-org wirebrite-dev
```

Then, in Setup:

1. Add `accountOpportunitiesSearch` to the account record page in Lightning App Builder.
2. Add the "Update Status to Contacted" action to the lead page layout.

---

## Français

### Contexte

EG Manufacture, fabricant de tapisseries, gère ses leads et ses comptes dans Salesforce Classic. Deux développements spécifiques doivent être refaits pour Lightning Experience. Ce dépôt présente côte à côte les composants d'origine et leurs remplaçants Lightning.

> **Nature du projet.** Projet de formation (OpenClassrooms, titre RNCP niveau 6), dont le scénario et les composants de départ sont imposés. C'est un prototype des deux composants, pas une migration de toute l'application, et il n'a jamais été mis en production.

### Avant et après

| Besoin                                       | Salesforce Classic                                              | Lightning Experience                                                                          |
| -------------------------------------------- | --------------------------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Chercher les opportunités d'un compte        | `VFOpptSearchPage` (Visualforce), `OpportunitySearchController` | `accountOpportunitiesSearch` (LWC), `AccountOpportunitiesController`                          |
| Mettre à jour le statut d'un lead en un clic | `Update_Lead_Status` (bouton JavaScript)                        | `UpdateLeadStatus` (Aura), `LeadStatusController`, action rapide `Update_Status_to_Contacted` |

### Points techniques

- **Recherche en LWC.** La méthode Apex est `cacheable=true` et appelée par `@wire` : la liste se met à jour pendant la saisie.
- **Statut du lead.** L'action rapide modifie l'enregistrement, rafraîchit la vue et affiche une notification en cas d'échec.
- **Sécurité.** Les trois contrôleurs sont en `with sharing` et le texte recherché est toujours transmis par variable liée. Le contrôleur Visualforce d'origine l'insérait directement dans la requête, ce qui permettait une injection SOQL. Ce défaut est corrigé ici.

### Limites connues

- Aucun test Apex ou Jest n'est inclus.
- Les contrôleurs ne vérifient pas les droits sur les objets et les champs (CRUD/FLS).
- Si la recherche échoue, le LWC écrit seulement l'erreur dans la console du navigateur.

### Essayer

Il faut la [CLI Salesforce](https://developer.salesforce.com/tools/salesforcecli) et une org de développement. Le [manuel d'installation](https://s3-eu-west-1.amazonaws.com/course.oc-static.com/projects/Salesforce_P7_FR/Manuel+d'installation+EG+Manufacturing+.pdf) décrit l'org de départ.

Les commandes sont celles de la [partie anglaise](#try-it). Ensuite, dans Setup :

1. Ajoutez `accountOpportunitiesSearch` à la page d'enregistrement des comptes, dans Lightning App Builder.
2. Ajoutez l'action « Update Status to Contacted » à la présentation de page des leads.

---

## Author

**Aïcha Imène DAHOUMANE** · [@Aiyeesha](https://github.com/Aiyeesha)
