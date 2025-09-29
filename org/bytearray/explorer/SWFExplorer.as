package org.bytearray.explorer
{
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLLoaderDataFormat;
   import flash.utils.ByteArray;
   import flash.utils.Endian;
   import org.bytearray.explorer.events.SWFExplorerErrorEvent;
   import org.bytearray.explorer.events.SWFExplorerEvent;
   
   public final class SWFExplorer extends URLLoader
   {
      private static const NOT_COMPRESSED:int = 70;
      
      private static const COMPRESSED:int = 67;
      
      private static const FULL:int = 63;
      
      private static const FILEATTRIBUTES:int = 69;
      
      public static const CLASSES:String = "classes";
      
      public static const NONE:int = 0;
      
      public static const DIRECT:int = 1;
      
      public static const GPU:int = 2;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NOT_COMPRESSED = 70;
         if(_loc1_)
         {
            COMPRESSED = 67;
            if(_loc1_)
            {
               FULL = 63;
               if(_loc2_)
               {
               }
               addr84:
               DIRECT = 1;
               if(_loc1_)
               {
                  addr89:
                  GPU = 2;
               }
               §§goto(addr92);
            }
         }
      }
      
      private static const SYMBOLCLASS:int = 76;
      
      if(_loc1_ || _loc1_)
      {
         FILEATTRIBUTES = 69;
         if(!(_loc2_ && _loc1_))
         {
            CLASSES = "classes";
            if(_loc1_)
            {
            }
            addr92:
            return;
         }
         §§goto(addr84);
      }
      
      public static const ACCELERATION:String = "acceleration";
      
      if(_loc1_)
      {
         NONE = 0;
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr84);
         }
         §§goto(addr89);
      }
      §§goto(addr84);
      
      private var stream:ByteArray;
      
      private var compressed:int;
      
      private var nBits:int;
      
      private var version:int;
      
      private var length:int;
      
      private var swf:ByteArray;
      
      private var frameRate:int;
      
      private var frameCount:int;
      
      private var dictionary:Array;
      
      private var arrayClasses:Array;
      
      private var accelerationType:int;
      
      private var criteria:int;
      
      private var currentByte:int;
      
      private var bitPosition:int;
      
      private var buffer:uint = 0;
      
      private var pointer:uint = 0;
      
      private var source:uint;
      
      public function SWFExplorer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
            if(_loc2_ || _loc1_)
            {
               this.arrayClasses = new Array();
               if(_loc1_ && _loc2_)
               {
               }
               addr61:
               addEventListener(Event.COMPLETE,this.complete);
            }
            dataFormat = URLLoaderDataFormat.BINARY;
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr61);
            }
         }
      }
      
      private function complete(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this.parse(data);
         }
      }
      
      public function parse(param1:ByteArray, param2:String = "classes") : Array
      {
         var _loc19_:Boolean = false;
         var _loc20_:Boolean = true;
         var _loc14_:Array = null;
         var _loc15_:* = 0;
         var _loc16_:* = 0;
         var _loc17_:* = 0;
         var _loc18_:* = null;
         if(_loc20_ || _loc3_)
         {
            this.stream = param1;
            if(!_loc19_)
            {
               this.arrayClasses = new Array();
               if(_loc20_)
               {
                  this.stream.position = 0;
                  if(_loc19_)
                  {
                  }
                  addr74:
                  this.stream.endian = Endian.LITTLE_ENDIAN;
                  if(_loc20_)
                  {
                     this.length = this.stream.readUnsignedInt();
                     if(!_loc19_)
                     {
                        addr88:
                        this.stream.endian = Endian.BIG_ENDIAN;
                        if(!(_loc19_ && Boolean(param1)))
                        {
                           this.swf = new ByteArray();
                           if(_loc20_)
                           {
                              addr106:
                              this.stream.readBytes(this.swf,0);
                              if(_loc20_)
                              {
                              }
                           }
                           if(this.compressed == SWFExplorer.COMPRESSED)
                           {
                              if(_loc19_)
                              {
                              }
                           }
                        }
                     }
                  }
                  addr124:
                  var _loc3_:uint = this.swf.readUnsignedByte();
                  §§push(_loc3_);
                  if(_loc20_)
                  {
                     §§push(uint(§§pop() >> 3));
                  }
                  var _loc4_:* = §§pop();
                  §§push(_loc4_);
                  if(!_loc19_)
                  {
                     §§push(uint(§§pop() - 3));
                  }
                  var _loc5_:* = §§pop();
                  §§push(_loc3_);
                  if(!_loc19_)
                  {
                     §§push(uint(§§pop() & 7));
                  }
                  var _loc6_:* = §§pop();
                  if(!_loc19_)
                  {
                     this.source = this.swf.readUnsignedByte();
                  }
                  §§push(this.readBits(_loc5_));
                  if(!_loc19_)
                  {
                     §§push(uint(§§pop() | (_loc6_ << _loc5_) / 20));
                  }
                  var _loc7_:* = §§pop();
                  §§push(this.readBits(_loc4_));
                  if(_loc20_ || Boolean(param1))
                  {
                     §§push(uint(§§pop() / 20));
                  }
                  var _loc8_:* = §§pop();
                  §§push(this.readBits(_loc4_));
                  if(!(_loc19_ && Boolean(this)))
                  {
                     §§push(uint(§§pop() / 20));
                  }
                  var _loc9_:* = §§pop();
                  §§push(this.readBits(_loc4_));
                  if(_loc20_ || Boolean(param1))
                  {
                     §§push(uint(§§pop() / 20));
                  }
                  var _loc10_:* = §§pop();
                  var _loc11_:uint = uint(this.swf.readShort() & 0xFF);
                  var _loc12_:uint = uint(this.swf.readShort());
                  §§push(_loc12_);
                  if(!(_loc19_ && Boolean(param2)))
                  {
                     §§push(§§pop() >> 8);
                     if(!_loc19_)
                     {
                        addr254:
                        §§push(255);
                        if(_loc20_)
                        {
                           §§push(§§pop() & §§pop());
                           if(_loc20_ || Boolean(param1))
                           {
                           }
                           addr255:
                           §§push(§§pop());
                        }
                        §§goto(addr255);
                        §§push(§§pop() | §§pop());
                     }
                     §§push(_loc12_ & 0xFF);
                     if(!_loc19_)
                     {
                        §§push(§§pop() << 8);
                     }
                     §§goto(addr254);
                  }
                  var _loc13_:* = §§pop();
                  if(!(_loc19_ && Boolean(param2)))
                  {
                     this.swf.endian = Endian.LITTLE_ENDIAN;
                     if(_loc20_ || Boolean(_loc3_))
                     {
                        this.dictionary = this.browseTables();
                        if(_loc20_ || Boolean(param2))
                        {
                        }
                        addr305:
                        this.criteria = SWFExplorer.SYMBOLCLASS;
                        addr309:
                        _loc14_ = this.dictionary.filter(this.filter);
                        if(_loc14_.length > 0)
                        {
                           if(!_loc19_)
                           {
                              this.swf.position = _loc14_[0].offset;
                              if(_loc19_)
                              {
                              }
                              addr347:
                              loop0:
                              while(true)
                              {
                                 §§push(_loc15_);
                                 loop1:
                                 while(true)
                                 {
                                    §§push(_loc16_);
                                    loop2:
                                    while(true)
                                    {
                                       if(§§pop() < §§pop())
                                       {
                                          this.swf.readUnsignedShort();
                                          if(!(_loc20_ || Boolean(param1)))
                                          {
                                             break;
                                          }
                                          §§push(this.swf.readByte());
                                          if(!(_loc19_ && Boolean(param2)))
                                          {
                                             _loc17_ = §§pop();
                                             if(!(_loc19_ && Boolean(this)))
                                             {
                                                §§push(new String());
                                                if(!(_loc19_ && Boolean(this)))
                                                {
                                                   _loc18_ = §§pop();
                                                   if(_loc19_ && Boolean(param2))
                                                   {
                                                   }
                                                }
                                                while(true)
                                                {
                                                   §§push(§§pop() + String.fromCharCode(_loc17_));
                                                   addr406:
                                                   while(true)
                                                   {
                                                      _loc18_ = §§pop();
                                                      if(!(_loc19_ && Boolean(param2)))
                                                      {
                                                         §§push(this.swf.readByte());
                                                         if(!_loc20_)
                                                         {
                                                            continue loop1;
                                                         }
                                                         _loc17_ = §§pop();
                                                         if(_loc19_)
                                                         {
                                                         }
                                                         _loc15_++;
                                                         if(_loc20_)
                                                         {
                                                            break loop2;
                                                         }
                                                      }
                                                      break;
                                                   }
                                                }
                                                addr401:
                                             }
                                             while(true)
                                             {
                                                §§push(_loc17_);
                                                if(_loc19_ && Boolean(param1))
                                                {
                                                   continue loop1;
                                                }
                                             }
                                          }
                                          while(true)
                                          {
                                             §§push(0);
                                             if(_loc19_ && Boolean(_loc3_))
                                             {
                                                break;
                                             }
                                             if(§§pop() == §§pop())
                                             {
                                                if(!_loc19_)
                                                {
                                                   §§push(this.arrayClasses);
                                                   if(_loc20_ || Boolean(param2))
                                                   {
                                                      §§pop().push(_loc18_);
                                                      if(_loc20_)
                                                      {
                                                         §§goto(addr455);
                                                      }
                                                   }
                                                   §§goto(addr543);
                                                }
                                                §§goto(addr468);
                                             }
                                             else
                                             {
                                                §§push(_loc18_);
                                                if(_loc20_)
                                                {
                                                   §§goto(addr401);
                                                }
                                                §§goto(addr406);
                                             }
                                          }
                                          continue;
                                       }
                                       addr477:
                                       if(_loc20_ || Boolean(_loc3_))
                                       {
                                          addr468:
                                       }
                                       dispatchEvent(new SWFExplorerEvent(SWFExplorerEvent.COMPLETE,this.arrayClasses));
                                    }
                                    continue loop0;
                                 }
                              }
                           }
                           §§push(int(this.swf.readUnsignedShort()));
                           if(!_loc19_)
                           {
                              _loc16_ = §§pop();
                              if(!(_loc19_ && Boolean(_loc3_)))
                              {
                                 §§push(0);
                              }
                              §§goto(addr347);
                           }
                           _loc15_ = §§pop();
                           §§goto(addr347);
                        }
                        else
                        {
                           dispatchEvent(new SWFExplorerErrorEvent(SWFExplorerErrorEvent.NO_DEFINITIONS));
                           if(!_loc19_)
                           {
                              §§goto(addr477);
                           }
                        }
                        addr543:
                        return §§pop();
                        §§push(this.arrayClasses);
                     }
                  }
                  if(param2 == SWFExplorer.CLASSES)
                  {
                     if(_loc20_ || Boolean(param2))
                     {
                        §§goto(addr305);
                     }
                     §§goto(addr309);
                  }
                  else if(param2 == SWFExplorer.ACCELERATION)
                  {
                     if(_loc20_)
                     {
                        this.criteria = SWFExplorer.FILEATTRIBUTES;
                     }
                     _loc14_ = this.dictionary.filter(this.filter);
                     if(_loc14_.length > 0)
                     {
                        if(!(_loc19_ && Boolean(this)))
                        {
                           this.swf.position = _loc14_[0].offset;
                           if(_loc20_)
                           {
                           }
                        }
                        §§push(this);
                        §§push(this.swf.readByte() & 0xE0);
                        if(!_loc19_)
                        {
                           §§push(§§pop() >> 5);
                        }
                        §§pop().accelerationType = §§pop();
                     }
                  }
                  §§goto(addr305);
               }
               this.compressed = this.stream.readUnsignedByte();
               if(_loc19_)
               {
               }
               §§goto(addr74);
            }
            this.stream.position += 2;
            if(!_loc19_)
            {
               this.version = this.stream.readUnsignedByte();
               if(!_loc19_)
               {
                  §§goto(addr74);
               }
               §§goto(addr106);
            }
            §§goto(addr88);
         }
         this.swf.uncompress();
         §§goto(addr124);
      }
      
      private function readBits(param1:uint) : uint
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(!(_loc8_ && Boolean(_loc2_)))
         {
            this.buffer = 0;
         }
         var _loc4_:* = 0;
         loop0:
         while(true)
         {
            §§push(_loc4_);
            if(!(_loc8_ && Boolean(_loc2_)))
            {
               while(§§pop() < param1)
               {
                  §§push(1);
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§push(§§pop() << 7);
                     if(_loc8_ && Boolean(_loc2_))
                     {
                     }
                     addr76:
                     §§push(§§pop());
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        _loc2_ = §§pop();
                        if(_loc7_)
                        {
                           §§push(uint((this.source & _loc2_) != 0));
                           if(_loc7_ || Boolean(_loc2_))
                           {
                           }
                           addr182:
                           §§push(uint(§§pop() + 1));
                           if(!(_loc7_ || Boolean(this)))
                           {
                              break loop0;
                           }
                           _loc4_ = §§pop();
                           if(_loc8_)
                           {
                              break;
                           }
                           continue loop0;
                        }
                        addr179:
                        §§push(_loc4_);
                        if(_loc8_)
                        {
                           continue;
                        }
                        §§goto(addr182);
                     }
                     _loc3_ = §§pop();
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        §§push(this);
                        §§push(this.buffer);
                        §§push(_loc3_);
                        §§push(param1 - 1);
                        if(_loc7_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() - _loc4_);
                        }
                        §§pop().buffer = §§pop() | §§pop() << §§pop();
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(this.pointer);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              if(§§pop() == 8)
                              {
                                 if(_loc8_ && Boolean(this))
                                 {
                                    continue loop0;
                                 }
                              }
                              §§goto(addr179);
                           }
                           §§goto(addr182);
                        }
                        break;
                     }
                     this.source = this.swf.readUnsignedByte();
                     if(!_loc8_)
                     {
                        this.pointer = 0;
                        if(!(_loc7_ || Boolean(_loc3_)))
                        {
                           continue loop0;
                        }
                        §§goto(addr179);
                     }
                     break;
                  }
                  var _loc5_:* = this;
                  §§push(_loc5_.pointer);
                  if(_loc7_)
                  {
                     §§push(§§pop());
                     if(_loc7_ || Boolean(param1))
                     {
                        §§push(§§pop() + 1);
                     }
                     var _loc6_:* = §§pop();
                     if(_loc7_)
                     {
                        _loc5_.pointer = _loc6_;
                     }
                  }
                  §§goto(addr76);
                  §§push(§§pop() >> §§pop());
               }
               §§push(this.buffer);
            }
            break;
         }
         return §§pop();
      }
      
      private function filter(param1:TagInfos, param2:int, param3:Array) : Boolean
      {
         return param1.tag == this.criteria;
      }
      
      private function browseTables() : Array
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:* = 0;
         var _loc2_:* = 0;
         var _loc4_:TagInfos = null;
         var _loc3_:Array = new Array();
         while(true)
         {
            §§push(this.swf.readShort() >> 6);
            if(!_loc7_)
            {
               §§push(1023);
               if(!_loc7_)
               {
                  §§push(§§pop() & §§pop());
                  if(_loc6_)
                  {
                  }
                  addr167:
                  if(!§§pop())
                  {
                     break;
                  }
                  _loc4_ = new TagInfos();
                  _loc4_.tag = _loc1_;
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     _loc4_.offset = this.swf.position;
                     if(_loc6_)
                     {
                        this.swf.position -= 2;
                        if(!_loc6_)
                        {
                           continue;
                        }
                        §§push(this.swf.readShort() & 0x3F);
                        if(_loc6_)
                        {
                           _loc2_ = §§pop();
                           if(!_loc7_)
                           {
                              §§push(_loc2_);
                              if(_loc6_)
                              {
                                 if(§§pop() < SWFExplorer.FULL)
                                 {
                                    if(_loc7_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(int(this.swf.readUnsignedInt()));
                                 }
                                 addr127:
                                 _loc4_.endOffset = this.swf.position;
                                 if(!_loc6_)
                                 {
                                    continue;
                                 }
                              }
                           }
                           addr134:
                           _loc3_.push(_loc4_);
                           continue;
                        }
                        _loc2_ = §§pop();
                        if(_loc6_)
                        {
                           _loc4_.offset = this.swf.position;
                           if(_loc6_ || Boolean(_loc3_))
                           {
                           }
                           §§goto(addr134);
                        }
                        this.swf.position += _loc2_;
                        if(!_loc6_)
                        {
                           continue;
                        }
                        §§goto(addr127);
                     }
                     addr97:
                     §§goto(addr127);
                  }
                  this.swf.position += _loc2_;
                  if(!(_loc7_ && Boolean(_loc2_)))
                  {
                     §§goto(addr97);
                  }
                  §§goto(addr134);
               }
               addr158:
               var _loc5_:* = §§pop();
               if(!_loc7_)
               {
                  §§push(§§pop());
                  if(_loc6_)
                  {
                  }
                  addr166:
                  §§goto(addr167);
               }
               _loc1_ = §§pop();
               §§goto(addr166);
               §§push(_loc5_);
            }
            §§goto(addr158);
         }
         return _loc3_;
      }
      
      public function getDefinitions() : Array
      {
         return this.arrayClasses;
      }
      
      public function getTotalDefinitions() : uint
      {
         return this.arrayClasses.length;
      }
      
      public function get acceleration() : int
      {
         return this.accelerationType;
      }
   }
}

final class TagInfos
{
   public var offset:int;
   
   public var endOffset:int;
   
   public var tag:int;
   
   public function TagInfos()
   {
      super();
   }
}
