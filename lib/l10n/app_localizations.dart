import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @selectRole.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez votre rôle'**
  String get selectRole;

  /// No description provided for @client.
  ///
  /// In fr, this message translates to:
  /// **'Client'**
  String get client;

  /// No description provided for @clientRoleMsg.
  ///
  /// In fr, this message translates to:
  /// **'Particuliers ou entreprises souhaitant déplacer des marchandises.'**
  String get clientRoleMsg;

  /// No description provided for @drivers.
  ///
  /// In fr, this message translates to:
  /// **'Conducteurs'**
  String get drivers;

  /// No description provided for @driverRoleMsg.
  ///
  /// In fr, this message translates to:
  /// **'Propriétaires de camions utilitaires (indépendants ou affiliés).'**
  String get driverRoleMsg;

  /// No description provided for @beginTitle.
  ///
  /// In fr, this message translates to:
  /// **'La garantie pour vos expéditions sans stress'**
  String get beginTitle;

  /// No description provided for @beginTitleDriver.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez votre livraison et prenez le volant'**
  String get beginTitleDriver;

  /// No description provided for @beginSubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouvez un utilitaire parfaitement adapté à vos besoins : choisissez votre destination, nous nous occupons du reste'**
  String get beginSubTitle;

  /// No description provided for @beginSubTitleDriver.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez vos courses, roulez quand vous voulez, et gagnez à votre rythme.'**
  String get beginSubTitleDriver;

  /// No description provided for @dragToBegin.
  ///
  /// In fr, this message translates to:
  /// **'Glissez pour commencer'**
  String get dragToBegin;

  /// No description provided for @userAccountCreation.
  ///
  /// In fr, this message translates to:
  /// **'Création de compte utilisateur'**
  String get userAccountCreation;

  /// No description provided for @name.
  ///
  /// In fr, this message translates to:
  /// **'Nom'**
  String get name;

  /// No description provided for @firstNameS.
  ///
  /// In fr, this message translates to:
  /// **'Prénom(s)'**
  String get firstNameS;

  /// No description provided for @email.
  ///
  /// In fr, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @phone.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone'**
  String get phone;

  /// No description provided for @phoneNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro de téléphone'**
  String get phoneNumber;

  /// No description provided for @password.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get password;

  /// No description provided for @createMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get createMyAccount;

  /// No description provided for @or.
  ///
  /// In fr, this message translates to:
  /// **'ou'**
  String get or;

  /// No description provided for @continuousWithGoogle.
  ///
  /// In fr, this message translates to:
  /// **'Continuer avec Google'**
  String get continuousWithGoogle;

  /// No description provided for @alreadyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà un compte ?'**
  String get alreadyAccount;

  /// No description provided for @login.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous !'**
  String get login;

  /// No description provided for @termPart1.
  ///
  /// In fr, this message translates to:
  /// **'En créant votre compte, vous acceptez les'**
  String get termPart1;

  /// No description provided for @usingTermes.
  ///
  /// In fr, this message translates to:
  /// **'Termes d\'utilisations'**
  String get usingTermes;

  /// No description provided for @and.
  ///
  /// In fr, this message translates to:
  /// **'et'**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Politiques de confidentialité'**
  String get privacyPolicy;

  /// No description provided for @termPart2.
  ///
  /// In fr, this message translates to:
  /// **'de TransPlusConnect.'**
  String get termPart2;

  /// No description provided for @verifYourMails.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier vos mails'**
  String get verifYourMails;

  /// No description provided for @codeSend.
  ///
  /// In fr, this message translates to:
  /// **'Un code à 05 chiffres vient d\'être envoyé à l\'adresse'**
  String get codeSend;

  /// No description provided for @codeNotReceive.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas eu de code ?'**
  String get codeNotReceive;

  /// No description provided for @resend.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code'**
  String get resend;

  /// No description provided for @verifCode.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier le code'**
  String get verifCode;

  /// No description provided for @emailVerifSuccessfully.
  ///
  /// In fr, this message translates to:
  /// **'Votre adresse email est vérifié avec succès'**
  String get emailVerifSuccessfully;

  /// No description provided for @beginApp.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez commencer votre expérience avec TransPlusConnect'**
  String get beginApp;

  /// No description provided for @continuous.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continuous;

  /// No description provided for @connection.
  ///
  /// In fr, this message translates to:
  /// **'Connexion'**
  String get connection;

  /// No description provided for @forgetPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe oublié ?'**
  String get forgetPassword;

  /// No description provided for @connect.
  ///
  /// In fr, this message translates to:
  /// **'Me connecter'**
  String get connect;

  /// No description provided for @notHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas encore de compte ?'**
  String get notHaveAccount;

  /// No description provided for @createAccount.
  ///
  /// In fr, this message translates to:
  /// **'Créez-en un !'**
  String get createAccount;

  /// No description provided for @forgetPasswordMsg.
  ///
  /// In fr, this message translates to:
  /// **'Entrer votre adresse mail. Nous vous enverrons un code pour vous authentifier'**
  String get forgetPasswordMsg;

  /// No description provided for @sendMeCode.
  ///
  /// In fr, this message translates to:
  /// **'M\'envoyer le code'**
  String get sendMeCode;

  /// No description provided for @changingPassword.
  ///
  /// In fr, this message translates to:
  /// **'Modification de mot de passe'**
  String get changingPassword;

  /// No description provided for @changingPasswordMsg.
  ///
  /// In fr, this message translates to:
  /// **'Créez un nouveau mot de passe que vous utilisez pour vous connecter'**
  String get changingPasswordMsg;

  /// No description provided for @confirmPassword.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer le mot de passe'**
  String get confirmPassword;

  /// No description provided for @createPassword.
  ///
  /// In fr, this message translates to:
  /// **'Créer le mot de passe'**
  String get createPassword;

  /// No description provided for @home.
  ///
  /// In fr, this message translates to:
  /// **'Accueil'**
  String get home;

  /// No description provided for @orders.
  ///
  /// In fr, this message translates to:
  /// **'Commandes'**
  String get orders;

  /// No description provided for @profile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get profile;

  /// No description provided for @helloUser.
  ///
  /// In fr, this message translates to:
  /// **'Hello {user} !'**
  String helloUser(Object user);

  /// No description provided for @appSlogan.
  ///
  /// In fr, this message translates to:
  /// **'TransPlusConnecte pour vos expéditions sans stress'**
  String get appSlogan;

  /// No description provided for @promoStarter.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficier de {percent}% de réduction sur votre première expédition'**
  String promoStarter(Object percent);

  /// No description provided for @get.
  ///
  /// In fr, this message translates to:
  /// **'Obtenir'**
  String get get;

  /// No description provided for @newOrder.
  ///
  /// In fr, this message translates to:
  /// **'Nouvelle commande'**
  String get newOrder;

  /// No description provided for @followWare.
  ///
  /// In fr, this message translates to:
  /// **'Suivi de marchandise'**
  String get followWare;

  /// No description provided for @noDeliveryActive.
  ///
  /// In fr, this message translates to:
  /// **'Aucune livraison active'**
  String get noDeliveryActive;

  /// No description provided for @deliveriesActives.
  ///
  /// In fr, this message translates to:
  /// **'Livraisons actives'**
  String get deliveriesActives;

  /// No description provided for @seeAll.
  ///
  /// In fr, this message translates to:
  /// **'Voir tout'**
  String get seeAll;

  /// No description provided for @id.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant'**
  String get id;

  /// No description provided for @inAttent.
  ///
  /// In fr, this message translates to:
  /// **'En attente'**
  String get inAttent;

  /// No description provided for @accepted.
  ///
  /// In fr, this message translates to:
  /// **'Acceptée'**
  String get accepted;

  /// No description provided for @inRoad.
  ///
  /// In fr, this message translates to:
  /// **'En chemin'**
  String get inRoad;

  /// No description provided for @recover.
  ///
  /// In fr, this message translates to:
  /// **'Récupérée'**
  String get recover;

  /// No description provided for @inProgess.
  ///
  /// In fr, this message translates to:
  /// **'En cours'**
  String get inProgess;

  /// No description provided for @delivered.
  ///
  /// In fr, this message translates to:
  /// **'Livrée'**
  String get delivered;

  /// No description provided for @estimatedOncomingHour.
  ///
  /// In fr, this message translates to:
  /// **'Heure d\'arrivée estimée'**
  String get estimatedOncomingHour;

  /// No description provided for @withdrawalPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de retrait'**
  String get withdrawalPoint;

  /// No description provided for @depositPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de dépôt'**
  String get depositPoint;

  /// No description provided for @transporter.
  ///
  /// In fr, this message translates to:
  /// **'Transporteur'**
  String get transporter;

  /// No description provided for @deliveriesHistory.
  ///
  /// In fr, this message translates to:
  /// **'Historique des livraisons'**
  String get deliveriesHistory;

  /// No description provided for @all.
  ///
  /// In fr, this message translates to:
  /// **'Tous'**
  String get all;

  /// No description provided for @orderDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails de commande'**
  String get orderDetails;

  /// No description provided for @packageDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails de la commande'**
  String get packageDetails;

  /// No description provided for @nature.
  ///
  /// In fr, this message translates to:
  /// **'Nature'**
  String get nature;

  /// No description provided for @additionnalDescription.
  ///
  /// In fr, this message translates to:
  /// **'Description additionnelle'**
  String get additionnalDescription;

  /// No description provided for @history.
  ///
  /// In fr, this message translates to:
  /// **'Historique'**
  String get history;

  /// No description provided for @created.
  ///
  /// In fr, this message translates to:
  /// **'Créée'**
  String get created;

  /// No description provided for @edit.
  ///
  /// In fr, this message translates to:
  /// **'Éditer'**
  String get edit;

  /// No description provided for @user_info.
  ///
  /// In fr, this message translates to:
  /// **'Mes informations'**
  String get user_info;

  /// No description provided for @myOrders.
  ///
  /// In fr, this message translates to:
  /// **'Mes commandes'**
  String get myOrders;

  /// No description provided for @myNotifications.
  ///
  /// In fr, this message translates to:
  /// **'Mes notifications'**
  String get myNotifications;

  /// No description provided for @support.
  ///
  /// In fr, this message translates to:
  /// **'Aide & assistance'**
  String get support;

  /// No description provided for @privacy_policy.
  ///
  /// In fr, this message translates to:
  /// **'Politiques de confidentialités'**
  String get privacy_policy;

  /// No description provided for @authYourAccount.
  ///
  /// In fr, this message translates to:
  /// **'Authentifier votre compte conducteur TransPlusConnect'**
  String get authYourAccount;

  /// No description provided for @authYourAccountMsg.
  ///
  /// In fr, this message translates to:
  /// **'Nous avons besoin d’authentifier votre compte pour votre sécurité et celle de nos clients.'**
  String get authYourAccountMsg;

  /// No description provided for @beginAuth.
  ///
  /// In fr, this message translates to:
  /// **'Commencer l\'authentification'**
  String get beginAuth;

  /// No description provided for @docsID.
  ///
  /// In fr, this message translates to:
  /// **'Documents d\'identité'**
  String get docsID;

  /// No description provided for @cniOrPassport.
  ///
  /// In fr, this message translates to:
  /// **'Carte nationale d’identité ou passport valide'**
  String get cniOrPassport;

  /// No description provided for @importCniOrPassport.
  ///
  /// In fr, this message translates to:
  /// **'Importer votre carte nationale d’identité ou votre passport valide'**
  String get importCniOrPassport;

  /// No description provided for @importFilesHere.
  ///
  /// In fr, this message translates to:
  /// **'Importez vos fichiers ici.'**
  String get importFilesHere;

  /// No description provided for @importImagesHere.
  ///
  /// In fr, this message translates to:
  /// **'Importez vos images ici.'**
  String get importImagesHere;

  /// No description provided for @photoID.
  ///
  /// In fr, this message translates to:
  /// **'Photo d’identité numérique ou photo récente'**
  String get photoID;

  /// No description provided for @importPhotoID.
  ///
  /// In fr, this message translates to:
  /// **'Importer une photo numérique ou une photo récente pour reconnaissance faciale'**
  String get importPhotoID;

  /// No description provided for @next.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get next;

  /// No description provided for @docsCar.
  ///
  /// In fr, this message translates to:
  /// **'Documents du véhicule'**
  String get docsCar;

  /// No description provided for @carCard.
  ///
  /// In fr, this message translates to:
  /// **'Carte grise du véhicule'**
  String get carCard;

  /// No description provided for @importCarCard.
  ///
  /// In fr, this message translates to:
  /// **'Importer la carte grise de votre véhicule. Nous vérifierons s’il est adapté aux transports'**
  String get importCarCard;

  /// No description provided for @assuranceAndTransport.
  ///
  /// In fr, this message translates to:
  /// **'Assurance RC Pro et transport'**
  String get assuranceAndTransport;

  /// No description provided for @importAssuranceAndTransport.
  ///
  /// In fr, this message translates to:
  /// **'Importer votre assurance RC et transport. Pour protection des clients et des marchandises transportées.'**
  String get importAssuranceAndTransport;

  /// No description provided for @techControle.
  ///
  /// In fr, this message translates to:
  /// **'Contrôle technique à jour'**
  String get techControle;

  /// No description provided for @importTechControle.
  ///
  /// In fr, this message translates to:
  /// **'Importer votre contrôle technique à jour. Pour protection des clients et des marchandises transportées.'**
  String get importTechControle;

  /// No description provided for @docsPro.
  ///
  /// In fr, this message translates to:
  /// **'Documents professionnels'**
  String get docsPro;

  /// No description provided for @permitDrive.
  ///
  /// In fr, this message translates to:
  /// **'Permis de conduit'**
  String get permitDrive;

  /// No description provided for @permitBuild.
  ///
  /// In fr, this message translates to:
  /// **'Permis de construire'**
  String get permitBuild;

  /// No description provided for @importPermitDrive.
  ///
  /// In fr, this message translates to:
  /// **'Importer votre permis de conduit'**
  String get importPermitDrive;

  /// No description provided for @nbSIRET.
  ///
  /// In fr, this message translates to:
  /// **'Numéro SIRET'**
  String get nbSIRET;

  /// No description provided for @importNbSIRET.
  ///
  /// In fr, this message translates to:
  /// **'Importer votre numéro SIRET pour la vérification de votre statut d’auto-entrepreneur'**
  String get importNbSIRET;

  /// No description provided for @enterNbSIRET.
  ///
  /// In fr, this message translates to:
  /// **'Entrez votre numéro SIRET'**
  String get enterNbSIRET;

  /// No description provided for @infosBank.
  ///
  /// In fr, this message translates to:
  /// **'Informations bancaires ?'**
  String get infosBank;

  /// No description provided for @permitBuildMsg.
  ///
  /// In fr, this message translates to:
  /// **'Afin de pouvoir visualiser les commandes disponibles sur l’application, nous avons besoin d’authentifier votre commande pour votre sécurité et celle de nos clients'**
  String get permitBuildMsg;

  /// No description provided for @nbSIRETMsg.
  ///
  /// In fr, this message translates to:
  /// **'Afin de pouvoir visualiser les commandes disponibles sur l’application, nous avons besoin d’authentifier votre commande pour votre sécurité et celle de nos clients'**
  String get nbSIRETMsg;

  /// No description provided for @authMyAccount.
  ///
  /// In fr, this message translates to:
  /// **'Authentifier mon compte'**
  String get authMyAccount;

  /// No description provided for @infosInPending.
  ///
  /// In fr, this message translates to:
  /// **'Vos informations sont en cours de vérification'**
  String get infosInPending;

  /// No description provided for @infosInPendingMsg.
  ///
  /// In fr, this message translates to:
  /// **'Nous vous tiendrons informé de son évolution. En attendant, vous pouvez voir les annonces.'**
  String get infosInPendingMsg;

  /// No description provided for @getFiles.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir mes fichiers'**
  String get getFiles;

  /// No description provided for @resetPasswordCodeSent.
  ///
  /// In fr, this message translates to:
  /// **'Code de réinitialisation envoyé. Vérifiez votre email.'**
  String get resetPasswordCodeSent;

  /// No description provided for @errorOccurred.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur s\'est produite, veuillez réessayer'**
  String get errorOccurred;

  /// No description provided for @enterValidEmail.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez fournir un email valide'**
  String get enterValidEmail;

  /// No description provided for @changeMade.
  ///
  /// In fr, this message translates to:
  /// **'Changement éffectué'**
  String get changeMade;

  /// No description provided for @enterValidPassword.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins six (06) caratères'**
  String get enterValidPassword;

  /// No description provided for @loggedIn.
  ///
  /// In fr, this message translates to:
  /// **'Connexion réussi'**
  String get loggedIn;

  /// No description provided for @connectionFailed.
  ///
  /// In fr, this message translates to:
  /// **'Echec de la connexion, veuillez réessayer'**
  String get connectionFailed;

  /// No description provided for @authSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Authentification réussi'**
  String get authSuccess;

  /// No description provided for @sentVerificationMail.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez reçu un mail de vérification'**
  String get sentVerificationMail;

  /// No description provided for @registerFailed.
  ///
  /// In fr, this message translates to:
  /// **'Echec de l\'inscription, veuillez réessayer'**
  String get registerFailed;

  /// No description provided for @verificationDone.
  ///
  /// In fr, this message translates to:
  /// **'Vérification réussi'**
  String get verificationDone;

  /// No description provided for @verificationFailed.
  ///
  /// In fr, this message translates to:
  /// **'Echec de la vérification'**
  String get verificationFailed;

  /// No description provided for @emailSent.
  ///
  /// In fr, this message translates to:
  /// **'Email envoyé'**
  String get emailSent;

  /// No description provided for @required.
  ///
  /// In fr, this message translates to:
  /// **'Champs requis'**
  String get required;

  /// No description provided for @enterValidPhone.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez fournir un numéro de téléphone valide'**
  String get enterValidPhone;

  /// No description provided for @wrongPassword.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect'**
  String get wrongPassword;

  /// No description provided for @invalidCode.
  ///
  /// In fr, this message translates to:
  /// **'Code invalide'**
  String get invalidCode;

  /// No description provided for @noOrderInWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commande en attente'**
  String get noOrderInWaiting;

  /// No description provided for @ordersInWaiting.
  ///
  /// In fr, this message translates to:
  /// **'Commandes en attente'**
  String get ordersInWaiting;

  /// No description provided for @lastUpdate.
  ///
  /// In fr, this message translates to:
  /// **'Dernières mise à jour {timeAgo}'**
  String lastUpdate(Object timeAgo);

  /// No description provided for @immediate.
  ///
  /// In fr, this message translates to:
  /// **'Immédiate'**
  String get immediate;

  /// No description provided for @reservation.
  ///
  /// In fr, this message translates to:
  /// **'Réservation'**
  String get reservation;

  /// No description provided for @accepte.
  ///
  /// In fr, this message translates to:
  /// **'Accepter'**
  String get accepte;

  /// No description provided for @helpToChargeDecharge.
  ///
  /// In fr, this message translates to:
  /// **'Aide au déchargement/chargement'**
  String get helpToChargeDecharge;

  /// No description provided for @nbEtages.
  ///
  /// In fr, this message translates to:
  /// **'Nombre d\'étages'**
  String get nbEtages;

  /// No description provided for @yes.
  ///
  /// In fr, this message translates to:
  /// **'Oui'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In fr, this message translates to:
  /// **'Non'**
  String get no;

  /// No description provided for @orderDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Votre commande vient d\'être livrée'**
  String get orderDelivered;

  /// No description provided for @orderDeliveredMsg.
  ///
  /// In fr, this message translates to:
  /// **'Prenez un moment pour noter la livraison'**
  String get orderDeliveredMsg;

  /// No description provided for @addOpinion.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez un avis'**
  String get addOpinion;

  /// No description provided for @submit.
  ///
  /// In fr, this message translates to:
  /// **'Soumettre'**
  String get submit;

  /// No description provided for @orderNoGet.
  ///
  /// In fr, this message translates to:
  /// **'Je n\'ai pas reçu ma commande'**
  String get orderNoGet;

  /// No description provided for @slideToAccept.
  ///
  /// In fr, this message translates to:
  /// **'Glisser pour accepter'**
  String get slideToAccept;

  /// No description provided for @slideToGet.
  ///
  /// In fr, this message translates to:
  /// **'En route pour la récupération'**
  String get slideToGet;

  /// No description provided for @slideToReceive.
  ///
  /// In fr, this message translates to:
  /// **'Colis Récupéré'**
  String get slideToReceive;

  /// No description provided for @slideToDelivered.
  ///
  /// In fr, this message translates to:
  /// **'Colis livré !!!'**
  String get slideToDelivered;

  /// No description provided for @noAccountFound.
  ///
  /// In fr, this message translates to:
  /// **'Aucun compte n\'est associé à ce mail'**
  String get noAccountFound;

  /// No description provided for @rib.
  ///
  /// In fr, this message translates to:
  /// **'votre IBAN'**
  String get rib;

  /// No description provided for @ribMsg.
  ///
  /// In fr, this message translates to:
  /// **'Afin de pouvoir vous faire des virements bancaires, veuillez bien entrer votre IBAN'**
  String get ribMsg;

  /// No description provided for @enterRIB.
  ///
  /// In fr, this message translates to:
  /// **'Entrer votre IBAN'**
  String get enterRIB;

  /// No description provided for @driverAuthSubmitSuccessfully.
  ///
  /// In fr, this message translates to:
  /// **'Vos informations pour devenir conducteur ont été soumis avec succès !!!'**
  String get driverAuthSubmitSuccessfully;

  /// No description provided for @makeAsRead.
  ///
  /// In fr, this message translates to:
  /// **'Marquer comme lu'**
  String get makeAsRead;

  /// No description provided for @deleteAll.
  ///
  /// In fr, this message translates to:
  /// **'Tout supprimer'**
  String get deleteAll;

  /// No description provided for @noNotification.
  ///
  /// In fr, this message translates to:
  /// **'Aucune notificaton pour le moment'**
  String get noNotification;

  /// No description provided for @approve.
  ///
  /// In fr, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @decline.
  ///
  /// In fr, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @notificationDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails de notification'**
  String get notificationDetails;

  /// No description provided for @logout.
  ///
  /// In fr, this message translates to:
  /// **'Déconnexion'**
  String get logout;

  /// No description provided for @paymentMethod.
  ///
  /// In fr, this message translates to:
  /// **'Moyen de paiement'**
  String get paymentMethod;

  /// No description provided for @transactionsHist.
  ///
  /// In fr, this message translates to:
  /// **'Historique des transactions'**
  String get transactionsHist;

  /// No description provided for @facturesGet.
  ///
  /// In fr, this message translates to:
  /// **'Factures reçus'**
  String get facturesGet;

  /// No description provided for @save.
  ///
  /// In fr, this message translates to:
  /// **'Sauvegarder'**
  String get save;

  /// No description provided for @changePW.
  ///
  /// In fr, this message translates to:
  /// **'Changer le mot de passe'**
  String get changePW;

  /// No description provided for @modifi.
  ///
  /// In fr, this message translates to:
  /// **'Modifier'**
  String get modifi;

  /// No description provided for @deleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Suppression de compte'**
  String get deleteAccount;

  /// No description provided for @deleteAccountMsg.
  ///
  /// In fr, this message translates to:
  /// **'Toutes les données seront supprimées permanement.'**
  String get deleteAccountMsg;

  /// No description provided for @delete.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get delete;

  /// No description provided for @disconnexion.
  ///
  /// In fr, this message translates to:
  /// **'Me déconnecter'**
  String get disconnexion;

  /// No description provided for @lastPW.
  ///
  /// In fr, this message translates to:
  /// **'Ancien mot de passe'**
  String get lastPW;

  /// No description provided for @newPW.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau mot de passe'**
  String get newPW;

  /// No description provided for @accountPending.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte est en cours d\'authentification'**
  String get accountPending;

  /// No description provided for @accountPendingMsg.
  ///
  /// In fr, this message translates to:
  /// **'Vos informations sont en coursde vérification. Vous recevrez une notification dès que tout est prêt !'**
  String get accountPendingMsg;

  /// No description provided for @weekGain.
  ///
  /// In fr, this message translates to:
  /// **'Revenus générés cette semaine'**
  String get weekGain;

  /// No description provided for @logoutMsg.
  ///
  /// In fr, this message translates to:
  /// **'voulez-vous vraiment vous déconnecter ?'**
  String get logoutMsg;

  /// No description provided for @cancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get cancel;

  /// No description provided for @userInfosChangeSuccessfull.
  ///
  /// In fr, this message translates to:
  /// **'Mise à jour de vos informations éffectuée avec succès'**
  String get userInfosChangeSuccessfull;

  /// No description provided for @accountNotValidated.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte n\'est pas encore validé'**
  String get accountNotValidated;

  /// No description provided for @loadingInProgress.
  ///
  /// In fr, this message translates to:
  /// **'En cours ...'**
  String get loadingInProgress;

  /// No description provided for @stepProgress.
  ///
  /// In fr, this message translates to:
  /// **'{step}/4'**
  String stepProgress(Object step);

  /// No description provided for @stepOneTitle.
  ///
  /// In fr, this message translates to:
  /// **'Point de départ et destination'**
  String get stepOneTitle;

  /// No description provided for @stepTwoTitle.
  ///
  /// In fr, this message translates to:
  /// **'Détails du colis'**
  String get stepTwoTitle;

  /// No description provided for @stepThreeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get stepThreeTitle;

  /// No description provided for @stepFourTitle.
  ///
  /// In fr, this message translates to:
  /// **'Récapitulatif de la livraison'**
  String get stepFourTitle;

  /// No description provided for @defineStartEnd.
  ///
  /// In fr, this message translates to:
  /// **'Définissez le point de départ et la destination de votre colis'**
  String get defineStartEnd;

  /// No description provided for @currentLocation.
  ///
  /// In fr, this message translates to:
  /// **'Ma position actuelle'**
  String get currentLocation;

  /// No description provided for @chooseDestination.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la destination'**
  String get chooseDestination;

  /// No description provided for @pleaseSelectAddresses.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez choisir les adresses de départ et de destination'**
  String get pleaseSelectAddresses;

  /// No description provided for @distance.
  ///
  /// In fr, this message translates to:
  /// **'Distance'**
  String get distance;

  /// No description provided for @priceEstimation.
  ///
  /// In fr, this message translates to:
  /// **'Estimation du prix'**
  String get priceEstimation;

  /// No description provided for @chooseDropoff.
  ///
  /// In fr, this message translates to:
  /// **'Choisir la destination'**
  String get chooseDropoff;

  /// No description provided for @chooseBothAddresses.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez choisir les adresses de départ et de destination'**
  String get chooseBothAddresses;

  /// No description provided for @estimatedDistance.
  ///
  /// In fr, this message translates to:
  /// **'Distance estimée'**
  String get estimatedDistance;

  /// No description provided for @estimatedPrice.
  ///
  /// In fr, this message translates to:
  /// **'Estimation du prix'**
  String get estimatedPrice;

  /// No description provided for @box.
  ///
  /// In fr, this message translates to:
  /// **'Entrez les détails descriptifs de votre colis'**
  String get box;

  /// No description provided for @departPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de départ'**
  String get departPoint;

  /// No description provided for @dropoffPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de destination'**
  String get dropoffPoint;

  /// No description provided for @continueButton.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get continueButton;

  /// No description provided for @notSpecified.
  ///
  /// In fr, this message translates to:
  /// **'Non spécifié'**
  String get notSpecified;

  /// No description provided for @height.
  ///
  /// In fr, this message translates to:
  /// **'Hauteur :'**
  String get height;

  /// No description provided for @length.
  ///
  /// In fr, this message translates to:
  /// **'Longueur :'**
  String get length;

  /// No description provided for @width.
  ///
  /// In fr, this message translates to:
  /// **'Largeur :'**
  String get width;

  /// No description provided for @payment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement'**
  String get payment;

  /// No description provided for @deliveryCost.
  ///
  /// In fr, this message translates to:
  /// **'Coût de la livraison'**
  String get deliveryCost;

  /// No description provided for @totalPayment.
  ///
  /// In fr, this message translates to:
  /// **'Paiement total'**
  String get totalPayment;

  /// No description provided for @logStepArrived.
  ///
  /// In fr, this message translates to:
  /// **'Je suis venu ici'**
  String get logStepArrived;

  /// No description provided for @paymentSuccessToast.
  ///
  /// In fr, this message translates to:
  /// **'Paiement effectué avec succès'**
  String get paymentSuccessToast;

  /// No description provided for @paymentInitError.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur s\'est produite lors de l\'initialisation du paiement'**
  String get paymentInitError;

  /// No description provided for @natureQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Quelle est la nature de votre colis ? (plusieurs choix sont possibles)'**
  String get natureQuestion;

  /// No description provided for @searchPlaceholder.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher'**
  String get searchPlaceholder;

  /// No description provided for @back.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get back;

  /// No description provided for @forward.
  ///
  /// In fr, this message translates to:
  /// **'Suivant'**
  String get forward;

  /// No description provided for @recoveryAddress.
  ///
  /// In fr, this message translates to:
  /// **'Point de départ'**
  String get recoveryAddress;

  /// No description provided for @destinationPointAddress.
  ///
  /// In fr, this message translates to:
  /// **'Destination'**
  String get destinationPointAddress;

  /// No description provided for @maxPhotosMessage.
  ///
  /// In fr, this message translates to:
  /// **'Vous pouvez ajouter au maximum deux photos.'**
  String get maxPhotosMessage;

  /// No description provided for @imageTooLarge.
  ///
  /// In fr, this message translates to:
  /// **'L\'image dépasse 2 Mo'**
  String get imageTooLarge;

  /// No description provided for @reservationDatePastError.
  ///
  /// In fr, this message translates to:
  /// **'La date de réservation ne peut pas être dans le passé'**
  String get reservationDatePastError;

  /// No description provided for @categoryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Catégorie'**
  String get categoryLabel;

  /// No description provided for @natureLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nature'**
  String get natureLabel;

  /// No description provided for @confirmAndPay.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer et payer'**
  String get confirmAndPay;

  /// No description provided for @description.
  ///
  /// In fr, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @dayTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure du jour'**
  String get dayTime;

  /// No description provided for @recoveryDate.
  ///
  /// In fr, this message translates to:
  /// **'Date de récupération'**
  String get recoveryDate;

  /// No description provided for @recoveryDateTime.
  ///
  /// In fr, this message translates to:
  /// **'Date & heure de récupération'**
  String get recoveryDateTime;

  /// No description provided for @scheduleOrder.
  ///
  /// In fr, this message translates to:
  /// **'Planifier cette commande'**
  String get scheduleOrder;

  /// No description provided for @floorNumberLabel.
  ///
  /// In fr, this message translates to:
  /// **'Nombre d\'étage sans ascenseur à gravir'**
  String get floorNumberLabel;

  /// No description provided for @camera.
  ///
  /// In fr, this message translates to:
  /// **'Caméra'**
  String get camera;

  /// No description provided for @browse.
  ///
  /// In fr, this message translates to:
  /// **'Parcourir'**
  String get browse;

  /// No description provided for @maxPhotos.
  ///
  /// In fr, this message translates to:
  /// **'Deux photos maximum'**
  String get maxPhotos;

  /// No description provided for @add.
  ///
  /// In fr, this message translates to:
  /// **'Ajouter'**
  String get add;

  /// No description provided for @dimensionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Dimensions approximatives des objets les plus grands-(cm)'**
  String get dimensionsTitle;

  /// No description provided for @volumeRange.
  ///
  /// In fr, this message translates to:
  /// **'Plage du volume'**
  String get volumeRange;

  /// No description provided for @estimatedVolume.
  ///
  /// In fr, this message translates to:
  /// **'Volume total estimé'**
  String get estimatedVolume;

  /// No description provided for @estimatedWeightRange.
  ///
  /// In fr, this message translates to:
  /// **'Plage du poids estimé'**
  String get estimatedWeightRange;

  /// No description provided for @estimatedWeight.
  ///
  /// In fr, this message translates to:
  /// **'Poids total estimé'**
  String get estimatedWeight;

  /// No description provided for @reservationFieldsMissing.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez remplir les champs de réservation'**
  String get reservationFieldsMissing;

  /// No description provided for @weightAndPhotoRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez renseigner le poids et ajouter au moins une photo'**
  String get weightAndPhotoRequired;

  /// No description provided for @volumeRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner le volume du colis'**
  String get volumeRequired;

  /// No description provided for @elementRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner au moins un élément'**
  String get elementRequired;

  /// No description provided for @natureRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez sélectionner la nature du colis'**
  String get natureRequired;

  /// No description provided for @descriptionRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez fournir la description du colis'**
  String get descriptionRequired;

  /// No description provided for @additionalDescription.
  ///
  /// In fr, this message translates to:
  /// **'Entrez toute description additionnelle ou vos instructions de livraison'**
  String get additionalDescription;

  /// No description provided for @parcelDetails.
  ///
  /// In fr, this message translates to:
  /// **'Détails du colis'**
  String get parcelDetails;

  /// No description provided for @retraitPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de retrait'**
  String get retraitPoint;

  /// No description provided for @dropPoint.
  ///
  /// In fr, this message translates to:
  /// **'Point de dépôt'**
  String get dropPoint;

  /// No description provided for @elements.
  ///
  /// In fr, this message translates to:
  /// **'Élément(s)'**
  String get elements;

  /// No description provided for @volume.
  ///
  /// In fr, this message translates to:
  /// **'Volume:'**
  String get volume;

  /// No description provided for @pickupTime.
  ///
  /// In fr, this message translates to:
  /// **'Heure de récupération'**
  String get pickupTime;

  /// No description provided for @date.
  ///
  /// In fr, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @additionalDescriptionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Description additionnelle:'**
  String get additionalDescriptionLabel;

  /// No description provided for @floorNumber.
  ///
  /// In fr, this message translates to:
  /// **'Nombre d\'étage:'**
  String get floorNumber;

  /// No description provided for @helpLoadingUnloading.
  ///
  /// In fr, this message translates to:
  /// **'Aide au déchargement/chargement'**
  String get helpLoadingUnloading;

  /// No description provided for @weight.
  ///
  /// In fr, this message translates to:
  /// **'Poids'**
  String get weight;

  /// No description provided for @imageWarning.
  ///
  /// In fr, this message translates to:
  /// **'Png et jpeg supportés - 3 mb'**
  String get imageWarning;

  /// No description provided for @specifyOtherElements.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez spécifier les autres éléments'**
  String get specifyOtherElements;

  /// No description provided for @otherElementsRequired.
  ///
  /// In fr, this message translates to:
  /// **'Spécifiez les autres éléments'**
  String get otherElementsRequired;

  /// No description provided for @separateElementsWithComma.
  ///
  /// In fr, this message translates to:
  /// **'Séparer les éléments par une virgule'**
  String get separateElementsWithComma;

  /// No description provided for @natureOfParcel.
  ///
  /// In fr, this message translates to:
  /// **'Nature du colis'**
  String get natureOfParcel;

  /// No description provided for @others.
  ///
  /// In fr, this message translates to:
  /// **'Autres:'**
  String get others;

  /// No description provided for @deliveryRouteEstimated.
  ///
  /// In fr, this message translates to:
  /// **'Durée de livraison estimée'**
  String get deliveryRouteEstimated;

  /// No description provided for @termsAndCondition.
  ///
  /// In fr, this message translates to:
  /// **'Condition d\'utilisation '**
  String get termsAndCondition;

  /// No description provided for @chooseImage.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une image'**
  String get chooseImage;

  /// No description provided for @useCamera.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser la caméra'**
  String get useCamera;

  /// No description provided for @profileUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Votre image de profil a été mis à jour avec succès'**
  String get profileUpdated;

  /// No description provided for @chooseFromGallery.
  ///
  /// In fr, this message translates to:
  /// **'Choisir depuis la galerie'**
  String get chooseFromGallery;

  /// No description provided for @emailAlreadyUsed.
  ///
  /// In fr, this message translates to:
  /// **'Mail déja en cours d\'utilisation'**
  String get emailAlreadyUsed;

  /// No description provided for @prepareDocuments.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez préparer les informations et documents suivants avant de commencer :'**
  String get prepareDocuments;

  /// No description provided for @addressDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Adresse complète (ligne 1, ligne 2, etc.)'**
  String get addressDoc;

  /// No description provided for @siretDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Numéro SIRET'**
  String get siretDoc;

  /// No description provided for @identityDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Carte d\'identité (recto et verso)'**
  String get identityDoc;

  /// No description provided for @pictureDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Photo d\'identité récente'**
  String get pictureDoc;

  /// No description provided for @drivingLicenseDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Permis de conduire'**
  String get drivingLicenseDoc;

  /// No description provided for @grayCardDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Carte grise du véhicule'**
  String get grayCardDoc;

  /// No description provided for @rcProDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Attestation RC professionnelle'**
  String get rcProDoc;

  /// No description provided for @technicalControlDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Contrôle technique du véhicule'**
  String get technicalControlDoc;

  /// No description provided for @bankAccountDoc.
  ///
  /// In fr, this message translates to:
  /// **'- Numéro de compte bancaire (IBAN)'**
  String get bankAccountDoc;

  /// No description provided for @idCardFrontFace.
  ///
  /// In fr, this message translates to:
  /// **'Face avant de votre carte d\'identité nationale ou passport valide'**
  String get idCardFrontFace;

  /// No description provided for @importIdCardFrontFace.
  ///
  /// In fr, this message translates to:
  /// **'Importer le face avant de votre carte d\'identité nationale ou passport valide'**
  String get importIdCardFrontFace;

  /// No description provided for @idCardBackFace.
  ///
  /// In fr, this message translates to:
  /// **'Face arrière de votre carte d\'identité nationale ou passport valide'**
  String get idCardBackFace;

  /// No description provided for @importIdCardBackFace.
  ///
  /// In fr, this message translates to:
  /// **'Importer le face avant de votre carte d\'identité nationale ou passport valide'**
  String get importIdCardBackFace;

  /// No description provided for @carMaxVolume.
  ///
  /// In fr, this message translates to:
  /// **'Volume maximal du véhicule'**
  String get carMaxVolume;

  /// No description provided for @selectVolume.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez le volume'**
  String get selectVolume;

  /// No description provided for @chooseVolume.
  ///
  /// In fr, this message translates to:
  /// **'Indiquez la capacité maximale de votre véhicule pour le transport afin de filtrer les commandes adaptées.'**
  String get chooseVolume;

  /// No description provided for @birthday.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance'**
  String get birthday;

  /// No description provided for @countryCode.
  ///
  /// In fr, this message translates to:
  /// **'Code pays'**
  String get countryCode;

  /// No description provided for @exampleCountryCode.
  ///
  /// In fr, this message translates to:
  /// **'Code ISO du pays, ex: FR'**
  String get exampleCountryCode;

  /// No description provided for @city.
  ///
  /// In fr, this message translates to:
  /// **'Ville'**
  String get city;

  /// No description provided for @residenceCity.
  ///
  /// In fr, this message translates to:
  /// **'Ville de résidence'**
  String get residenceCity;

  /// No description provided for @postalCode.
  ///
  /// In fr, this message translates to:
  /// **'Code postal'**
  String get postalCode;

  /// No description provided for @yourPostalCode.
  ///
  /// In fr, this message translates to:
  /// **'Code postal de votre adresse'**
  String get yourPostalCode;

  /// No description provided for @addressLine1.
  ///
  /// In fr, this message translates to:
  /// **'Adresse - Ligne 1'**
  String get addressLine1;

  /// No description provided for @roadNameAndNumber.
  ///
  /// In fr, this message translates to:
  /// **'Numéro et nom de rue'**
  String get roadNameAndNumber;

  /// No description provided for @addressLine2.
  ///
  /// In fr, this message translates to:
  /// **'Adresse - Ligne 2'**
  String get addressLine2;

  /// No description provided for @completeAddress.
  ///
  /// In fr, this message translates to:
  /// **'Complément d’adresse (Bâtiment, Appartement, etc.)'**
  String get completeAddress;

  /// No description provided for @stripeConditions.
  ///
  /// In fr, this message translates to:
  /// **'Pour activer votre compte et recevoir des paiements, vous devez lire et accepter les Conditions Générales d’Utilisation de Stripe, '**
  String get stripeConditions;

  /// No description provided for @acceptTOS.
  ///
  /// In fr, this message translates to:
  /// **'J’ai lu et j’accepte les '**
  String get acceptTOS;

  /// No description provided for @stripeTOS.
  ///
  /// In fr, this message translates to:
  /// **'Conditions d’utilisation de Stripe'**
  String get stripeTOS;

  /// No description provided for @invalidIBAN.
  ///
  /// In fr, this message translates to:
  /// **'Le numéro de compte doit être un IBAN valide.'**
  String get invalidIBAN;

  /// No description provided for @awaitingLocation.
  ///
  /// In fr, this message translates to:
  /// **'En attente de localisation...'**
  String get awaitingLocation;

  /// No description provided for @orderAccepted.
  ///
  /// In fr, this message translates to:
  /// **'Commande acceptée'**
  String get orderAccepted;

  /// No description provided for @noOrderAvailable.
  ///
  /// In fr, this message translates to:
  /// **'Aucune commandes disponible'**
  String get noOrderAvailable;

  /// No description provided for @copyPromoCode.
  ///
  /// In fr, this message translates to:
  /// **'Copier le code de promotion'**
  String get copyPromoCode;

  /// No description provided for @close.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get close;

  /// No description provided for @discount.
  ///
  /// In fr, this message translates to:
  /// **'Bénéficiez de {discount}% de réduction sur vos expédition'**
  String discount(Object discount);

  /// No description provided for @consult.
  ///
  /// In fr, this message translates to:
  /// **'Consulter'**
  String get consult;

  /// No description provided for @view.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get view;

  /// No description provided for @statusUpdated.
  ///
  /// In fr, this message translates to:
  /// **'Status mis à jour'**
  String get statusUpdated;

  /// No description provided for @orderCreatedSuccessfully.
  ///
  /// In fr, this message translates to:
  /// **'Commande crée avec succès'**
  String get orderCreatedSuccessfully;

  /// No description provided for @orderProcessed.
  ///
  /// In fr, this message translates to:
  /// **'Votre commande a été traitée avec succès. Un conducteur récupérera votre commande dans les plus brefs délais'**
  String get orderProcessed;

  /// No description provided for @deliveryId.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant de livraison'**
  String get deliveryId;

  /// No description provided for @followOrder.
  ///
  /// In fr, this message translates to:
  /// **'Suivre votre commande'**
  String get followOrder;

  /// No description provided for @goHome.
  ///
  /// In fr, this message translates to:
  /// **'Retourné à l\'acceuil'**
  String get goHome;

  /// No description provided for @lengthInCentimeter.
  ///
  /// In fr, this message translates to:
  /// **'Longueur(cm)'**
  String get lengthInCentimeter;

  /// No description provided for @widthInCentimeter.
  ///
  /// In fr, this message translates to:
  /// **'Largeur(cm)'**
  String get widthInCentimeter;

  /// No description provided for @heightInCentimeter.
  ///
  /// In fr, this message translates to:
  /// **'Hauteur(cm)'**
  String get heightInCentimeter;

  /// No description provided for @promotion.
  ///
  /// In fr, this message translates to:
  /// **'Promotion'**
  String get promotion;

  /// No description provided for @validPromoCode.
  ///
  /// In fr, this message translates to:
  /// **'Code promo valide '**
  String get validPromoCode;

  /// No description provided for @invalidPromoCode.
  ///
  /// In fr, this message translates to:
  /// **'Code promo invalide '**
  String get invalidPromoCode;

  /// No description provided for @pleaseAdComment.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez ajouter un commentaire à vôtre avis'**
  String get pleaseAdComment;

  /// No description provided for @pleaseAdRating.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez noter la commande avant de soumettre votre avis'**
  String get pleaseAdRating;

  /// No description provided for @accountDeletedSuccessfully.
  ///
  /// In fr, this message translates to:
  /// **'Compte supprimé avec succès'**
  String get accountDeletedSuccessfully;

  /// No description provided for @changePassword.
  ///
  /// In fr, this message translates to:
  /// **'Changement de mot de passe'**
  String get changePassword;

  /// No description provided for @wantToChangePassword.
  ///
  /// In fr, this message translates to:
  /// **'Voulez vous vraiement changer vôtre mot de passe'**
  String get wantToChangePassword;

  /// No description provided for @accountDeletion.
  ///
  /// In fr, this message translates to:
  /// **'Suppression de compte'**
  String get accountDeletion;

  /// No description provided for @wantToDeleteAccount.
  ///
  /// In fr, this message translates to:
  /// **'Voulez-vous vraiment supprimer votre compte: cette action est irréversible'**
  String get wantToDeleteAccount;

  /// No description provided for @promoCodeCopied.
  ///
  /// In fr, this message translates to:
  /// **'Code de promotion copié'**
  String get promoCodeCopied;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'fr': return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
