#import "Olympus.h"
#import "OlympusDelegate.h"
#import <os/proc.h>
@implementation Olympus
- (void)_olympus_ios_finish_loop {

  NSLog(@"_olympus_ios_finish_loop");
  UIApplication *app = [UIApplication sharedApplication];
  [app openURL:[NSURL URLWithString:@"firebase-game-loop-complete://"]
      options:@{}
completionHandler:^(BOOL success) {}];
}

- (NSString*) _olympus_ios_get_init_confirmation
{
    NSString *value = @"initialized";
    return value;
}

- (NSString*) _olympus_ios_get_first_preferred_language
{
    NSString *value = [[NSLocale preferredLanguages] objectAtIndex:0];
    return value;
}


- (NSString*) _olympus_ios_get_intent
{
    NSString *value = [OlympusSceneDelegate get_intent];
    return value;
}

- (double) _olympus_ios_get_available_ram
{
    size_t ram = os_proc_available_memory();
    return (double)ram;
}

- (double)_olympus_ios_url_open:(char *)urlString {
    // Convert char * to NSString
    NSString *urlNSString = [NSString stringWithUTF8String:urlString];
    if (!urlNSString) {
        return 0;
    }

    // Convert NSString to NSURL
    NSURL *url = [NSURL URLWithString:urlNSString];
    [[UIApplication sharedApplication] openURL:url options:@{} completionHandler:^(BOOL success) {
        if (success) {
        NSLog(@"URL opened successfully.");
        } else {
        NSLog(@"Failed to open URL.");
        }
    }];

    return 1;
}
@end