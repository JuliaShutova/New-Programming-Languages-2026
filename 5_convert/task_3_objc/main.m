#import <Foundation/Foundation.h>
#import <stdlib.h>

int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSString *hex = @"#3A7BD5";
        NSString *clean = [hex hasPrefix:@"#"] ? [hex substringFromIndex:1] : hex;

        NSString *rHex = [clean substringWithRange:NSMakeRange(0, 2)];
        NSString *gHex = [clean substringWithRange:NSMakeRange(2, 2)];
        NSString *bHex = [clean substringWithRange:NSMakeRange(4, 2)];

        long r = strtol([rHex UTF8String], NULL, 16);
        long g = strtol([gHex UTF8String], NULL, 16);
        long b = strtol([bHex UTF8String], NULL, 16);

        printf("HEX: %s -> R: %ld, G: %ld, B: %ld\n", [hex UTF8String], r, g, b);
    }
    return 0;
}
