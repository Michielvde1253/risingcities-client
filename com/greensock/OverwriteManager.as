package com.greensock
{
   import com.greensock.core.*;
   
   public final class OverwriteManager
   {
      public static var enabled:Boolean;
      
      public static var mode:int;
      
      public static const ALL_ONSTART:int = 4;
      
      public static const ALL_IMMEDIATE:int = 1;
      
      public static const AUTO:int = 2;
      
      public static const version:Number = 6.1;
      
      public static const NONE:int = 0;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || _loc1_)
      {
         version = 6.1;
         if(!_loc2_)
         {
            NONE = 0;
            if(!_loc2_)
            {
               ALL_IMMEDIATE = 1;
               if(!_loc2_)
               {
                  AUTO = 2;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         §§goto(addr59);
      }
      
      public static const CONCURRENT:int = 3;
      
      if(!_loc2_)
      {
         addr59:
         ALL_ONSTART = 4;
         if(_loc1_ || OverwriteManager)
         {
         }
         §§goto(addr69);
      }
      addr69:
      
      public static const PREEXISTING:int = 5;
      
      public function OverwriteManager()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      public static function getGlobalPaused(param1:TweenCore) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = false;
         while(param1)
         {
            §§push(param1.cachedPaused);
            if(_loc3_)
            {
               _loc2_ = §§pop();
               if(_loc4_)
               {
                  break;
               }
            }
            if(§§pop())
            {
               if(!(_loc3_ && _loc2_))
               {
                  §§push(true);
                  if(_loc4_ || Boolean(param1))
                  {
                  }
                  §§goto(addr63);
               }
               break;
            }
            param1 = param1.timeline;
         }
         addr63:
         _loc2_;
         return §§pop();
      }
      
      public static function init(param1:int = 2) : int
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(TweenLite.version < 11.6)
            {
               if(!_loc3_)
               {
                  addr62:
                  enabled = true;
               }
            }
            else
            {
               TweenLite.overwriteManager = OverwriteManager;
               if(!(_loc2_ && _loc3_))
               {
                  mode = param1;
                  if(_loc3_)
                  {
                     §§goto(addr62);
                  }
               }
            }
            return mode;
         }
         throw new Error("Warning: Your TweenLite class needs to be updated to work with OverwriteManager (or you may need to clear your ASO files). Please download and install the latest version from http://www.tweenlite.com.");
      }
      
      public static function manageOverwrites(param1:TweenLite, param2:Object, param3:Array, param4:int) : Boolean
      {
         var _loc20_:Boolean = true;
         var _loc21_:Boolean = false;
         var _loc5_:* = 0;
         var _loc6_:* = false;
         var _loc7_:TweenLite = null;
         var _loc13_:* = 0;
         var _loc14_:* = NaN;
         var _loc15_:* = NaN;
         var _loc16_:TweenCore = null;
         var _loc17_:* = NaN;
         var _loc18_:SimpleTimeline = null;
         if(_loc20_)
         {
            §§push(param4);
            if(!_loc21_)
            {
               if(§§pop() >= 4)
               {
                  if(!_loc21_)
                  {
                     §§push(int(param3.length));
                     if(!(_loc21_ && OverwriteManager))
                     {
                        _loc13_ = §§pop();
                        if(_loc21_)
                        {
                        }
                        addr58:
                        while(_loc5_ < _loc13_)
                        {
                           _loc7_ = param3[_loc5_];
                           if(_loc7_ != param1)
                           {
                              if(_loc20_ || Boolean(param3))
                              {
                                 §§push(_loc7_.setEnabled(false,false));
                                 if(_loc20_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc21_)
                                       {
                                          §§push(true);
                                          if(_loc20_ || Boolean(param3))
                                          {
                                          }
                                          §§goto(addr109);
                                       }
                                       continue;
                                    }
                                    addr95:
                                 }
                                 _loc6_ = §§pop();
                                 if(_loc20_)
                                 {
                                    §§goto(addr95);
                                 }
                              }
                              addr101:
                              break;
                           }
                           if(param4 == 5)
                           {
                              if(!_loc20_)
                              {
                                 continue;
                              }
                              §§goto(addr101);
                           }
                           _loc5_++;
                           if(_loc20_)
                           {
                              continue;
                           }
                        }
                        addr109:
                        return §§pop();
                        §§push(_loc6_);
                     }
                  }
               }
               var _loc8_:* = param1.cachedStartTime + 1e-10;
               var _loc9_:Array = [];
               var _loc10_:Array = [];
               var _loc11_:int = 0;
               var _loc12_:int = 0;
               if(!(_loc21_ && Boolean(param3)))
               {
                  §§push(param3);
                  if(_loc20_ || Boolean(param1))
                  {
                     §§push(int(§§pop().length));
                     if(_loc20_)
                     {
                        _loc5_ = §§pop();
                        if(!(_loc21_ && OverwriteManager))
                        {
                           addr426:
                           while(true)
                           {
                              §§push(_loc5_);
                              if(_loc20_ || Boolean(param1))
                              {
                                 §§push(§§pop() - 1);
                                 if(_loc21_ && Boolean(param2))
                                 {
                                 }
                              }
                              break;
                           }
                           loop2:
                           while(true)
                           {
                              §§push(§§pop());
                              if(_loc20_)
                              {
                                 addr1087:
                                 while(true)
                                 {
                                    §§push(§§pop());
                                    if(_loc21_)
                                    {
                                    }
                                    addr1092:
                                    addr1093:
                                    loop3:
                                    while(§§pop() > §§pop())
                                    {
                                       §§push(TweenLite(_loc9_[_loc5_]).setEnabled(false,false));
                                       if(!(_loc21_ && Boolean(param3)))
                                       {
                                          addr1073:
                                          if(§§pop())
                                          {
                                             if(_loc21_)
                                             {
                                             }
                                             break;
                                          }
                                          while(true)
                                          {
                                             §§push(_loc5_);
                                             if(!(_loc21_ && Boolean(param3)))
                                             {
                                                addr1081:
                                                while(true)
                                                {
                                                   §§push(§§pop() - 1);
                                                   if(_loc20_)
                                                   {
                                                      continue loop2;
                                                   }
                                                }
                                                addr1081:
                                             }
                                             addr1091:
                                             while(true)
                                             {
                                                continue loop3;
                                             }
                                          }
                                          addr1073:
                                       }
                                       while(true)
                                       {
                                          _loc6_ = §§pop();
                                          if(_loc21_)
                                          {
                                             break loop3;
                                          }
                                          §§goto(addr1073);
                                       }
                                    }
                                    §§goto(addr1094);
                                 }
                                 addr1087:
                              }
                              addr1090:
                              while(true)
                              {
                                 _loc5_ = §§pop();
                                 §§goto(addr1091);
                              }
                           }
                           addr1084:
                           addr426:
                        }
                        while(true)
                        {
                           §§push(true);
                           if(!(_loc21_ && Boolean(param3)))
                           {
                              §§goto(addr1063);
                           }
                           break;
                        }
                        addr1094:
                        return _loc6_;
                        addr1055:
                     }
                     loop8:
                     while(true)
                     {
                        §§push(§§pop());
                        if(_loc20_ || Boolean(param2))
                        {
                           §§push(§§pop());
                           if(!_loc21_)
                           {
                              _loc5_ = §§pop();
                              if(_loc20_)
                              {
                                 §§push(-1);
                                 if(!_loc21_)
                                 {
                                    if(§§pop() <= §§pop())
                                    {
                                       if(_loc20_)
                                       {
                                          §§push(_loc11_);
                                          if(!_loc21_)
                                          {
                                             §§push(0);
                                             if(_loc20_)
                                             {
                                             }
                                             loop20:
                                             while(true)
                                             {
                                                §§push(§§pop());
                                                if(!(_loc21_ && Boolean(param1)))
                                                {
                                                   break loop8;
                                                }
                                                addr1031:
                                                while(true)
                                                {
                                                   if(§§pop() <= §§pop())
                                                   {
                                                      if(!_loc21_)
                                                      {
                                                         §§goto(addr1094);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr1055);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      _loc7_ = _loc9_[_loc5_];
                                                      §§push(_loc7_.killVars(param2));
                                                      if(_loc20_ || Boolean(param1))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc20_)
                                                            {
                                                               §§push(true);
                                                               if(!(_loc21_ && OverwriteManager))
                                                               {
                                                                  _loc6_ = §§pop();
                                                                  if(_loc21_)
                                                                  {
                                                                  }
                                                                  addr999:
                                                                  _loc7_.setEnabled(false,false);
                                                                  while(true)
                                                                  {
                                                                     §§push(_loc5_);
                                                                     if(!_loc21_)
                                                                     {
                                                                        addr1006:
                                                                        while(true)
                                                                        {
                                                                           §§push(§§pop() - 1);
                                                                           if(_loc20_)
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(!_loc20_)
                                                                              {
                                                                                 break loop8;
                                                                              }
                                                                              continue loop20;
                                                                           }
                                                                        }
                                                                        addr1006:
                                                                     }
                                                                  }
                                                                  addr1003:
                                                               }
                                                               addr985:
                                                               §§pop();
                                                               if(_loc20_ || Boolean(param3))
                                                               {
                                                               }
                                                               §§goto(addr1003);
                                                            }
                                                            §§push(_loc7_.initted);
                                                         }
                                                         §§push(_loc7_.cachedPT1 == null);
                                                         if(_loc20_ || Boolean(param2))
                                                         {
                                                            if(§§pop())
                                                            {
                                                               if(_loc20_)
                                                               {
                                                                  §§goto(addr985);
                                                               }
                                                            }
                                                         }
                                                      }
                                                      if(§§pop())
                                                      {
                                                         if(!_loc21_)
                                                         {
                                                            §§goto(addr999);
                                                         }
                                                      }
                                                      §§goto(addr999);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr1081);
                                       }
                                       addr476:
                                       §§push(param1.cachedTimeScale);
                                       if(_loc20_ || Boolean(param1))
                                       {
                                          _loc14_ = §§pop();
                                          if(_loc20_)
                                          {
                                             §§push(_loc8_);
                                             if(!(_loc21_ && Boolean(param1)))
                                             {
                                                §§push(§§pop());
                                             }
                                          }
                                          §§goto(addr1094);
                                       }
                                       _loc15_ = §§pop();
                                       if(_loc20_ || Boolean(param3))
                                       {
                                          addr506:
                                          _loc18_ = param1.timeline;
                                          if(_loc20_ || OverwriteManager)
                                          {
                                             loop9:
                                             while(true)
                                             {
                                                if(!_loc18_)
                                                {
                                                   if(_loc20_ || Boolean(param3))
                                                   {
                                                   }
                                                   addr610:
                                                   loop13:
                                                   while(true)
                                                   {
                                                      §§push(_loc5_);
                                                      if(_loc20_ || Boolean(param3))
                                                      {
                                                         §§push(§§pop() - 1);
                                                         if(!(_loc21_ && Boolean(param1)))
                                                         {
                                                            §§push(§§pop());
                                                            if(!(_loc21_ && Boolean(param2)))
                                                            {
                                                               §§push(§§pop());
                                                               if(_loc21_)
                                                               {
                                                               }
                                                               while(true)
                                                               {
                                                                  if(§§pop() <= §§pop())
                                                                  {
                                                                     addr881:
                                                                     §§push(_loc12_);
                                                                     if(!(_loc21_ && Boolean(param3)))
                                                                     {
                                                                        §§push(0);
                                                                        if(!_loc21_)
                                                                        {
                                                                           if(§§pop() == §§pop())
                                                                           {
                                                                              if(!_loc21_)
                                                                              {
                                                                                 §§push(_loc6_);
                                                                                 if(_loc20_)
                                                                                 {
                                                                                    return §§pop();
                                                                                 }
                                                                              }
                                                                              §§goto(addr1094);
                                                                           }
                                                                        }
                                                                        §§goto(addr1092);
                                                                     }
                                                                     _loc5_ = §§pop();
                                                                     if(_loc20_)
                                                                     {
                                                                        §§push(param4);
                                                                        if(!(_loc21_ && Boolean(param1)))
                                                                        {
                                                                           §§push(2);
                                                                           if(!_loc21_)
                                                                           {
                                                                              if(§§pop() == §§pop())
                                                                              {
                                                                                 if(_loc20_ || Boolean(param1))
                                                                                 {
                                                                                    §§goto(addr999);
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr1087);
                                                                        }
                                                                        §§goto(addr1081);
                                                                     }
                                                                     §§goto(addr1073);
                                                                  }
                                                                  else
                                                                  {
                                                                     _loc16_ = _loc10_[_loc5_];
                                                                     §§push(_loc16_.cachedTimeScale);
                                                                     if(!(_loc21_ && Boolean(param3)))
                                                                     {
                                                                        §§push(§§pop());
                                                                        if(!(_loc21_ && Boolean(param3)))
                                                                        {
                                                                           _loc14_ = §§pop();
                                                                           if(!(_loc21_ && Boolean(param2)))
                                                                           {
                                                                              §§push(_loc16_.cachedStartTime);
                                                                              if(_loc20_ || Boolean(param2))
                                                                              {
                                                                              }
                                                                           }
                                                                           addr653:
                                                                           _loc18_ = _loc16_.timeline;
                                                                           if(!(_loc21_ && Boolean(param2)))
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 if(!_loc18_)
                                                                                 {
                                                                                    if(_loc20_ || Boolean(param2))
                                                                                    {
                                                                                       §§push(_loc14_);
                                                                                       if(_loc20_)
                                                                                       {
                                                                                          break;
                                                                                       }
                                                                                       addr734:
                                                                                       §§push(§§pop());
                                                                                       if(_loc20_)
                                                                                       {
                                                                                          §§push(§§pop());
                                                                                          if(_loc20_ || Boolean(param2))
                                                                                          {
                                                                                             _loc17_ = §§pop();
                                                                                             if(_loc20_)
                                                                                             {
                                                                                                §§push(_loc8_);
                                                                                                if(_loc20_)
                                                                                                {
                                                                                                   §§push(§§pop() <= §§pop());
                                                                                                   if(!_loc21_)
                                                                                                   {
                                                                                                      §§push(§§pop());
                                                                                                      if(!(_loc21_ && Boolean(param2)))
                                                                                                      {
                                                                                                         if(§§pop())
                                                                                                         {
                                                                                                            if(!_loc21_)
                                                                                                            {
                                                                                                               §§pop();
                                                                                                               if(_loc20_ || Boolean(param3))
                                                                                                               {
                                                                                                               }
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      addr818:
                                                                                                      if(!§§pop())
                                                                                                      {
                                                                                                         if(_loc20_)
                                                                                                         {
                                                                                                            addr821:
                                                                                                            §§pop();
                                                                                                            if(_loc21_ && Boolean(param3))
                                                                                                            {
                                                                                                            }
                                                                                                            addr841:
                                                                                                            var _loc19_:*;
                                                                                                            _loc9_[_loc19_ = _loc12_++] = _loc16_;
                                                                                                            continue loop13;
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   addr833:
                                                                                                   if(!§§pop())
                                                                                                   {
                                                                                                      continue loop13;
                                                                                                   }
                                                                                                   if(!(_loc20_ || Boolean(param3)))
                                                                                                   {
                                                                                                      continue loop13;
                                                                                                   }
                                                                                                   §§goto(addr841);
                                                                                                }
                                                                                                addr785:
                                                                                                §§push(§§pop() * _loc14_);
                                                                                                if(_loc21_ && Boolean(param2))
                                                                                                {
                                                                                                }
                                                                                                addr809:
                                                                                                §§push(§§pop() > §§pop());
                                                                                                if(!(_loc21_ && Boolean(param1)))
                                                                                                {
                                                                                                   §§goto(addr818);
                                                                                                   §§push(§§pop());
                                                                                                }
                                                                                                §§goto(addr821);
                                                                                             }
                                                                                             addr797:
                                                                                             §§push(1e-10);
                                                                                             if(!_loc21_)
                                                                                             {
                                                                                                §§push(§§pop() + §§pop());
                                                                                                if(_loc21_ && Boolean(param3))
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr809);
                                                                                          }
                                                                                          addr794:
                                                                                          §§push(§§pop() + §§pop());
                                                                                          if(_loc20_)
                                                                                          {
                                                                                             §§goto(addr797);
                                                                                          }
                                                                                       }
                                                                                       addr831:
                                                                                       §§goto(addr833);
                                                                                       §§push(§§pop() == 0);
                                                                                    }
                                                                                    §§goto(addr831);
                                                                                    §§push(_loc16_.cachedDuration);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§push(_loc14_);
                                                                                    if(_loc21_ && Boolean(param1))
                                                                                    {
                                                                                       break;
                                                                                    }
                                                                                    §§push(§§pop() * _loc18_.cachedTimeScale);
                                                                                    if(!_loc21_)
                                                                                    {
                                                                                       §§push(§§pop());
                                                                                       if(!_loc21_)
                                                                                       {
                                                                                          _loc14_ = §§pop();
                                                                                          if(!_loc20_)
                                                                                          {
                                                                                             continue loop13;
                                                                                          }
                                                                                          §§push(_loc15_);
                                                                                          if(_loc20_ || Boolean(param1))
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr831);
                                                                                       }
                                                                                       §§push(§§pop() + _loc18_.cachedStartTime);
                                                                                       if(_loc20_)
                                                                                       {
                                                                                          _loc15_ = §§pop();
                                                                                          if(_loc20_ || Boolean(param3))
                                                                                          {
                                                                                             continue;
                                                                                          }
                                                                                       }
                                                                                       §§goto(addr797);
                                                                                    }
                                                                                 }
                                                                                 addr808:
                                                                                 §§goto(addr809);
                                                                                 _loc18_ = _loc18_.timeline;
                                                                              }
                                                                              §§push(_loc15_);
                                                                              if(!_loc21_)
                                                                              {
                                                                                 §§push(§§pop() * §§pop());
                                                                                 if(_loc20_ || Boolean(param3))
                                                                                 {
                                                                                    §§goto(addr734);
                                                                                 }
                                                                                 §§goto(addr808);
                                                                              }
                                                                              §§goto(addr794);
                                                                           }
                                                                           §§push(_loc17_);
                                                                           if(!_loc21_)
                                                                           {
                                                                              §§push(_loc16_.totalDuration);
                                                                              if(_loc20_ || Boolean(param2))
                                                                              {
                                                                              }
                                                                              §§goto(addr785);
                                                                           }
                                                                           §§goto(addr734);
                                                                        }
                                                                        §§push(§§pop());
                                                                     }
                                                                     _loc15_ = §§pop();
                                                                     §§goto(addr653);
                                                                  }
                                                               }
                                                               addr880:
                                                            }
                                                            _loc5_ = §§pop();
                                                         }
                                                      }
                                                      addr879:
                                                      while(true)
                                                      {
                                                         §§goto(addr880);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(_loc14_);
                                                   if(!_loc21_)
                                                   {
                                                      addr564:
                                                      §§push(§§pop() * _loc18_.cachedTimeScale);
                                                      if(_loc21_)
                                                      {
                                                      }
                                                      while(true)
                                                      {
                                                         _loc15_ = §§pop();
                                                         if(!_loc20_)
                                                         {
                                                            break;
                                                         }
                                                         continue loop9;
                                                      }
                                                      addr564:
                                                   }
                                                   §§push(§§pop());
                                                   if(_loc20_ || Boolean(param1))
                                                   {
                                                      _loc14_ = §§pop();
                                                      if(_loc21_ && OverwriteManager)
                                                      {
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      §§push(§§pop() + _loc18_.cachedStartTime);
                                                      if(_loc20_)
                                                      {
                                                         §§goto(addr564);
                                                      }
                                                      break loop9;
                                                   }
                                                   addr558:
                                                }
                                                §§push(_loc14_);
                                                if(_loc20_)
                                                {
                                                   §§push(§§pop() * _loc15_);
                                                   if(!(_loc21_ && Boolean(param1)))
                                                   {
                                                      break;
                                                   }
                                                }
                                                addr593:
                                                _loc8_ = §§pop();
                                                if(!(_loc21_ && Boolean(param3)))
                                                {
                                                   §§push(_loc11_);
                                                   if(_loc20_)
                                                   {
                                                      §§push(§§pop());
                                                      if(_loc20_)
                                                      {
                                                         _loc5_ = §§pop();
                                                         if(_loc20_)
                                                         {
                                                         }
                                                         §§goto(addr881);
                                                      }
                                                   }
                                                   §§goto(addr879);
                                                }
                                                §§goto(addr610);
                                                _loc18_ = _loc18_.timeline;
                                             }
                                             §§goto(addr593);
                                             §§push(§§pop());
                                          }
                                          while(true)
                                          {
                                             §§push(_loc15_);
                                             if(!(_loc21_ && Boolean(param3)))
                                             {
                                                §§goto(addr558);
                                             }
                                             §§goto(addr564);
                                          }
                                       }
                                       §§goto(addr1093);
                                    }
                                    else
                                    {
                                       §§push(param3);
                                    }
                                    §§goto(addr1084);
                                 }
                                 §§goto(addr1090);
                              }
                              addr909:
                              §§push(§§pop());
                              if(!(_loc21_ && OverwriteManager))
                              {
                                 §§goto(addr881);
                              }
                              §§goto(addr1006);
                           }
                           if(§§pop() != §§pop())
                           {
                              if(_loc20_ || OverwriteManager)
                              {
                                 §§goto(addr476);
                              }
                              §§goto(addr506);
                           }
                           §§goto(addr881);
                        }
                        break;
                     }
                     while(true)
                     {
                        _loc5_ = §§pop();
                        if(_loc20_ || Boolean(param2))
                        {
                           §§push(-1);
                           if(!_loc21_)
                           {
                              §§goto(addr1031);
                           }
                           §§goto(addr1087);
                        }
                        break;
                     }
                     §§goto(addr1091);
                  }
                  while(true)
                  {
                     _loc7_ = §§pop()[_loc5_];
                     §§push(_loc7_ == param1);
                     if(_loc20_ || Boolean(param3))
                     {
                        §§push(§§pop());
                        if(_loc20_)
                        {
                           if(!§§pop())
                           {
                              if(!_loc21_)
                              {
                                 §§pop();
                                 addr294:
                                 if(!_loc21_)
                                 {
                                    §§push(_loc7_.gc);
                                    if(_loc20_ || Boolean(param1))
                                    {
                                    }
                                    addr375:
                                    addr376:
                                    if(§§pop())
                                    {
                                       if(_loc20_ || Boolean(param2))
                                       {
                                          addr384:
                                          §§pop();
                                          if(_loc20_ || OverwriteManager)
                                          {
                                             addr392:
                                             §§push(_loc8_);
                                             if(!_loc21_)
                                             {
                                                §§push(§§pop() - _loc7_.cachedStartTime);
                                             }
                                             §§push(§§pop() <= 2e-10);
                                             if(_loc20_ || OverwriteManager)
                                             {
                                             }
                                          }
                                          §§goto(addr426);
                                       }
                                    }
                                    §§push(!§§pop());
                                 }
                                 §§goto(addr426);
                              }
                              addr251:
                              if(§§pop())
                              {
                                 if(_loc21_)
                                 {
                                    addr369:
                                    §§push(param1.cachedDuration == 0);
                                    if(_loc20_)
                                    {
                                    }
                                    §§goto(addr375);
                                 }
                                 §§goto(addr426);
                              }
                              else
                              {
                                 if(_loc7_.timeline != param1.timeline)
                                 {
                                    if(!(_loc21_ && Boolean(param1)))
                                    {
                                       §§push(getGlobalPaused(_loc7_));
                                       if(!_loc21_)
                                       {
                                          if(!§§pop())
                                          {
                                             if(!_loc21_)
                                             {
                                                _loc10_[_loc19_ = _loc11_++] = _loc7_;
                                                if(!(_loc21_ && Boolean(param3)))
                                                {
                                                   if(_loc21_)
                                                   {
                                                      §§goto(addr369);
                                                   }
                                                   §§goto(addr426);
                                                }
                                                addr425:
                                                §§goto(addr426);
                                             }
                                          }
                                          §§goto(addr294);
                                       }
                                    }
                                    §§goto(addr392);
                                 }
                                 else
                                 {
                                    §§push(_loc7_.cachedStartTime <= _loc8_);
                                    if(!(_loc21_ && Boolean(param2)))
                                    {
                                       addr306:
                                       §§push(§§pop());
                                       if(_loc20_)
                                       {
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc20_ || OverwriteManager)
                                          {
                                          }
                                          §§goto(addr375);
                                       }
                                    }
                                 }
                                 addr366:
                                 §§pop();
                                 if(_loc20_)
                                 {
                                    §§goto(addr369);
                                 }
                              }
                              addr416:
                              _loc9_[_loc19_ = _loc12_++] = _loc7_;
                              §§goto(addr425);
                           }
                           §§push(§§pop());
                           if(!(_loc21_ && Boolean(param3)))
                           {
                              if(!§§pop())
                              {
                                 if(!_loc21_)
                                 {
                                    §§pop();
                                    if(_loc20_ || Boolean(param2))
                                    {
                                       §§push(!_loc7_.initted);
                                       if(!(_loc21_ && OverwriteManager))
                                       {
                                          §§push(§§pop());
                                          if(_loc20_)
                                          {
                                             if(§§pop())
                                             {
                                                if(!(_loc21_ && Boolean(param2)))
                                                {
                                                   §§pop();
                                                   if(!_loc21_)
                                                   {
                                                      §§push(_loc8_);
                                                      if(!_loc21_)
                                                      {
                                                         §§push(§§pop() - _loc7_.cachedStartTime);
                                                         if(_loc20_ || OverwriteManager)
                                                         {
                                                            §§push(2e-10);
                                                            if(!_loc21_)
                                                            {
                                                               §§push(§§pop() <= §§pop());
                                                               if(_loc21_)
                                                               {
                                                               }
                                                               §§goto(addr375);
                                                            }
                                                            §§goto(addr392);
                                                         }
                                                      }
                                                      §§goto(addr392);
                                                   }
                                                   §§goto(addr426);
                                                }
                                                §§goto(addr366);
                                             }
                                          }
                                       }
                                       §§goto(addr306);
                                    }
                                    addr320:
                                    §§push(_loc7_.cachedStartTime + _loc7_.totalDuration + 1e-10 > _loc8_);
                                    if(!(_loc21_ && OverwriteManager))
                                    {
                                       addr336:
                                       §§push(§§pop());
                                       if(!(_loc21_ && Boolean(param1)))
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc21_)
                                             {
                                                §§pop();
                                                if(!_loc21_)
                                                {
                                                   §§push(!_loc7_.cachedPaused);
                                                   if(_loc21_)
                                                   {
                                                   }
                                                }
                                                §§goto(addr416);
                                             }
                                             §§goto(addr384);
                                          }
                                       }
                                       §§goto(addr376);
                                    }
                                 }
                                 §§push(§§pop());
                                 if(_loc21_)
                                 {
                                 }
                                 §§goto(addr375);
                              }
                              §§goto(addr251);
                           }
                           §§goto(addr306);
                        }
                        if(§§pop())
                        {
                           if(!(_loc21_ && Boolean(param1)))
                           {
                              §§pop();
                              if(_loc20_)
                              {
                                 §§goto(addr320);
                              }
                              §§goto(addr392);
                           }
                           §§goto(addr384);
                        }
                        §§goto(addr336);
                     }
                     if(§§pop())
                     {
                        if(_loc20_ || OverwriteManager)
                        {
                           §§goto(addr251);
                        }
                     }
                     §§goto(addr426);
                  }
               }
               §§push(_loc12_);
               if(!(_loc21_ && Boolean(param1)))
               {
                  §§goto(addr909);
               }
               §§goto(addr1006);
            }
            addr57:
            _loc5_ = §§pop();
            §§goto(addr58);
         }
         §§goto(addr57);
         §§push(0);
      }
   }
}

