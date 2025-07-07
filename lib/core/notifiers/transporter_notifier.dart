import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/models/used_transporter_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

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
      state = Transporter();
    }else{
      result = 'error';
    }
    isLoading = false;
    return result;
  }

  // add or edit RIB number
  editAccountNumber(String? iban) {
    state.accountNumber = iban;
    isValideForCreation = state.isValideToCreate();
    logd('### Is Valide :----> $isValideForCreation');
  }

  // add or edit Controle Technical Url
  editControleTechnicalUrl(String url) {
    state.controleTechnicalUrl = url;
    isValideForCreation = state.isValideToCreate();
  }

  // add or edit Facial Photo Url
  editFacialPhotoUrl(String url) {
    state.facialPhotoUrl = url;
    isValideForCreation = state.isValideToCreate();
  }

  // add or edit Gray Card File Url
  editGrayCardFileUrl(String url) {
    state.grayCardFileUrl = url;
    isValideForCreation = state.isValideToCreate();
  }

  // add or edit Identity Card front Url
  editIdentityCardFrontUrl(String url) {
    state.identityCardFrontUrl = url;
    isValideForCreation = state.isValideToCreate();

  }

  // add or edit Identity Card Url
  editIdentityCardBackUrl(String url) {
    state.identityCardBackUrl = url;
    isValideForCreation = state.isValideToCreate();

  }

  // add or edit licence File Url
  editLicenceFileUrl(String url) {
    state.licenceFileUrl = url;
    isValideForCreation = state.isValideToCreate();
  }

  // add or edit Professional Rc Url
  editProfessionalRcUrl(String url) {
    state.professionalRcUrl = url;
    isValideForCreation = state.isValideToCreate();
  }

  // add or edit Siret number
  editSiretNumber(String? siret) {
    state.siretNumber = siret;
    isValideForCreation = state.isValideToCreate();
  }

  // editOrderVolume
  editOrderVolume(String? volume){
    state.orderVolume = volume;
    isValideForCreation = state.isValideToCreate();
  }

  void editBirthday(DateTime? birthday) {
    state = state.copyWith(birthday: birthday);
    isValideForCreation = state.isValideToCreate();

  }

  void editCity(String? city) {
    state = state.copyWith(city: city);
    isValideForCreation = state.isValideToCreate();

  }

  void editPostalCode(String? postalCode) {
    state = state.copyWith(postalCode: postalCode);
    isValideForCreation = state.isValideToCreate();

  }

  void editAddressLine1(String? addressLine1) {
    state = state.copyWith(addressLine1: addressLine1);
    isValideForCreation = state.isValideToCreate();

  }

  void editAddressLine2(String? addressLine2) {
    state = state.copyWith(addressLine2: addressLine2);
    isValideForCreation = state.isValideToCreate();

  }

  void editCountryCode(String? countryCode) {
    state = state.copyWith(countryCode: countryCode);
    isValideForCreation = state.isValideToCreate();
  }

}
