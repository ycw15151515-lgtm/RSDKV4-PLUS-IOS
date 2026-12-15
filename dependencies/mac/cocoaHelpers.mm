#ifdef __APPLE__

#import <Foundation/Foundation.h>
#include "cocoaHelpers.hpp"

const char* getResourcesPath(void)
{
    @autoreleasepool
    {
        NSArray *paths = NSSearchPathForDirectoriesInDomains(NSApplicationSupportDirectory, NSUserDomainMask, YES);
        NSString *applicationSupportDirectory = [paths firstObject];
        
        return (char*)[applicationSupportDirectory UTF8String];
    }
}

static char _docsBuf[512];
const char* getDocumentsPath(void)
{
    if (_docsBuf[0] == 0) {
        @autoreleasepool {
            NSArray *paths = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
            [[paths firstObject] getCString:_docsBuf maxLength:sizeof(_docsBuf) encoding:NSUTF8StringEncoding];
        }
    }
    return _docsBuf;
}

void copyBundleDataToDocuments(void)
{
    @autoreleasepool {
        NSString *docs = [NSString stringWithUTF8String:getDocumentsPath()];
        NSArray *resources = @[@"Data.rsdk", @"videos"];
        for (NSString *res in resources) {
            NSString *dest = [docs stringByAppendingPathComponent:res];
            if (![[NSFileManager defaultManager] fileExistsAtPath:dest]) {
                NSString *src = [[NSBundle mainBundle] pathForResource:[res stringByDeletingPathExtension] ofType:[res pathExtension]];
                if (!src) src = [[[NSBundle mainBundle] bundlePath] stringByAppendingPathComponent:res];
                if ([[NSFileManager defaultManager] fileExistsAtPath:src]) {
                    [[NSFileManager defaultManager] copyItemAtPath:src toPath:dest error:nil];
                }
            }
        }
    }
}
#endif
