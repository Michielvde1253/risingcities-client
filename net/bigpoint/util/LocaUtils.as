package net.bigpoint.util
{
   import flash.system.Capabilities;
   import mx.formatters.NumberBaseRoundType;
   import mx.formatters.NumberFormatter;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.view.common.components.LinkedText;
   
   public class LocaUtils
   {
      private static const GAME_NAME_1:String = "GAME_NAME_1";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         GAME_NAME_1 = "GAME_NAME_1";
         if(_loc2_ && _loc2_)
         {
         }
         §§goto(addr28);
      }
      
      private static const GAME_NAME_1_CAPITAL:String = "GAME_NAME_1_CAPITAL";
      
      addr28:
      
      public function LocaUtils()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
      
      public static function getThousendSeperatedNumber(param1:int) : String
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc3_:* = null;
         var _loc4_:* = null;
         var _loc2_:NumberFormatter = new NumberFormatter();
         if(_loc8_)
         {
            _loc2_.useThousandsSeparator = true;
            if(_loc7_ && Boolean(_loc2_))
            {
            }
            §§goto(addr46);
         }
         _loc2_.useNegativeSign = true;
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            addr46:
            _loc2_.rounding = NumberBaseRoundType.NONE;
            §§goto(addr50);
         }
         addr50:
         var _loc5_:String = Capabilities.language;
         var _loc6_:* = _loc5_;
         if(!_loc7_)
         {
            §§push("en");
            if(!(_loc7_ && LocaUtils))
            {
               §§push(_loc6_);
               if(_loc8_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc7_)
                     {
                        addr150:
                        §§push(1);
                        if(!(_loc8_ || Boolean(_loc3_)))
                        {
                           addr188:
                        }
                     }
                     addr158:
                  }
                  else
                  {
                     §§push("uk");
                     if(_loc8_)
                     {
                     }
                     addr184:
                     if(§§pop() === _loc6_)
                     {
                        addr185:
                        §§push(3);
                        if(_loc8_)
                        {
                           §§goto(addr188);
                        }
                     }
                     else
                     {
                        §§push(4);
                     }
                  }
                  §§goto(addr193);
               }
               addr142:
               if(§§pop() === §§pop())
               {
                  if(_loc8_ || LocaUtils)
                  {
                     §§goto(addr150);
                  }
                  §§goto(addr193);
               }
               else
               {
                  §§push("gb");
                  if(!_loc7_)
                  {
                     §§push(_loc6_);
                     if(_loc8_)
                     {
                        addr165:
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc7_ && Boolean(_loc2_)))
                           {
                              §§push(2);
                              if(_loc8_ || LocaUtils)
                              {
                              }
                           }
                           §§goto(addr193);
                        }
                        else
                        {
                           §§push("us");
                        }
                     }
                  }
                  §§goto(addr184);
               }
            }
            §§push(_loc6_);
            if(!_loc7_)
            {
               §§goto(addr142);
            }
            §§goto(addr165);
         }
         §§push(0);
         if(_loc7_)
         {
            §§goto(addr158);
         }
         addr193:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
            case 3:
               §§push(",");
               if(_loc8_)
               {
                  _loc3_ = §§pop();
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     §§push(".");
                     if(!(_loc8_ || LocaUtils))
                     {
                        addr102:
                        _loc4_ = §§pop();
                        if(_loc8_)
                        {
                           addr197:
                           _loc2_.thousandsSeparatorFrom = _loc3_;
                           if(_loc8_)
                           {
                              _loc2_.thousandsSeparatorTo = _loc3_;
                              if(_loc8_ || LocaUtils)
                              {
                              }
                           }
                           break;
                           addr105:
                        }
                     }
                     addr224:
                     _loc2_.decimalSeparatorTo = _loc4_;
                     break;
                  }
                  _loc2_.decimalSeparatorFrom = _loc4_;
                  if(_loc8_)
                  {
                     §§goto(addr224);
                  }
                  break;
               }
               _loc4_ = §§pop();
               if(_loc7_ && Boolean(param1))
               {
                  §§goto(addr105);
               }
               §§goto(addr197);
            default:
               §§push(".");
               if(!(_loc7_ && LocaUtils))
               {
                  _loc3_ = §§pop();
                  if(_loc8_ || Boolean(_loc2_))
                  {
                     §§push(",");
                  }
                  §§goto(addr197);
               }
               §§goto(addr102);
         }
         return String(_loc2_.format(param1));
      }
      
      public static function getDurationHM(param1:int) : String
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:* = "";
         var _loc3_:uint = Math.floor(param1 / 3600);
         var _loc4_:* = uint(Math.floor(param1 % 3600 / 60));
         var _loc5_:uint = param1 % 60;
         if(_loc6_ || Boolean(_loc3_))
         {
            §§push(_loc4_);
            if(_loc6_ || Boolean(param1))
            {
               §§push(0);
               if(!_loc7_)
               {
                  §§push(§§pop() == §§pop());
                  if(_loc6_)
                  {
                     if(§§pop())
                     {
                        if(_loc7_)
                        {
                        }
                     }
                     addr81:
                     if(§§pop())
                     {
                        if(!_loc7_)
                        {
                           §§push(1);
                           if(_loc6_ || Boolean(_loc2_))
                           {
                              addr93:
                              _loc4_ = §§pop();
                              if(_loc6_)
                              {
                              }
                              addr208:
                              §§push(_loc2_);
                              if(_loc6_)
                              {
                                 §§goto(addr212);
                              }
                              _loc2_ = §§pop();
                           }
                           addr184:
                           §§push(10);
                        }
                     }
                     §§push(_loc3_);
                     if(_loc6_)
                     {
                     }
                     §§goto(addr184);
                  }
                  §§pop();
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     §§push(_loc5_);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                           §§goto(addr81);
                           §§push(§§pop() > §§pop());
                        }
                     }
                     §§goto(addr93);
                  }
                  §§goto(addr208);
               }
               addr185:
               if(§§pop() < §§pop())
               {
                  if(_loc6_)
                  {
                     §§push(_loc2_);
                     if(_loc6_)
                     {
                        addr200:
                        _loc2_ = §§pop() + "0";
                        if(_loc6_ || LocaUtils)
                        {
                        }
                     }
                     §§goto(addr93);
                  }
               }
               §§goto(addr93);
            }
            §§push(10);
            if(!(_loc7_ && Boolean(_loc2_)))
            {
               if(§§pop() < §§pop())
               {
                  if(!(_loc7_ && Boolean(_loc3_)))
                  {
                     §§push(_loc2_);
                     if(!(_loc7_ && LocaUtils))
                     {
                        §§push("0");
                        if(_loc6_)
                        {
                           §§push(§§pop() + §§pop());
                           if(!(_loc7_ && LocaUtils))
                           {
                              _loc2_ = §§pop();
                              if(_loc7_ && Boolean(_loc2_))
                              {
                              }
                              addr183:
                              §§goto(addr184);
                              §§push(_loc4_);
                           }
                           §§goto(addr200);
                        }
                        addr164:
                        §§push(§§pop() + §§pop());
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(§§pop());
                           if(!(_loc7_ && Boolean(_loc2_)))
                           {
                              _loc2_ = §§pop();
                              if(!_loc7_)
                              {
                                 §§goto(addr183);
                              }
                           }
                        }
                        §§goto(addr200);
                     }
                     §§goto(addr93);
                  }
               }
               §§push(_loc2_);
               if(_loc6_ || Boolean(_loc3_))
               {
                  §§push(_loc3_);
                  if(_loc6_)
                  {
                     §§push(§§pop() + ":");
                     if(!_loc7_)
                     {
                        §§goto(addr164);
                     }
                     §§goto(addr200);
                  }
                  §§goto(addr212);
               }
               §§goto(addr93);
            }
            §§goto(addr185);
         }
         addr212:
         §§push(§§pop() + _loc4_);
         if(_loc7_ && Boolean(param1))
         {
         }
         _loc2_;
         return §§pop();
      }
      
      public static function getDuration(param1:int) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:* = "";
         var _loc3_:uint = Math.floor(param1 / 3600);
         var _loc4_:uint = Math.floor(param1 % 3600 / 60);
         var _loc5_:uint = param1 % 60;
         if(_loc7_ || Boolean(_loc2_))
         {
            §§push(_loc3_);
            if(_loc7_)
            {
               §§push(10);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc7_)
                     {
                        addr222:
                        §§push(_loc2_);
                        if(!_loc6_)
                        {
                           addr219:
                           §§push("0");
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(§§pop() + §§pop());
                              if(!_loc6_)
                              {
                                 _loc2_ = §§pop();
                                 if(_loc7_ || Boolean(param1))
                                 {
                                 }
                                 addr123:
                                 §§push(_loc4_);
                                 if(_loc7_ || LocaUtils)
                                 {
                                    §§push(10);
                                    if(_loc6_)
                                    {
                                    }
                                    addr207:
                                    if(§§pop() < §§pop())
                                    {
                                       if(_loc7_ || Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                              }
                              addr151:
                              _loc2_ = §§pop();
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 addr159:
                                 §§push(_loc2_);
                                 if(!(_loc6_ && Boolean(_loc2_)))
                                 {
                                    §§push(_loc4_);
                                    if(!_loc6_)
                                    {
                                       addr171:
                                       §§push(§§pop() + ":");
                                       if(_loc7_)
                                       {
                                          addr220:
                                          §§push(§§pop() + §§pop());
                                          if(_loc7_ || Boolean(_loc3_))
                                          {
                                             §§push(§§pop());
                                             if(!(_loc6_ && Boolean(_loc2_)))
                                             {
                                                addr190:
                                                _loc2_ = §§pop();
                                                if(_loc7_ || Boolean(_loc2_))
                                                {
                                                   addr205:
                                                   §§push(_loc5_);
                                                }
                                             }
                                          }
                                          _loc2_ = §§pop();
                                       }
                                    }
                                    §§goto(addr223);
                                 }
                                 addr218:
                                 §§push("0");
                              }
                           }
                           §§goto(addr220);
                           §§push(§§pop() + §§pop());
                        }
                        addr223:
                        return §§pop() + §§pop();
                        §§push(_loc5_);
                     }
                     §§push(_loc2_);
                     if(_loc7_)
                     {
                        §§goto(addr218);
                     }
                     §§goto(addr222);
                  }
                  §§push(_loc2_);
                  if(!_loc6_)
                  {
                     §§push(_loc3_);
                     if(!(_loc6_ && LocaUtils))
                     {
                        §§push(":");
                        if(!(_loc6_ && Boolean(_loc2_)))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc7_)
                           {
                              §§push(§§pop() + §§pop());
                              if(!_loc6_)
                              {
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    _loc2_ = §§pop();
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       §§goto(addr123);
                                    }
                                    §§goto(addr205);
                                 }
                                 §§goto(addr218);
                              }
                              §§goto(addr151);
                           }
                           addr148:
                           §§push(§§pop() + §§pop());
                           if(!_loc6_)
                           {
                              §§goto(addr151);
                           }
                           §§goto(addr220);
                        }
                        §§goto(addr171);
                     }
                     §§goto(addr223);
                  }
                  §§goto(addr190);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc7_)
                  {
                     §§push(_loc2_);
                     if(_loc7_ || LocaUtils)
                     {
                        §§push("0");
                        if(_loc7_)
                        {
                           §§goto(addr148);
                        }
                        §§goto(addr219);
                     }
                     §§goto(addr222);
                  }
                  §§goto(addr205);
               }
               §§goto(addr159);
            }
            §§goto(addr207);
            §§push(10);
         }
         §§goto(addr222);
         §§push(_loc2_);
      }
      
      public static function getDurationM(param1:int) : String
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:* = "";
         var _loc3_:uint = Math.floor(param1 / 3600);
         var _loc4_:uint = Math.floor(param1 / 60);
         var _loc5_:uint = param1 % 60;
         if(!_loc7_)
         {
            if(_loc4_ < 10)
            {
               if(_loc6_ || Boolean(_loc2_))
               {
                  §§push(_loc2_);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     _loc2_ = §§pop() + "0";
                     if(_loc7_ && LocaUtils)
                     {
                     }
                  }
                  addr86:
                  _loc2_ = §§pop();
               }
               §§goto(addr88);
            }
         }
         §§push(_loc2_);
         if(!_loc7_)
         {
            §§push(§§pop() + _loc4_);
            if(_loc6_)
            {
               §§goto(addr86);
            }
         }
         addr88:
         return _loc2_;
      }
      
      public static function getDurationH(param1:int) : uint
      {
         return Math.abs(Math.floor(param1 / 3600) as int);
      }
      
      public static function getDaysFromSeconds(param1:Number) : uint
      {
         return Math.abs(Math.floor(getDurationH(param1) / 24));
      }
      
      public static function getExactDaysFromSecond(param1:Number) : Number
      {
         return getDurationH(param1) / 24;
      }
      
      public static function getString(param1:String, param2:String, param3:Array = null) : String
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!_loc6_)
         {
            if(param3 == null)
            {
            }
            §§goto(addr28);
         }
         param3 = [];
         addr28:
         §§push(mx.utils.StringUtil.substitute(ResourceManager.getInstance().getString(param1,param2),param3));
         if(!(_loc6_ && LocaUtils))
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         if(!(_loc6_ && Boolean(param3)))
         {
            checkGlobalWildCard(_loc4_);
         }
         return _loc4_;
      }
      
      public static function getHoursFromSeconds(param1:Number) : int
      {
         return Math.floor(getDurationH(param1) / 60);
      }
      
      public static function checkGlobalWildCard(param1:String) : String
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:* = null;
         var _loc5_:RegExp = null;
         var _loc6_:String = null;
         var _loc7_:* = null;
         if(_loc10_ || LocaUtils)
         {
            §§push(param1);
            if(!(_loc11_ && LocaUtils))
            {
               if(§§pop() == null)
               {
                  if(_loc11_)
                  {
                  }
               }
               §§push(param1);
               if(_loc11_)
               {
               }
               §§goto(addr50);
            }
            addr50:
            var _loc2_:* = §§pop();
            var _loc3_:Vector.<String> = new <String>[GAME_NAME_1,GAME_NAME_1_CAPITAL];
            var _loc8_:int = 0;
            var _loc9_:* = _loc3_;
            for each(_loc8_ in _loc9_)
            {
               §§push(_loc8_);
               if(!_loc11_)
               {
                  _loc4_ = §§pop();
                  addr113:
                  if(_loc10_ || Boolean(_loc3_))
                  {
                     §§push(param1);
                  }
                  _loc5_ = new RegExp(("{" + _loc4_ + "}").toString(),"g");
                  if(_loc10_ || _loc2_)
                  {
                     _loc6_ = "default";
                     if(!(_loc10_ || _loc2_))
                     {
                        continue;
                     }
                     §§push(§§findproperty(getString));
                     §§push("rcl.misc.branding");
                     if(!(_loc11_ && Boolean(_loc3_)))
                     {
                        addr162:
                        §§push("");
                        if(_loc10_)
                        {
                           §§push(§§pop() + §§pop());
                        }
                        §§push(§§pop() + ".");
                        if(_loc10_ || Boolean(param1))
                        {
                           addr171:
                           §§push(§§pop() + _loc4_);
                        }
                        §§push(§§pop().getString(§§pop(),§§pop()));
                        if(!(_loc11_ && LocaUtils))
                        {
                           §§push(§§pop());
                           if(_loc10_ || Boolean(param1))
                           {
                              _loc7_ = §§pop();
                              if(_loc11_)
                              {
                                 continue;
                              }
                           }
                        }
                        _loc2_ = §§pop().replace(_loc5_,_loc7_);
                        continue;
                     }
                     §§push("rcl.misc.branding.");
                     if(_loc10_)
                     {
                        §§push(_loc6_);
                        if(!_loc11_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc11_)
                           {
                           }
                        }
                        §§goto(addr171);
                     }
                     §§goto(addr162);
                  }
                  §§push(_loc2_);
                  if(_loc11_)
                  {
                  }
                  §§goto(addr162);
               }
               §§push("{");
               if(!_loc11_)
               {
                  §§push(§§pop() + _loc4_);
                  if(_loc10_ || Boolean(param1))
                  {
                  }
                  addr110:
                  if(§§pop().indexOf(§§pop()) == -1)
                  {
                     continue;
                  }
                  §§goto(addr113);
               }
               §§goto(addr110);
               §§push(§§pop() + "}");
            }
            return _loc2_;
            §§push(§§pop());
         }
         return null;
      }
      
      public static function getCurrencySymbol(param1:String) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         if(!_loc4_)
         {
            var _loc2_:* = §§pop();
            if(_loc3_)
            {
               §§push("EUR");
               if(!_loc4_)
               {
                  §§push(_loc2_);
                  if(!_loc4_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || LocaUtils)
                        {
                           §§push(0);
                           if(_loc4_ && _loc2_)
                           {
                              addr243:
                           }
                        }
                        §§goto(addr248);
                     }
                     else
                     {
                        §§push("GBP");
                        if(_loc3_)
                        {
                           §§push(_loc2_);
                           if(_loc3_ || Boolean(param1))
                           {
                           }
                           addr195:
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                                 addr198:
                                 §§push(4);
                                 if(_loc4_)
                                 {
                                    §§goto(addr243);
                                 }
                                 else
                                 {
                                    addr201:
                                 }
                              }
                              §§goto(addr248);
                           }
                           else
                           {
                              §§push("JPY");
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 §§push(_loc2_);
                                 if(!(_loc4_ && LocaUtils))
                                 {
                                    addr218:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc3_ || _loc3_)
                                       {
                                          §§push(5);
                                          if(!_loc4_)
                                          {
                                             addr236:
                                          }
                                       }
                                       §§goto(addr248);
                                    }
                                    else
                                    {
                                       §§push("CHF");
                                    }
                                 }
                                 §§goto(addr239);
                              }
                              addr238:
                              addr239:
                              if(§§pop() !== §§pop())
                              {
                                 §§push(7);
                              }
                              addr248:
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push("€");
                                    if(!(_loc4_ && LocaUtils))
                                    {
                                       return §§pop();
                                    }
                                    §§goto(addr64);
                                    break;
                                 case 1:
                                    §§push("£");
                                    if(_loc3_ || _loc3_)
                                    {
                                       return §§pop();
                                    }
                                    §§goto(addr47);
                                    break;
                                 case 2:
                                 case 3:
                                 case 4:
                                    §§push("$");
                                    if(!_loc4_)
                                    {
                                       addr47:
                                       return §§pop();
                                    }
                                    break;
                                 case 5:
                                    §§push("¥");
                                    if(_loc3_ || LocaUtils)
                                    {
                                       addr64:
                                       return §§pop();
                                    }
                                    break;
                                 case 6:
                                    §§push("SFr");
                                    break;
                                 default:
                                    §§push(param1);
                              }
                              return §§pop();
                              §§push(_loc2_);
                           }
                        }
                        addr146:
                        §§push(_loc2_);
                        if(_loc3_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || _loc2_)
                              {
                                 §§push(2);
                                 if(!_loc3_)
                                 {
                                    §§goto(addr236);
                                 }
                              }
                              else
                              {
                                 addr180:
                                 §§push(3);
                                 if(_loc4_ && _loc2_)
                                 {
                                    §§goto(addr201);
                                 }
                              }
                           }
                           else
                           {
                              §§push("AUD");
                              if(!(_loc4_ && Boolean(param1)))
                              {
                                 §§push(_loc2_);
                                 if(_loc3_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc3_ || _loc2_)
                                       {
                                          §§goto(addr180);
                                       }
                                    }
                                    else
                                    {
                                       §§push("CAD");
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 §§goto(addr195);
                              }
                              §§goto(addr238);
                           }
                           §§goto(addr248);
                        }
                        §§goto(addr218);
                     }
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc4_ && _loc2_))
                     {
                        §§push(1);
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr198);
                     }
                  }
                  else
                  {
                     §§push("USD");
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§goto(addr146);
                     }
                     §§goto(addr238);
                  }
                  §§goto(addr248);
               }
               §§push(_loc2_);
               if(!_loc4_)
               {
                  §§goto(addr195);
               }
               §§goto(addr239);
            }
            §§push(6);
            if(!_loc4_)
            {
               §§goto(addr243);
            }
            §§goto(addr248);
         }
         return §§pop();
      }
      
      public static function removePossibleLinks(param1:String) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:RegExp = null;
         if(_loc3_ || _loc3_)
         {
            §§push(param1);
            if(!(_loc4_ && _loc3_))
            {
               if(§§pop() == null)
               {
                  if(!_loc3_)
                  {
                     addr114:
                     _loc2_ = /{linkEnd_playfieldItem}/g;
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(param1);
                        if(!_loc4_)
                        {
                           §§push(§§pop().replace(_loc2_,""));
                        }
                        param1 = §§pop();
                     }
                  }
               }
               else
               {
                  §§push(param1);
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(LinkedText.LINK_START_PLAYFIELDITEM);
                     if(_loc3_ || Boolean(param1))
                     {
                        if(§§pop().indexOf(§§pop()) != -1)
                        {
                           if(_loc3_)
                           {
                              _loc2_ = /{linkStart_playfieldItem}/g;
                              if(_loc3_ || Boolean(param1))
                              {
                                 §§push(param1);
                                 if(_loc3_ || Boolean(_loc2_))
                                 {
                                    §§push(§§pop().replace(_loc2_,""));
                                 }
                                 param1 = §§pop();
                              }
                           }
                           §§goto(addr114);
                        }
                        §§push(param1);
                        if(_loc3_)
                        {
                        }
                        §§goto(addr136);
                     }
                     addr104:
                     if(§§pop().indexOf(§§pop()) != -1)
                     {
                        §§goto(addr114);
                     }
                  }
               }
               addr136:
               return §§pop();
               §§push(param1);
            }
            §§goto(addr104);
            §§push(LinkedText.LINK_END_PLAYFIELDITEM);
         }
         return null;
      }
   }
}

