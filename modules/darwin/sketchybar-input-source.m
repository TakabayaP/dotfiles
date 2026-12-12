#import <Carbon/Carbon.h>
#import <Foundation/Foundation.h>

int main(void) {
  @autoreleasepool {
    TISInputSourceRef source = TISCopyCurrentKeyboardInputSource();
    if (!source) return 1;

    NSString *identifier = TISGetInputSourceProperty(source, kTISPropertyInputSourceID);
    NSString *name = TISGetInputSourceProperty(source, kTISPropertyLocalizedName);
    NSArray *languages = TISGetInputSourceProperty(source, kTISPropertyInputSourceLanguages);
    printf("%s\n%s\n%s\n", identifier.UTF8String ?: "", name.UTF8String ?: "",
           [languages componentsJoinedByString:@","].UTF8String ?: "");
    CFRelease(source);
  }
  return 0;
}
