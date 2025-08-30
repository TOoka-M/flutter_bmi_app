class MyValidator {
  String? nameValidator(String name) {
    if (name.isEmpty) {
      return 'Name is required';
    }
    if (((name.length) < 3) || (!(name.startsWith(RegExp(r'^[a-zA-Z]'))))) {
      return 'Name must start with a letter and must be at least 3 characters';
    }
    return null;
  }

  String? birthdayValidator(String birthday) {
    if (birthday.isEmpty) {
      return 'Birthday is required';
    }
    final pattern = RegExp(r'^\d{4}-\d{2}-\d{2}$');
    if (!pattern.hasMatch(birthday)) {
      return 'please enter valid bithdate ex 2004-02-18';
    }
    return null;
  }

  String? heightValidator(String height) {
    if (height.isEmpty) {
      return 'Height is required';
    }
    if (height.startsWith('0')) {
      return "Height isn't normal";
    }

    // int? value = int.tryParse(height);
    // if (value == null) {
    //   return 'You must write only numbers';
    // }
    // if (value <= 0) {
    //   return 'Height must be greter than 0';
    // }
    return null;
  }

  String? weightValidator(String weight) {
    if (weight.isEmpty) {
      return 'Weight is required';
    }
    if (weight.startsWith('0')) {
      return "Weight isn't normal";
    }

    // int? value = int.tryParse(height);
    // if (value == null) {
    //   return 'You must write only numbers';
    // }
    // if (value <= 0) {
    //   return 'Height must be greter than 0';
    // }
    return null;
  }
}
