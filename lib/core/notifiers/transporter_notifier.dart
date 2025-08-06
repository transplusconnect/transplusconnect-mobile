import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';
import 'package:transplusconnect/core/utils/upload_progress_storage.dart';

class TransporterNotifier extends StateNotifier<Transporter> {
  Ref ref;

  TransporterNotifier({required this.ref}) : super(Transporter());

  bool isValideForCreation = false;
  bool isLoading = false;

  Future<String?> create() async {

    String? result ;
    if (!state.isValideToCreate()) {
      return null;
    }
    isLoading = true;
    logd(state);
    final transporter = ref.read(transporterController);
    final map = state.toCreate();
    logd("keys ${map.keys}");
    logd('#### DATA: ----> $map');
    logd(const JsonEncoder.withIndent('  ').convert(map));
    FetchData f = await transporter.create(map);
    if (f.data != null) {

      logd("data ======> ${f.data}");

      result = "success";
      UploadProgressStorage.clear;
      state = Transporter();
    }else{
      result = f.error;
    }
    isLoading = false;
    return result;
  }

  //Load authentication progress
  void loadDocuments () {
    state = UploadProgressStorage.load();
  }

  // add or edit RIB number
  editAccountNumber(String? iban) {
    state.accountNumber = iban;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(accountNumber:iban);
    logd('### Is Valide :----> $isValideForCreation');
  }

  // add or edit Controle Technical Url
  editControleTechnicalUrl(String url) {
    state.controleTechnicalUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(controleTechnicalUrl:url);
  }

  // add or edit Facial Photo Url
  editFacialPhotoUrl(String url) {
    state.facialPhotoUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(facialPhotoUrl:url);
  }

  // add or edit Gray Card File Url
  editGrayCardFileUrl(String url) {
    state.grayCardFileUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(grayCardFileUrl: url);
  }

  // add or edit Identity Card front Url
  editIdentityCardFrontUrl(String url) {
    state.identityCardFrontUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(identityCardFrontUrl: url);
  }

  // add or edit Identity Card Url
  editIdentityCardBackUrl(String url) {
    state.identityCardBackUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(identityCardBackUrl: url);
  }

  // add or edit licence File Url
  editLicenceFileUrl(String url) {
    state.licenceFileUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(licenceFileUrl: url);
  }

  // add or edit Professional Rc Url
  editProfessionalRcUrl(String url) {
    state.professionalRcUrl = url;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(professionalRcUrl: url);
  }

  // add or edit Siret number
  editSiretNumber(String? siret) {
    state.siretNumber = siret;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(siretNumber:siret);
  }

  // editOrderVolume
  editOrderVolume(String? volume){
    state.orderVolume = volume;
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(orderVolume: volume);
  }

  void editBirthday(DateTime? birthday) {
    state = state.copyWith(birthday: birthday);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(birthday: birthday);
  }

  void editCity(String? city) {
    state = state.copyWith(city: city);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(city: city);
  }

  void editPostalCode(String? postalCode) {
    state = state.copyWith(postalCode: postalCode);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(postalCode: postalCode);
  }

  void editAddressLine1(String? addressLine1) {
    state = state.copyWith(addressLine1: addressLine1);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(addressLine1: addressLine1);
  }

  void editAddressLine2(String? addressLine2) {
    state = state.copyWith(addressLine2: addressLine2);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(addressLine2: addressLine2);
  }

  void editCountryCode(String? countryCode) {
    state = state.copyWith(countryCode: countryCode);
    isValideForCreation = state.isValideToCreate();
    UploadProgressStorage.save(countryCode: countryCode);
  }

}
