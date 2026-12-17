//
//  main.m
//  archiver-test
//
//  Created by Nat! on 19.04.16.
//  Copyright © 2016 Mulle kybernetiK. All rights reserved.
//
#import <MulleObjCJSMNFoundation/MulleObjCJSMNFoundation.h>


//
// JSON escapes are not C escapes and message history can contain binary
// data, so this pins down unescaping, the NUL policy and the top level
// range lookup the router uses.
//
static char   escaped_json[] = "{\"text\":\"q=\\\" b=\\\\ s=\\/ b=\\b f=\\f n=\\n r=\\r t=\\t umlaut=\\u00e4 emoji=\\ud83d\\ude00\"}";
static char   binary_json[]  = "{\"data\":\"x\\u0000y\\u0001z\"}";
static char   model_json[]   = "{\"model\":\"code\",\"messages\":[]}";


static void   print_bytes( NSData *data)
{
   NSUInteger   i;
   unsigned char   *bytes;

   bytes = [data bytes];
   for( i = 0; i < [data length]; i++)
      printf( "%s%02x", i ? " " : "", bytes[ i]);
   printf( "\n");
}


int   main( int argc, const char * argv[])
{
   MulleJSMNParser   *parser;
   NSData            *data;
   NSDictionary      *plist;
   NSRange            keyRange;
   NSRange            valueRange;

   parser = [MulleJSMNParser instance];

   plist = [parser parseBytes:escaped_json
                       length:strlen( escaped_json)];
   if( ! plist)
   {
      printf( "escapes: failed\n");
      return( 1);
   }
   data = [[plist objectForKey:@"text"] dataUsingEncoding:NSUTF8StringEncoding];
   printf( "escapes: %lu bytes\n", (unsigned long) [data length]);
   print_bytes( data);

   // NSString terminates at NUL, so the default mode has to reject \u0000
   [parser reset];
   plist = [parser parseBytes:binary_json
                       length:strlen( binary_json)];
   printf( "default mode: %s, incomplete: %d\n",
           plist ? "accepted" : "rejected",
           [parser isIncomplete]);

   // NSData is length aware and can carry the NUL byte as is
   [parser reset];
   [parser setStringValuesAsData:YES];
   plist = [parser parseBytes:binary_json
                       length:strlen( binary_json)];
   data  = [plist objectForKey:@"data"];
   if( ! [data isKindOfClass:[NSData class]])
   {
      printf( "data mode: failed\n");
      return( 1);
   }
   printf( "data mode: %lu bytes\n", (unsigned long) [data length]);
   print_bytes( data);

   // the router splices the model value by range, so keep the ranges honest
   [parser reset];
   [parser setStringValuesAsData:NO];
   plist = [parser parseBytes:model_json
                       length:strlen( model_json)];
   if( ! plist
       || ! [parser getKeyRange:&keyRange
                     valueRange:&valueRange
                 forTopLevelKey:@"model"])
   {
      printf( "ranges: failed\n");
      return( 1);
   }
   printf( "key: %.*s\n", (int) keyRange.length, model_json + keyRange.location);
   printf( "value: %.*s\n", (int) valueRange.length, model_json + valueRange.location);

   return( 0);
}
