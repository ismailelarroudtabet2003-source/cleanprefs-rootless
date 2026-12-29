#import <UIKit/UIKit.h>

static NSString *const kDomain = @"com.ismail.cleanprefs";
static NSString *const kEnabledKey = @"enabled";
static NSString *const kHiddenSpecifiersKey = @"hiddenSpecifiers";

static BOOL cp_isEnabled(void) {
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:kDomain];
    if ([defaults objectForKey:kEnabledKey] == nil) {
        return YES;
    }
    return [defaults boolForKey:kEnabledKey];
}

static NSSet<NSString *> *cp_hiddenIDs(void) {
    NSUserDefaults *defaults = [[NSUserDefaults alloc] initWithSuiteName:kDomain];
    NSArray *list = [defaults arrayForKey:kHiddenSpecifiersKey];
    if (![list isKindOfClass:[NSArray class]]) {
        return [NSSet set];
    }
    return [NSSet setWithArray:list];
}

%hook PSListController

- (NSArray *)specifiers {
    NSArray *orig = %orig;
    if (!cp_isEnabled() || ![orig isKindOfClass:[NSArray class]]) {
        return orig;
    }

    NSSet<NSString *> *hidden = cp_hiddenIDs();
    if (hidden.count == 0) {
        return orig;
    }

    NSMutableArray *filtered = [NSMutableArray arrayWithCapacity:orig.count];
    for (id spec in orig) {
        SEL idSel = NSSelectorFromString(@"identifier");
        NSString *specID = [spec respondsToSelector:idSel] ? [spec performSelector:idSel] : nil;
        if (specID && [hidden containsObject:specID]) {
            continue;
        }
        [filtered addObject:spec];
    }
    return filtered;
}

%end
