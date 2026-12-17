#import <UIKit/UIKit.h>

static BOOL hasShownPopup = NO;

__attribute__((constructor))
static void initialize() {
    [[NSNotificationCenter defaultCenter] addObserverForName:UIApplicationDidBecomeActiveNotification
                                                      object:nil
                                                       queue:[NSOperationQueue mainQueue]
                                                  usingBlock:^(NSNotification *note) {
        if (hasShownPopup) return;
        hasShownPopup = YES;

        UIWindow *window = nil;
        for (UIWindowScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if (scene.activationState == UISceneActivationStateForegroundActive) {
                for (UIWindow *w in scene.windows) {
                    if (w.isKeyWindow) { window = w; break; }
                }
            }
        }
        if (!window) return;

        UIViewController *rootVC = window.rootViewController;
        while (rootVC.presentedViewController) {
            rootVC = rootVC.presentedViewController;
        }

        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Join Our Telegram"
                                                                       message:@"Join our Telegram channel to continue."
                                                                preferredStyle:UIAlertControllerStyleAlert];

        UIAlertAction *joinAction = [UIAlertAction actionWithTitle:@"Join Channel"
                                                             style:UIAlertActionStyleDefault
                                                           handler:^(UIAlertAction * _Nonnull action) {
            NSURL *tgURL = [NSURL URLWithString:@"https://t.me/+oM_WXvmVFX4zMmY1"];
            [[UIApplication sharedApplication] openURL:tgURL options:@{} completionHandler:nil];
        }];

        UIAlertAction *continueAction = [UIAlertAction actionWithTitle:@"Continue"
                                                                 style:UIAlertActionStyleCancel
                                                               handler:nil];

        [alert addAction:joinAction];
        [alert addAction:continueAction];

        [rootVC presentViewController:alert animated:YES completion:nil];
    }];
}
