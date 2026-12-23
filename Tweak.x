#import <UIKit/UIKit.h>

@interface SpringBoard : UIApplication
@end

%hook SpringBoard
- (void)applicationDidFinishLaunching:(id)application {
    %orig;
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(5 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{
        UIAlertView *alert = [[UIAlertView alloc]
            initWithTitle:@"AppLibrary12"
                  message:@"Tweak is working!"
                 delegate:nil
        cancelButtonTitle:@"OK"
        otherButtonTitles:nil];
        [alert show];
    });
}
%end
