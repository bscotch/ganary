#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

@interface Olympus : NSObject
{
}
- (void)_olympus_ios_finish_loop;
- (NSString *)_olympus_ios_get_init_confirmation;
- (NSString *)_olympus_ios_get_first_preferred_language;
- (NSString *)_olympus_ios_get_intent;
- (double)_olympus_ios_get_available_ram;
- (double)_olympus_ios_url_open: (char *)urlString;
@end
