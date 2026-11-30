//
//  ViewController.m
//  ContactManagerXcodeTest
//
//  Created by Fernans on 15/01/15.
//  Copyright (c) 2015 cubensis. All rights reserved.
//

#import "ViewController.h"

#import <Foundation/Foundation.h>
#import <AddressBook/AddressBook.h>
#import <addressBookUI/AddressBookUI.h>

@interface ViewController ()
    BOOL createOwnAddressBook(void);
    BOOL hasPermission(void);
@end

@implementation ViewController

ABAddressBookRef addressBook;

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view, typically from a nib.
    
    // testing
    
    CFErrorRef error = nil;
    addressBook = ABAddressBookCreateWithOptions(NULL,&error);
    
    // comprobar permiso
    if (hasPermission()) {
        // crear
        NSLog(@"Antes de crear");
        createOwnAddressBook();
        NSLog(@"Despues de crear");
        CFRelease(addressBook);
    } else {
        NSLog(@"No hay permiso");
    }
    
}

- (void)didReceiveMemoryWarning {
    [super didReceiveMemoryWarning];
    // Dispose of any resources that can be recreated.
}

@end







BOOL createOwnAddressBook(void)
{
    __block BOOL isBlocked=YES;
    if (&ABAddressBookCreateWithOptions != NULL) {
        CFErrorRef error = nil;
        addressBook = ABAddressBookCreateWithOptions(NULL,&error);
        ABAddressBookRequestAccessWithCompletion(addressBook, ^(bool granted, CFErrorRef error) {
            // callback can occur in background, address book must be accessed on thread it was created on
            dispatch_async(dispatch_get_main_queue(), ^{
                if (error) {
                    isBlocked=YES;
                } else if (!granted) {
                    isBlocked=YES;
                } else {
                    isBlocked=NO;
                }
            });
        });
    } else {
        // iOS 4/5
        // addressBook = ABAddressBookCreate();
        isBlocked=YES;
    }
    return isBlocked;
}


BOOL hasPermission()
{
    return (ABAddressBookGetAuthorizationStatus()==kABAuthorizationStatusAuthorized);
    /*
    if(createOwnAddressBook()){
        CFRelease(addressBook);
        return true;
    }else{
        CFRelease(addressBook);
        return false;
    }
    //*/
}

