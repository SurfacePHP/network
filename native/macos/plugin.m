#import <SystemConfiguration/SystemConfiguration.h>
#import <netinet/in.h>
#define PLUGIN_ID "network"
#include "abi.h"

static NSDictionary *dispatch(NSString *operation, NSDictionary *payload) {
    if (![operation isEqualToString:@"status"]) return failure(@"Unknown network operation.");
    struct sockaddr_in address = {0};
    address.sin_len = sizeof(address);
    address.sin_family = AF_INET;
    SCNetworkReachabilityRef reachability = SCNetworkReachabilityCreateWithAddress(NULL, (const struct sockaddr *)&address);
    if (!reachability) return failure(@"Cannot read network status.");
    SCNetworkReachabilityFlags flags;
    BOOL available = SCNetworkReachabilityGetFlags(reachability, &flags);
    CFRelease(reachability);
    if (!available) return failure(@"Cannot read network status.");
    BOOL connected = (flags & kSCNetworkReachabilityFlagsReachable) &&
        !(flags & kSCNetworkReachabilityFlagsConnectionRequired);
    return success(@{@"connected": @(connected), @"internet": @(connected),
        @"validated": @NO, @"metered": NSNull.null, @"transports": @[]});
}
