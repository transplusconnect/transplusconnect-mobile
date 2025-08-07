import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/utils/app_constants.dart';
import 'package:transplusconnect/core/utils/storage_manager.dart';

class UploadProgressStorage {
  static void save({
    String? accountNumber,
    String? controleTechnicalUrl,
    String? facialPhotoUrl,
    String? grayCardFileUrl,
    String? identityCardFrontUrl,
    String? identityCardBackUrl,
    String? licenceFileUrl,
    String? professionalRcUrl,
    String? siretNumber,
    String? orderVolume,
    DateTime? birthday,
    String? city,
    String? postalCode,
    String? addressLine1,
    String? addressLine2,
    String? countryCode,
  }) {
    if(accountNumber != null){
     StorageManager.saveStringValue(AppConstants.ACCOUNTNUMBER, accountNumber);
    }
    if(controleTechnicalUrl != null){
      StorageManager.saveStringValue(AppConstants.CONTROLETECHNICALURL, controleTechnicalUrl);
    }
    if(facialPhotoUrl != null){
      StorageManager.saveStringValue(AppConstants.FACIALPHOTOURL,facialPhotoUrl);
    }
    if(grayCardFileUrl != null){
      StorageManager.saveStringValue(AppConstants.GRAYCARDFILEURL, grayCardFileUrl);
    }
    if(identityCardFrontUrl != null){
      StorageManager.saveStringValue(AppConstants.IDENTITYCARDFRONTURL, identityCardFrontUrl);
    }
    if(identityCardBackUrl != null){
     StorageManager.saveStringValue(AppConstants.IDENTITYCARDBACKURL, identityCardBackUrl);
    }
    if(licenceFileUrl != null){
      StorageManager.saveStringValue(AppConstants.LICENCEFILEURL, licenceFileUrl);
    }
    if(professionalRcUrl != null){
      StorageManager.saveStringValue(AppConstants.PROFESSIONALRCURL, professionalRcUrl);
    }
    if(siretNumber != null){
      StorageManager.saveStringValue(AppConstants.SIRETNUMBER, siretNumber);
    }
    if(orderVolume != null){
     StorageManager.saveStringValue(AppConstants.ORDERVOLUME, orderVolume);
    }
    if(birthday != null){
      StorageManager.saveDynamicValue(AppConstants.BIRTHDAY, birthday);
    }
    if(city != null){
      StorageManager.saveStringValue(AppConstants.CITY, city);
    }
    if(postalCode != null){
      StorageManager.saveStringValue(AppConstants.POSTALCODE, postalCode);
    }
    if(addressLine1 != null){
      StorageManager.saveStringValue(AppConstants.ADDRESSLINE1, addressLine1);
    }
    if(addressLine2 != null){
      StorageManager.saveStringValue(AppConstants.ADDRESSLINE2, addressLine2);
    }
    if(countryCode != null){
      StorageManager.saveStringValue(AppConstants.COUNTRYCODE, countryCode);
    }
  }

  static Transporter load(){
    return Transporter(
      accountNumber: StorageManager.retrieveStringValue(AppConstants.ACCOUNTNUMBER),
      controleTechnicalUrl: StorageManager.retrieveStringValue(AppConstants.CONTROLETECHNICALURL),
      facialPhotoUrl: StorageManager.retrieveStringValue(AppConstants.FACIALPHOTOURL),
      grayCardFileUrl: StorageManager.retrieveStringValue(AppConstants.GRAYCARDFILEURL),
      identityCardFrontUrl: StorageManager.retrieveStringValue(AppConstants.IDENTITYCARDFRONTURL),
      identityCardBackUrl: StorageManager.retrieveStringValue(AppConstants.IDENTITYCARDBACKURL),
      licenceFileUrl: StorageManager.retrieveStringValue(AppConstants.LICENCEFILEURL),
      professionalRcUrl: StorageManager.retrieveStringValue(AppConstants.PROFESSIONALRCURL),
      siretNumber: StorageManager.retrieveStringValue(AppConstants.SIRETNUMBER),
      orderVolume: StorageManager.retrieveStringValue(AppConstants.ORDERVOLUME),
      birthday: StorageManager.retrieveDateTimeValue(AppConstants.BIRTHDAY),
      city: StorageManager.retrieveStringValue(AppConstants.CITY),
      postalCode: StorageManager.retrieveStringValue(AppConstants.POSTALCODE),
      addressLine1: StorageManager.retrieveStringValue(AppConstants.ADDRESSLINE1),
      addressLine2: StorageManager.retrieveStringValue(AppConstants.ADDRESSLINE2),
      countryCode: StorageManager.retrieveStringValue(AppConstants.COUNTRYCODE),
    );

  }
  
  static void clear(){
    StorageManager.deleteValue(AppConstants.ACCOUNTNUMBER);
    StorageManager.deleteValue(AppConstants.CONTROLETECHNICALURL);
    StorageManager.deleteValue(AppConstants.FACIALPHOTOURL);
    StorageManager.deleteValue(AppConstants.GRAYCARDFILEURL);
    StorageManager.deleteValue(AppConstants.IDENTITYCARDFRONTURL);
    StorageManager.deleteValue(AppConstants.IDENTITYCARDBACKURL);
    StorageManager.deleteValue(AppConstants.LICENCEFILEURL);
    StorageManager.deleteValue(AppConstants.PROFESSIONALRCURL);
    StorageManager.deleteValue(AppConstants.SIRETNUMBER);
    StorageManager.deleteValue(AppConstants.ORDERVOLUME);
    StorageManager.deleteValue(AppConstants.BIRTHDAY);
    StorageManager.deleteValue(AppConstants.CITY);
    StorageManager.deleteValue(AppConstants.POSTALCODE);
    StorageManager.deleteValue(AppConstants.ADDRESSLINE1);
    StorageManager.deleteValue(AppConstants.ADDRESSLINE2);
    StorageManager.deleteValue(AppConstants.COUNTRYCODE);
  }
}