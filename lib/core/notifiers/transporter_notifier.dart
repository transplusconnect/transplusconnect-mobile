import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

class TransporterNotifier extends StateNotifier<Transporter> {
  Ref ref;

  TransporterNotifier({required this.ref}) : super(Transporter());

  bool isValideForCreation = false;
  bool isLoading = false;

  Future<FetchData?> create() async {
    if (!state.isValideToCreate()) {
      return null;
    }
    isLoading = true;
    final transporter = ref.read(transporterController);
    final map = state.toCreate();
    logd('#### DATA: ----> $map');
    FetchData f = await transporter.create(map);
    if (f.data != null) {
      Transporter data = Transporter.fromMap(f.data['data'][0]);
      state = data;
    }
    isLoading = false;
    return f;
  }

  // add or edit RIB number
  editRIBnumber(String? rib) {
    state.ribNumber = rib;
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

  // add or edit Identity Card Url
  editIdentityCardUrl(String url) {
    state.identityCardUrl = url;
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
}
