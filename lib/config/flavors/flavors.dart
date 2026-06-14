enum Flavor { prod, dev, uat, sit }

class F {
  static Flavor? appFlavor;

  static String get name => appFlavor?.name ?? '';

  static String get title {
    switch (appFlavor) {
      case Flavor.prod:
        return 'DriverPlus';
      case Flavor.dev:
        return 'DriverPlus Dev';
      case Flavor.uat:
        return 'DriverPlus Uat';
      case Flavor.sit:
        return 'DriverPlus Sit';
      default:
        return 'title';
    }
  }

  static String get apiUrl {
    switch (appFlavor) {
      case Flavor.prod:
        return 'https://5imhg3fce4.execute-api.ap-southeast-1.amazonaws.com/image-upload-stage-prod';
      case Flavor.dev:
        return 'https://v5wgbvxzjk.execute-api.ap-southeast-1.amazonaws.com/image-upload-stage-dev';
      case Flavor.uat:
        return 'https://f2qrulul19.execute-api.ap-southeast-1.amazonaws.com/image-upload-stage-uat';
      case Flavor.sit:
        return 'https://hj3jy53qd2.execute-api.ap-southeast-1.amazonaws.com/image-upload-stage-sit';
      default:
        return '';
    }
  }

  static String get graphQLSSOUrl {
    switch (appFlavor) {
      case Flavor.prod:
        return 'https://auth-prod.nonprod.aggregatoricapaci.com/graphql';
      case Flavor.dev:
        return 'https://auth-dev.nonprod.aggregatoricapaci.com/graphql';
      case Flavor.uat:
        return 'https://auth-uat.nonprod.aggregatoricapaci.com/graphql';
      case Flavor.sit:
        return 'https://auth-sit.nonprod.aggregatoricapaci.com/graphql';
      default:
        return '';
    }
  }

  static String get graphQLUrl {
    switch (appFlavor) {
      case Flavor.dev:
        return 'https://api-dev.nonprod.cardoctor.com.vn/garage/graphql';
      case Flavor.sit:
        return 'https://api-sit.nonprod.cardoctor.com.vn/garage/graphql';
      case Flavor.uat:
        return 'https://api-uat.nonprod.cardoctor.com.vn/garage/graphql';
      case Flavor.prod:
        return 'https://connect.cardoctor.com.vn/garage/graphql';
      default:
        return '';
    }
  }

  static String get imagePrefix {
    switch (appFlavor) {
      case Flavor.dev:
        return 'https://public-nonprod-dev-filesupload.nonprod.cardoctor.com.vn/';
      case Flavor.sit:
        return 'https://public-nonprod-sit-filesupload.nonprod.cardoctor.com.vn/';
      case Flavor.uat:
        return 'https://public-nonprod-uat-filesupload.nonprod.cardoctor.com.vn/';
      case Flavor.prod:
        return 'https://public-prod-filesupload.cardoctor.com.vn/';
      default:
        return '';
    }
  }
}
