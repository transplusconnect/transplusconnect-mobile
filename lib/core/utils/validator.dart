/// check if its mail
bool duIsEmail(String? input) {
  if (input == null || input.isEmpty) return false;
  // 邮箱正则
  String regexEmail = "^\\w+([-+.]\\w+)*@\\w+([-.]\\w+)*\\.\\w+([-.]\\w+)*\$";
  return RegExp(regexEmail).hasMatch(input);
}

/// verify text length
bool duCheckStringLength(String? input, int length) {
  if (input == null || input.isEmpty) return false;
  return input.length >= length;
}

bool isPasswordValid(String password) {
  // Vérifier la longueur du mot de passe
  if (password.length < 8) {
    return false;
  }
  // Vérifier s'il contient au moins une lettre majuscule
  if (!password.contains(RegExp(r'[A-Z]'))) {
    return false;
  }

  // Vérifier s'il contient au moins une lettre minuscule
  if (!password.contains(RegExp(r'[a-z]'))) {
    return false;
  }

  // Vérifier s'il contient au moins un chiffre
  if (!password.contains(RegExp(r'[0-9]'))) {
    return false;
  }

  // Vérifier s'il contient au moins un caractère spécial
  if (!password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) {
    return false;
  }

  // Si toutes les conditions sont remplies, le mot de passe est valide
  return true;
}

