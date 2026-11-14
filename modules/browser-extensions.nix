{ globals, ... }:

{
    # Note: The path below is different across chromium browsers
    environment.etc."${globals.browser}/policies/managed/extensions.json".text = builtins.toJSON {
        ExtensionInstallForcelist = [
            "eimadpbcbfnmbkopoojfekhnkhdbieeh;https://clients2.google.com/service/update2/crx" # Dark Reader
            "icpgjfneehieebagbmdbhnlpiopdcmna;https://clients2.google.com/service/update2/crx" # New Tab Redirect
            "mgngbgbhliflggkamjnpdmegbkidiapm;https://clients2.google.com/service/update2/crx" # Remove YouTube Shorts
            "gebbhagfogifgggkldgodflihgfeippi;https://clients2.google.com/service/update2/crx" # Return YouTube Dislike
            "mnjggcdmjocbbbhaepdhchncahnbgone;https://clients2.google.com/service/update2/crx" # SponsorBlock for YouTube
        ];
    };
}
