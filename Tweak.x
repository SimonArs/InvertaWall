#import <UIKit/UIKit.h>
#import <dlfcn.h>

#define NW_DOMAIN CFSTR("com.simonars.invertawall")

@interface SBFWallpaperConfigurationManager : NSObject
@end

static BOOL gEnabled = YES;
static NSInteger gLight = -1, gDark = -1;
static __thread int gDepth;

static void NWLoadPrefs(void) {
    CFPreferencesAppSynchronize(NW_DOMAIN);
    CFPropertyListRef v = CFPreferencesCopyAppValue(CFSTR("enabled"), NW_DOMAIN);
    gEnabled = v ? [CFBridgingRelease(v) boolValue] : YES;
}

static inline NSInteger NWMode(NSInteger mode) {
    if (!gEnabled || gDepth || gLight < 0 || gDark < 0) return mode;
    return mode == gLight ? gDark : mode == gDark ? gLight : mode;
}

#define NW_ORIG(type, call) ({ gDepth++; type r_ = (call); gDepth--; r_; })

%hook SBFWallpaperConfigurationManager
- (id)wallpaperConfigurationForVariant:(NSInteger)v includingValuesForTypes:(NSUInteger)t wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, t, n));
}

- (id)wallpaperImageForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, n));
}
- (id)wallpaperOriginalImageForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, n));
}

- (id)wallpaperThumbnailImageForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, n));
}

- (id)wallpaperOptionsForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, n));
}

- (id)videoURLForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(id, %orig(v, n));
}

- (BOOL)hasWallpaperImageForVariant:(NSInteger)v wallpaperMode:(NSInteger)m {
    NSInteger n = NWMode(m);
    return NW_ORIG(BOOL, %orig(v, n));
}
%end

static void NWPrefsChanged(CFNotificationCenterRef c, void *o, CFNotificationName n, const void *obj, CFDictionaryRef i) {
    NWLoadPrefs();
}

%ctor {
    NWLoadPrefs();

    void *h = dlopen("/System/Library/PrivateFrameworks/SpringBoardFoundation.framework/SpringBoardFoundation", RTLD_NOW);
    NSString *(*name)(NSInteger) = h ? (NSString *(*)(NSInteger))dlsym(h, "SBFStringForWallpaperMode") : NULL;

    for (NSInteger i = 0; name && i < 3; i++) {
        NSString *s = name(i).lowercaseString;
        if ([s containsString:@"dark"]) gDark = i;
        else if ([s containsString:@"light"] || [s containsString:@"default"]) gLight = i;
    }

    %init;
    CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(), NULL, NWPrefsChanged,
        CFSTR("com.simonars.invertawall/changed"), NULL, CFNotificationSuspensionBehaviorDeliverImmediately);
}
