package net.bigpoint.cityrama.model.horizon.vo
{
   import as3isolib.geom.Pt;
   import flash.geom.Point;
   import net.bigpoint.util.LocaUtils;
   
   public class HorizionSettingsVo
   {
      public static const CITY_OFFSET_X:int = -1920;
      
      public static const CITY_OFFSET_Y:int = -607;
      
      public static const COASTAL_OFFSET_X:int = -1919;
      
      public static const COASTAL_OFFSET_Y:int = -604;
      
      public static const SUBURBAN_OFFSET_X:int = -1641;
      
      public static const MOUNTAIN_OFFSET_X:int = -1822;
      
      public static const MOUNTAIN_OFFSET_Y:int = -294;
      
      private static const CITY_TILESIZE_X:int = 500;
      
      private static const CITY_TILESIZE_Y:int = 570;
      
      private static const COASTAL_TILESIZE_X:int = 500;
      
      private static const COASTAL_TILESIZE_Y:int = 570;
      
      private static const SUBURBAN_TILESIZE_X:int = 555;
      
      private static const SUBURBAN_TILESIZE_Y:int = 547;
      
      private static const MOUNTAIN_TILESIZE_X:int = 565;
      
      private static const MOUNTAINT_TILESIZE_Y:int = 496;
      
      private static const CITY_CENTER_POINT:Pt;
      
      private static const COASTAL_CENTER_POINT:Pt;
      
      private static const SUBURBAN_CENTER_POINT:Pt;
      
      private static const MOUNTAIN_CENTER_POINT:Pt;
      
      public static const MAX_WIDTH_MOTION_LIMIT_SPRITE:int = 4000;
      
      public static const MAX_HEIGHT_MOTION_LIMIT_SPRITE:int = 2850;
      
      public static const SUBURBAN_MAX_WIDTH_MOTION_LIMIT_SPRITE:int = 2775;
      
      public static const SUBURBAN_MAX_HEIGHT_MOTION_LIMIT_SPRITE:int = 1641;
      
      public static const MOUNTAIN_MAX_WIDTH_MOTION_LIMIT_SPRITE:int = 3392;
      
      public static const MOUNTAIN_MAX_HEIGHT_MOTION_LIMIT_SPRITE:int = 1984;
      
      public static const CITY_PLAYFIELD_GFXID:uint = 100;
      
      public static const COASTAL_PLAYFIELD_GFXID:uint = 101;
      
      public static const SUBURBAN_PLAYFIELD_GFXID:uint = 102;
      
      public static const MOUNTAIN_PLAYFIELD_GFXID:uint = 103;
      
      public static const CITY_PLAYFIELD_ID:uint = 1;
      
      public static const COASTAL_PLAYFIELD_ID:uint = 2;
      
      public static const SUBURBAN_PLAYFIELD_ID:uint = 3;
      
      public static const MOUNTAIN_PLAYFIELD_ID:uint = 4;
      
      private static const PLAYFIELD_Y_OFFSET_STANDARD:uint = 3;
      
      private static const PLAYFIELD_Y_OFFSET_COASTAL:uint = 3;
      
      private static const PLAYFIELD_Y_OFFSET_SUBURBAN:uint = 0;
      
      private static const PLAYFIELD_Y_OFFSET_MOUNTAIN:uint = 0;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         CITY_OFFSET_X = -1920;
         if(_loc2_ || _loc1_)
         {
            CITY_OFFSET_Y = -607;
            if(_loc2_ || HorizionSettingsVo)
            {
               COASTAL_OFFSET_X = -1919;
               if(!(_loc1_ && _loc2_))
               {
                  COASTAL_OFFSET_Y = -604;
                  if(_loc1_)
                  {
                  }
                  addr274:
                  CITY_PLAYFIELD_ID = 1;
                  if(_loc2_)
                  {
                     COASTAL_PLAYFIELD_ID = 2;
                     if(!(_loc1_ && _loc2_))
                     {
                        addr289:
                        SUBURBAN_PLAYFIELD_ID = 3;
                        if(_loc1_ && HorizionSettingsVo)
                        {
                        }
                        addr316:
                        PLAYFIELD_Y_OFFSET_COASTAL = 3;
                        if(_loc1_)
                        {
                        }
                        §§goto(addr326);
                     }
                     addr321:
                     PLAYFIELD_Y_OFFSET_SUBURBAN = 0;
                     if(_loc1_)
                     {
                     }
                     §§goto(addr326);
                  }
                  MOUNTAIN_PLAYFIELD_ID = 4;
                  if(_loc2_)
                  {
                     §§goto(addr311);
                  }
                  §§goto(addr316);
               }
               addr204:
               MAX_HEIGHT_MOTION_LIMIT_SPRITE = 2850;
               if(_loc2_ || _loc2_)
               {
                  addr214:
                  SUBURBAN_MAX_WIDTH_MOTION_LIMIT_SPRITE = 2775;
                  if(!(_loc1_ && HorizionSettingsVo))
                  {
                     addr224:
                     SUBURBAN_MAX_HEIGHT_MOTION_LIMIT_SPRITE = 1641;
                     if(!(_loc1_ && _loc1_))
                     {
                        MOUNTAIN_MAX_WIDTH_MOTION_LIMIT_SPRITE = 3392;
                        if(!_loc1_)
                        {
                           MOUNTAIN_MAX_HEIGHT_MOTION_LIMIT_SPRITE = 1984;
                           if(_loc2_ || HorizionSettingsVo)
                           {
                           }
                           addr269:
                           MOUNTAIN_PLAYFIELD_GFXID = 103;
                           if(!_loc1_)
                           {
                              §§goto(addr274);
                           }
                        }
                        §§goto(addr316);
                     }
                     §§goto(addr311);
                  }
                  CITY_PLAYFIELD_GFXID = 100;
                  if(!_loc1_)
                  {
                     addr254:
                     COASTAL_PLAYFIELD_GFXID = 101;
                     if(_loc2_)
                     {
                        SUBURBAN_PLAYFIELD_GFXID = 102;
                        if(!(_loc1_ && HorizionSettingsVo))
                        {
                           §§goto(addr269);
                        }
                        §§goto(addr311);
                     }
                     §§goto(addr289);
                  }
                  §§goto(addr321);
               }
               §§goto(addr274);
            }
            SUBURBAN_OFFSET_X = -1641;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr224);
         }
         addr91:
         CITY_TILESIZE_Y = 570;
         if(!_loc1_)
         {
            COASTAL_TILESIZE_X = 500;
            if(!(_loc1_ && HorizionSettingsVo))
            {
               §§goto(addr106);
            }
            §§goto(addr254);
         }
         SUBURBAN_TILESIZE_Y = 547;
         if(_loc2_)
         {
            MOUNTAIN_TILESIZE_X = 565;
            if(_loc1_)
            {
            }
            §§goto(addr214);
         }
         MOUNTAINT_TILESIZE_Y = 496;
         if(!(_loc1_ && HorizionSettingsVo))
         {
            CITY_CENTER_POINT = new Pt(-100,800,0);
            if(!(_loc1_ && HorizionSettingsVo))
            {
               COASTAL_CENTER_POINT = new Pt(0,0,0);
               if(_loc2_)
               {
                  SUBURBAN_CENTER_POINT = new Pt(-650,400,0);
                  if(_loc2_ || _loc2_)
                  {
                     MOUNTAIN_CENTER_POINT = new Pt(300,1203,0);
                     if(_loc2_ || HorizionSettingsVo)
                     {
                        MAX_WIDTH_MOTION_LIMIT_SPRITE = 4000;
                        if(_loc2_)
                        {
                           §§goto(addr204);
                        }
                     }
                  }
                  §§goto(addr214);
               }
               §§goto(addr289);
            }
            §§goto(addr254);
         }
         §§goto(addr289);
      }
      
      public static const SUBURBAN_OFFSET_Y:int = -195;
      
      if(!_loc1_)
      {
         MOUNTAIN_OFFSET_X = -1822;
         if(_loc2_ || _loc2_)
         {
            MOUNTAIN_OFFSET_Y = -294;
            if(!_loc1_)
            {
               CITY_TILESIZE_X = 500;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr91);
               }
               §§goto(addr254);
            }
            addr106:
            COASTAL_TILESIZE_Y = 570;
            if(_loc2_)
            {
               addr111:
               SUBURBAN_TILESIZE_X = 555;
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr224);
            }
            addr311:
            PLAYFIELD_Y_OFFSET_STANDARD = 3;
            if(_loc2_)
            {
            }
            addr326:
            PLAYFIELD_Y_OFFSET_MOUNTAIN = 0;
            return;
         }
         §§goto(addr111);
      }
      §§goto(addr274);
      
      private const CITY_MAX_VERTICAL_SLICES:int = 5;
      
      private const CITY_MAX_HORIZONTAL_SLICES:int = 8;
      
      private const COASTAL_MAX_VERTICAL_SLICES:int = 5;
      
      private const COASTAL_MAX_HORIZONTAL_SLICES:int = 8;
      
      private const SUBURBAN_MAX_VERTICAL_SLICES:int = 3;
      
      private const SUBURBAN_MAX_HORIZONTAL_SLICES:int = 5;
      
      private const MOUNTAIN_MAX_VERTICAL_SLICES:int = 4;
      
      private const MOUNTAIN_MAX_HORIZONTAL_SLICES:int = 6;
      
      private const LOADER_PREFIX:String = "playfield_";
      
      private var _gfxId:int;
      
      public function HorizionSettingsVo(param1:int)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super();
            if(!_loc3_)
            {
               this._gfxId = param1;
            }
         }
      }
      
      public static function centerPoint(param1:int) : Pt
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         if(_loc3_ || _loc2_)
         {
            var _loc2_:* = §§pop();
            if(!(_loc4_ && _loc2_))
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(!_loc4_)
               {
                  §§push(_loc2_);
                  if(_loc3_ || Boolean(param1))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_)
                        {
                           §§push(1);
                           if(_loc3_)
                           {
                           }
                        }
                        else
                        {
                           addr140:
                           §§push(3);
                           if(_loc4_ && Boolean(param1))
                           {
                              addr160:
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc3_ || _loc2_)
                        {
                        }
                        addr117:
                        §§push(_loc2_);
                        if(_loc4_ && _loc3_)
                        {
                        }
                        addr151:
                        if(§§pop() !== §§pop())
                        {
                           §§push(0);
                        }
                     }
                     addr162:
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || _loc2_)
                     {
                        §§goto(addr140);
                     }
                     §§goto(addr162);
                  }
                  else
                  {
                     addr150:
                     §§goto(addr151);
                     §§push(MOUNTAIN_PLAYFIELD_GFXID);
                     §§push(_loc2_);
                  }
               }
               §§push(_loc2_);
               if(!(_loc4_ && _loc2_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(2);
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                     else
                     {
                        §§goto(addr140);
                     }
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_GFXID);
                     if(_loc3_)
                     {
                        §§goto(addr117);
                     }
                     §§goto(addr150);
                  }
                  §§goto(addr162);
               }
               §§goto(addr117);
            }
            §§push(4);
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr160);
            }
            §§goto(addr162);
         }
         switch(§§pop())
         {
            case 2:
               return COASTAL_CENTER_POINT;
            case 3:
               return SUBURBAN_CENTER_POINT;
            case 4:
               return MOUNTAIN_CENTER_POINT;
            default:
               return CITY_CENTER_POINT;
         }
      }
      
      public static function maxWidthMotionLimit(param1:int) : Number
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         if(_loc3_)
         {
            while(true)
            {
               var _loc2_:* = §§pop();
               if(!(_loc4_ && HorizionSettingsVo))
               {
                  §§push(SUBURBAN_PLAYFIELD_GFXID);
                  if(_loc3_ || _loc2_)
                  {
                     §§push(_loc2_);
                     if(!_loc4_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§push(0);
                              if(!_loc3_)
                              {
                                 addr122:
                              }
                           }
                        }
                        else
                        {
                           §§push(MOUNTAIN_PLAYFIELD_GFXID);
                           if(_loc3_ || _loc3_)
                           {
                              §§push(_loc2_);
                              if(_loc4_ && Boolean(param1))
                              {
                              }
                              addr155:
                              if(§§pop() === §§pop())
                              {
                                 addr156:
                                 §§push(3);
                                 if(!_loc4_)
                                 {
                                    addr159:
                                 }
                              }
                              else
                              {
                                 §§push(4);
                              }
                           }
                        }
                        addr164:
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_)
                        {
                           §§push(1);
                           if(_loc3_ || Boolean(param1))
                           {
                              §§goto(addr122);
                           }
                           else
                           {
                              §§goto(addr159);
                           }
                        }
                        §§goto(addr164);
                     }
                     else
                     {
                        §§push(CITY_PLAYFIELD_GFXID);
                        if(_loc3_)
                        {
                           §§push(_loc2_);
                           if(_loc3_ || Boolean(param1))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 §§goto(addr164);
                              }
                              else
                              {
                                 §§push(COASTAL_PLAYFIELD_GFXID);
                              }
                           }
                           §§goto(addr155);
                        }
                     }
                     §§goto(addr156);
                  }
                  §§goto(addr155);
                  §§push(_loc2_);
               }
               §§push(2);
               if(_loc3_)
               {
               }
               §§goto(addr164);
            }
            addr62:
         }
         loop1:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(SUBURBAN_MAX_WIDTH_MOTION_LIMIT_SPRITE);
                  if(_loc3_ || HorizionSettingsVo)
                  {
                     return §§pop();
                  }
                  break;
               case 1:
                  §§push(MOUNTAIN_MAX_WIDTH_MOTION_LIMIT_SPRITE);
                  if(_loc3_ || HorizionSettingsVo)
                  {
                     return §§pop();
                  }
                  continue;
               case 2:
               case 3:
               default:
                  §§push(MAX_WIDTH_MOTION_LIMIT_SPRITE);
                  if(!(_loc4_ && _loc3_))
                  {
                     break loop1;
                  }
                  break;
            }
            §§goto(addr62);
         }
         return §§pop();
      }
      
      public static function maxHeightMotionLimit(param1:int) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(!(_loc3_ && _loc3_))
         {
            while(true)
            {
               var _loc2_:* = §§pop();
               if(_loc4_)
               {
                  §§push(SUBURBAN_PLAYFIELD_GFXID);
                  if(!_loc3_)
                  {
                     §§push(_loc2_);
                     if(!_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                           }
                           addr145:
                        }
                        else
                        {
                           §§push(MOUNTAIN_PLAYFIELD_GFXID);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§push(_loc2_);
                              if(_loc4_ || _loc3_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc4_ || _loc2_)
                                    {
                                       §§push(1);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr125:
                                       §§push(2);
                                       if(_loc3_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(CITY_PLAYFIELD_GFXID);
                                    if(_loc4_ || _loc2_)
                                    {
                                    }
                                    addr130:
                                    if(§§pop() !== _loc2_)
                                    {
                                       §§push(4);
                                    }
                                 }
                                 §§goto(addr145);
                              }
                           }
                        }
                        addr132:
                        §§push(3);
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                        §§goto(addr145);
                     }
                     addr110:
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_ || _loc3_)
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr145);
                     }
                     else
                     {
                        §§goto(addr130);
                        §§push(COASTAL_PLAYFIELD_GFXID);
                     }
                     §§goto(addr132);
                  }
                  §§push(_loc2_);
                  if(!_loc3_)
                  {
                     §§goto(addr110);
                  }
                  §§goto(addr130);
               }
               §§push(0);
               if(_loc3_)
               {
               }
               §§goto(addr145);
            }
            addr48:
         }
         loop1:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push(SUBURBAN_MAX_HEIGHT_MOTION_LIMIT_SPRITE);
                  if(!_loc3_)
                  {
                     break loop1;
                  }
                  continue;
               case 1:
                  §§push(MOUNTAIN_MAX_HEIGHT_MOTION_LIMIT_SPRITE);
                  if(!(_loc3_ && _loc2_))
                  {
                     return §§pop();
                  }
                  §§goto(addr48);
                  break;
               case 2:
               case 3:
            }
            §§push(MAX_HEIGHT_MOTION_LIMIT_SPRITE);
            if(!_loc3_)
            {
               return §§pop();
            }
         }
         return §§pop();
      }
      
      public static function minPositionX(param1:int) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(!_loc3_)
         {
            while(true)
            {
               var _loc2_:* = §§pop();
               if(!_loc3_)
               {
                  §§push(CITY_PLAYFIELD_GFXID);
                  if(_loc4_ || Boolean(param1))
                  {
                     §§push(_loc2_);
                     if(!(_loc3_ && _loc2_))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              §§push(1);
                              if(_loc3_)
                              {
                              }
                           }
                           addr127:
                        }
                        else
                        {
                           §§push(COASTAL_PLAYFIELD_GFXID);
                           if(!(_loc3_ && HorizionSettingsVo))
                           {
                              §§push(_loc2_);
                              if(_loc4_ || _loc3_)
                              {
                              }
                              addr144:
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§push(3);
                                    if(_loc4_ || Boolean(param1))
                                    {
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(MOUNTAIN_PLAYFIELD_GFXID);
                              }
                              §§push(4);
                              if(_loc4_ || _loc2_)
                              {
                                 addr174:
                              }
                           }
                           addr136:
                           §§push(_loc2_);
                           if(!(_loc3_ && Boolean(param1)))
                           {
                              §§goto(addr144);
                           }
                           if(§§pop() === §§pop())
                           {
                              §§goto(addr144);
                           }
                           else
                           {
                              §§push(0);
                           }
                        }
                        addr176:
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc4_ || _loc3_)
                        {
                        }
                        §§goto(addr176);
                     }
                     else
                     {
                        §§push(SUBURBAN_PLAYFIELD_GFXID);
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           §§goto(addr136);
                        }
                     }
                     §§goto(addr144);
                  }
                  §§goto(addr136);
                  §§push(_loc2_);
               }
               §§push(2);
               if(_loc4_)
               {
                  §§goto(addr127);
               }
               else
               {
                  §§goto(addr174);
               }
            }
            addr64:
         }
         loop1:
         while(true)
         {
            switch(§§pop())
            {
               case 2:
                  §§push(COASTAL_OFFSET_X);
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr31);
                  }
                  break;
               case 3:
                  §§push(SUBURBAN_OFFSET_X);
                  if(!(_loc3_ && _loc3_))
                  {
                     break loop1;
                  }
                  break;
               case 4:
                  §§push(MOUNTAIN_OFFSET_X);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     return §§pop();
                  }
                  break;
               default:
                  §§push(CITY_OFFSET_X);
                  if(_loc4_)
                  {
                     return §§pop();
                  }
                  addr31:
                  return §§pop();
            }
            §§goto(addr64);
         }
         return §§pop();
      }
      
      public static function minPositionY(param1:int) : Number
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(!_loc3_)
         {
            while(true)
            {
               var _loc2_:* = §§pop();
               if(_loc4_ || _loc3_)
               {
                  §§push(CITY_PLAYFIELD_GFXID);
                  if(_loc4_ || _loc3_)
                  {
                     §§push(_loc2_);
                     if(_loc4_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_)
                           {
                              §§push(1);
                              if(_loc4_ || HorizionSettingsVo)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(COASTAL_PLAYFIELD_GFXID);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(_loc2_);
                              if(_loc4_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_)
                                    {
                                       addr144:
                                       §§push(3);
                                       if(_loc4_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(SUBURBAN_PLAYFIELD_GFXID);
                                    if(_loc4_ || HorizionSettingsVo)
                                    {
                                    }
                                 }
                              }
                              addr150:
                              if(§§pop() === §§pop())
                              {
                                 addr151:
                                 §§push(4);
                                 if(_loc3_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(0);
                              }
                           }
                           addr149:
                           §§goto(addr150);
                           §§push(_loc2_);
                        }
                        addr156:
                     }
                     addr141:
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§goto(addr144);
                        }
                        §§goto(addr156);
                     }
                     else
                     {
                        §§goto(addr149);
                        §§push(MOUNTAIN_PLAYFIELD_GFXID);
                     }
                     §§goto(addr151);
                  }
                  §§push(_loc2_);
                  if(_loc4_)
                  {
                     §§goto(addr141);
                  }
                  §§goto(addr150);
               }
               §§push(2);
               if(_loc3_ && HorizionSettingsVo)
               {
               }
               §§goto(addr156);
            }
            addr59:
         }
         loop1:
         while(true)
         {
            switch(§§pop())
            {
               case 2:
                  §§push(COASTAL_OFFSET_Y);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  continue;
               case 3:
                  §§push(SUBURBAN_OFFSET_Y);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  break;
               case 4:
                  §§push(MOUNTAIN_OFFSET_Y);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
                  continue;
               default:
                  §§push(CITY_OFFSET_Y);
                  if(!_loc3_)
                  {
                     break loop1;
                  }
                  break;
            }
            §§goto(addr59);
         }
         return §§pop();
      }
      
      public static function getMinilayerText(param1:int) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(_loc4_)
         {
            var _loc2_:* = §§pop();
            if(_loc4_)
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(!(_loc3_ && HorizionSettingsVo))
               {
                  §§push(_loc2_);
                  if(_loc4_ || _loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(1);
                           if(_loc4_)
                           {
                           }
                        }
                        else
                        {
                           addr169:
                           §§push(3);
                           if(_loc4_ || Boolean(param1))
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc4_ || HorizionSettingsVo)
                        {
                        }
                        addr146:
                        §§push(_loc2_);
                        if(_loc4_ || HorizionSettingsVo)
                        {
                           addr154:
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_ || _loc2_)
                              {
                                 §§goto(addr169);
                              }
                           }
                           else
                           {
                              addr179:
                              §§push(MOUNTAIN_PLAYFIELD_GFXID);
                              §§push(_loc2_);
                           }
                           addr181:
                           §§push(4);
                           if(_loc4_ || _loc2_)
                           {
                              addr189:
                           }
                        }
                        if(§§pop() === §§pop())
                        {
                           §§goto(addr181);
                        }
                        else
                        {
                           §§push(0);
                        }
                     }
                     addr191:
                  }
                  addr126:
                  if(§§pop() === §§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     §§goto(addr191);
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_GFXID);
                     if(!(_loc3_ && _loc2_))
                     {
                        §§goto(addr146);
                     }
                     §§goto(addr179);
                  }
               }
               §§push(_loc2_);
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr126);
               }
               §§goto(addr154);
            }
            §§push(2);
            if(!(_loc4_ || _loc2_))
            {
               §§goto(addr189);
            }
            §§goto(addr191);
         }
         switch(§§pop())
         {
            case 2:
               §§push(LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.layerText.toCoast"));
               if(_loc4_ || Boolean(param1))
               {
                  return §§pop();
               }
               §§goto(addr57);
               break;
            case 3:
               §§push(LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.layerText.toSuburban"));
               if(_loc4_)
               {
                  addr57:
                  return §§pop();
               }
               break;
            case 4:
               return LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.layerText.toMountain");
            default:
               §§push(LocaUtils.getString("rcl.miniLayer.playfieldSwitch","rcl.miniLayer.playfieldSwitch.layerText.toCity"));
               if(_loc4_)
               {
                  return §§pop();
               }
               break;
         }
         return §§pop();
      }
      
      public static function playfieldIdToGfxId(param1:int) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(!(_loc3_ && Boolean(param1)))
         {
            var _loc2_:* = §§pop();
            if(!_loc3_)
            {
               §§push(CITY_PLAYFIELD_ID);
               if(_loc4_)
               {
                  §§push(_loc2_);
                  if(_loc4_ || _loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc3_ && HorizionSettingsVo))
                        {
                           §§push(0);
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                        else
                        {
                           addr128:
                           §§push(1);
                           if(!_loc4_)
                           {
                              addr149:
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_ID);
                        if(_loc4_)
                        {
                           §§push(_loc2_);
                           if(_loc4_)
                           {
                           }
                           addr143:
                           if(§§pop() === §§pop())
                           {
                              if(_loc4_)
                              {
                                 §§push(2);
                                 if(_loc4_)
                                 {
                                    §§goto(addr149);
                                 }
                                 else
                                 {
                                    addr168:
                                 }
                              }
                           }
                           else
                           {
                              addr151:
                              if(MOUNTAIN_PLAYFIELD_ID !== _loc2_)
                              {
                                 §§push(4);
                              }
                           }
                        }
                     }
                     §§goto(addr173);
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr128);
                     }
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_ID);
                     if(_loc4_ || HorizionSettingsVo)
                     {
                     }
                     §§goto(addr151);
                  }
                  §§goto(addr173);
               }
               §§push(_loc2_);
               if(_loc4_)
               {
                  §§goto(addr143);
               }
               §§goto(addr151);
            }
            §§push(3);
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr168);
            }
            §§goto(addr173);
         }
         switch(§§pop())
         {
            case 0:
               §§push(CITY_PLAYFIELD_GFXID);
               if(!(_loc3_ && HorizionSettingsVo))
               {
                  return §§pop();
               }
               §§goto(addr41);
               break;
            case 1:
               §§push(COASTAL_PLAYFIELD_GFXID);
               if(!(_loc3_ && Boolean(param1)))
               {
                  addr41:
                  return §§pop();
               }
               §§goto(addr53);
               break;
            case 2:
               §§push(SUBURBAN_PLAYFIELD_GFXID);
               if(_loc4_)
               {
                  addr53:
                  return §§pop();
               }
               break;
            case 3:
               return MOUNTAIN_PLAYFIELD_GFXID;
            default:
               addr173:
               if(_loc3_ && _loc2_)
               {
               }
               return §§pop();
               return 0;
         }
         return §§pop();
      }
      
      public static function playfieldYOffset(param1:int) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(param1);
         if(!(_loc4_ && Boolean(param1)))
         {
            var _loc2_:* = §§pop();
            if(_loc3_ || HorizionSettingsVo)
            {
               §§push(CITY_PLAYFIELD_ID);
               if(!(_loc4_ && HorizionSettingsVo))
               {
                  §§push(_loc2_);
                  if(_loc3_ || _loc2_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_ || _loc3_)
                        {
                           §§push(1);
                           if(_loc4_ && _loc2_)
                           {
                           }
                        }
                        addr166:
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_ID);
                        if(!_loc4_)
                        {
                           §§push(_loc2_);
                           if(!_loc4_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_ && _loc3_)
                                 {
                                    addr156:
                                    §§push(3);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 §§goto(addr166);
                              }
                              else
                              {
                                 §§push(SUBURBAN_PLAYFIELD_ID);
                                 if(_loc4_)
                                 {
                                 }
                              }
                           }
                           addr148:
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr156);
                              }
                           }
                           else
                           {
                              §§push(MOUNTAIN_PLAYFIELD_ID);
                           }
                           addr163:
                           §§push(4);
                           if(_loc3_)
                           {
                              §§goto(addr166);
                           }
                        }
                        §§push(_loc2_);
                     }
                     addr168:
                  }
                  addr162:
                  if(§§pop() === §§pop())
                  {
                     §§goto(addr163);
                  }
                  else
                  {
                     §§push(0);
                  }
                  §§goto(addr168);
               }
               §§push(_loc2_);
               if(_loc3_)
               {
                  §§goto(addr148);
               }
               §§goto(addr162);
            }
            §§push(2);
            if(_loc4_ && _loc2_)
            {
               §§goto(addr166);
            }
            §§goto(addr168);
         }
         switch(§§pop())
         {
            case 2:
               §§push(PLAYFIELD_Y_OFFSET_COASTAL);
               if(!(_loc4_ && Boolean(param1)))
               {
                  return §§pop();
               }
               break;
            case 3:
               §§push(PLAYFIELD_Y_OFFSET_SUBURBAN);
               if(_loc3_)
               {
                  break;
               }
               §§goto(addr52);
               break;
            case 4:
               addr52:
               return §§pop();
               return PLAYFIELD_Y_OFFSET_MOUNTAIN;
            default:
               §§push(PLAYFIELD_Y_OFFSET_STANDARD);
               if(_loc3_)
               {
                  return §§pop();
               }
               break;
         }
         return §§pop();
      }
      
      public function get offsetPoint() : Point
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._gfxId);
         if(!_loc2_)
         {
            var _loc1_:* = §§pop();
            if(!(_loc2_ && _loc3_))
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(_loc3_)
               {
                  §§push(_loc1_);
                  if(_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc3_ || _loc3_))
                        {
                           addr140:
                           §§push(2);
                           if(!_loc3_)
                           {
                              addr150:
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc3_ || _loc3_)
                        {
                           §§push(_loc1_);
                           if(_loc3_)
                           {
                           }
                           addr146:
                           if(§§pop() === §§pop())
                           {
                              addr147:
                              §§push(3);
                              if(!_loc2_)
                              {
                                 §§goto(addr150);
                              }
                           }
                           else
                           {
                              §§push(4);
                           }
                        }
                        addr122:
                        §§push(_loc1_);
                        if(!_loc2_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§goto(addr140);
                              }
                           }
                           else
                           {
                              §§push(MOUNTAIN_PLAYFIELD_GFXID);
                           }
                           §§goto(addr147);
                        }
                        §§goto(addr146);
                     }
                     addr155:
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(1);
                        if(!(_loc2_ && Boolean(this)))
                        {
                           addr118:
                        }
                     }
                     else
                     {
                        §§goto(addr140);
                     }
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_GFXID);
                     if(!_loc2_)
                     {
                        §§goto(addr122);
                     }
                  }
                  §§goto(addr155);
               }
               §§goto(addr146);
               §§push(_loc1_);
            }
            §§push(0);
            if(!_loc3_)
            {
               §§goto(addr118);
            }
            §§goto(addr155);
         }
         switch(§§pop())
         {
            case 0:
               return new Point(CITY_OFFSET_X,CITY_OFFSET_Y);
            case 1:
               return new Point(COASTAL_OFFSET_X,COASTAL_OFFSET_Y);
            case 2:
               return new Point(SUBURBAN_OFFSET_X,SUBURBAN_OFFSET_Y);
            case 3:
               return new Point(MOUNTAIN_OFFSET_X,MOUNTAIN_OFFSET_Y);
            default:
               return null;
         }
      }
      
      public function get tileSizePoint() : Point
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._gfxId);
         if(!_loc2_)
         {
            var _loc1_:* = §§pop();
            if(!_loc2_)
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(_loc3_)
               {
                  §§push(_loc1_);
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!(_loc2_ && Boolean(this)))
                        {
                           §§push(0);
                           if(_loc2_)
                           {
                           }
                        }
                        addr175:
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc2_)
                        {
                        }
                        addr160:
                        §§push(_loc1_);
                     }
                  }
                  addr161:
                  if(§§pop() !== §§pop())
                  {
                     §§push(4);
                  }
                  §§goto(addr175);
               }
               §§push(_loc1_);
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(1);
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                     §§goto(addr175);
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_GFXID);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§push(_loc1_);
                        if(!(_loc2_ && _loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_ || _loc1_)
                              {
                                 §§push(2);
                                 if(_loc2_ && _loc2_)
                                 {
                                    addr170:
                                 }
                              }
                              §§goto(addr175);
                           }
                           else
                           {
                              §§push(MOUNTAIN_PLAYFIELD_GFXID);
                           }
                        }
                     }
                     §§goto(addr160);
                  }
               }
               §§goto(addr161);
            }
            §§push(3);
            if(!(_loc2_ && _loc1_))
            {
               §§goto(addr170);
            }
            §§goto(addr175);
         }
         switch(§§pop())
         {
            case 0:
               return new Point(CITY_TILESIZE_X,CITY_TILESIZE_Y);
            case 1:
               return new Point(COASTAL_TILESIZE_X,COASTAL_TILESIZE_Y);
            case 2:
               return new Point(SUBURBAN_TILESIZE_X,SUBURBAN_TILESIZE_Y);
            case 3:
               return new Point(MOUNTAIN_TILESIZE_X,MOUNTAINT_TILESIZE_Y);
            default:
               return null;
         }
      }
      
      public function get tileamount() : int
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._gfxId);
         if(_loc2_)
         {
            loop0:
            while(true)
            {
               var _loc1_:* = §§pop();
               if(!_loc3_)
               {
                  §§push(CITY_PLAYFIELD_GFXID);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(_loc1_);
                     if(_loc2_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(0);
                              if(_loc2_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(COASTAL_PLAYFIELD_GFXID);
                           if(_loc2_ || _loc1_)
                           {
                              §§push(_loc1_);
                              if(_loc2_ || _loc3_)
                              {
                              }
                              addr178:
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§push(2);
                                    if(_loc2_ || _loc3_)
                                    {
                                       addr196:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(MOUNTAIN_PLAYFIELD_GFXID);
                              }
                              addr200:
                              §§push(3);
                              if(_loc2_ || _loc1_)
                              {
                              }
                           }
                           addr198:
                           if(§§pop() === _loc1_)
                           {
                              §§goto(addr200);
                           }
                           else
                           {
                              §§push(4);
                           }
                        }
                        addr213:
                        if(_loc2_)
                        {
                           loop1:
                           while(true)
                           {
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(this.CITY_MAX_HORIZONTAL_SLICES);
                                    if(!_loc3_)
                                    {
                                       §§push(this.CITY_MAX_VERTICAL_SLICES);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(_loc2_)
                                          {
                                             return §§pop();
                                          }
                                          break;
                                       }
                                       break loop1;
                                    }
                                    continue loop0;
                                 case 1:
                                    §§push(this.COASTAL_MAX_HORIZONTAL_SLICES);
                                    if(!_loc3_)
                                    {
                                       §§push(this.COASTAL_MAX_VERTICAL_SLICES);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(§§pop() * §§pop());
                                          if(!_loc3_)
                                          {
                                             break;
                                          }
                                          §§goto(addr81);
                                       }
                                       break loop1;
                                    }
                                    continue loop0;
                                 case 2:
                                    §§push(this.SUBURBAN_MAX_HORIZONTAL_SLICES);
                                    if(!(_loc2_ || _loc1_))
                                    {
                                       break loop0;
                                    }
                                    §§push(this.SUBURBAN_MAX_VERTICAL_SLICES);
                                    if(!(_loc2_ || _loc3_))
                                    {
                                       break loop1;
                                    }
                                    §§push(§§pop() * §§pop());
                                    if(_loc3_)
                                    {
                                       §§goto(addr97);
                                    }
                                    addr81:
                                    return §§pop();
                                    break;
                                 case 3:
                                    §§push(this.MOUNTAIN_MAX_HORIZONTAL_SLICES);
                                    if(_loc2_)
                                    {
                                       §§push(this.MOUNTAIN_MAX_VERTICAL_SLICES);
                                       break loop1;
                                    }
                                    continue;
                                 default:
                                    return -1;
                              }
                              return §§pop();
                           }
                           addr97:
                           return §§pop();
                           §§push(§§pop() * §§pop());
                        }
                        break;
                     }
                     if(§§pop() === §§pop())
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                        §§goto(addr213);
                     }
                     else
                     {
                        §§push(SUBURBAN_PLAYFIELD_GFXID);
                        if(_loc2_)
                        {
                        }
                        §§goto(addr198);
                     }
                  }
                  §§push(_loc1_);
                  if(!_loc3_)
                  {
                     §§goto(addr178);
                  }
                  §§goto(addr198);
               }
               §§push(1);
               if(_loc3_ && _loc3_)
               {
                  §§goto(addr196);
               }
               §§goto(addr213);
            }
         }
         return §§pop();
      }
      
      public function get gfxId() : int
      {
         return this._gfxId;
      }
      
      public function get loaderPrefix() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this._gfxId);
         if(_loc2_)
         {
            var _loc1_:* = §§pop();
            if(!(_loc3_ && _loc1_))
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(_loc2_ || Boolean(this))
               {
                  §§push(_loc1_);
                  if(!_loc3_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc3_)
                        {
                           §§push(0);
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        else
                        {
                           addr98:
                           §§push(1);
                           if(!(_loc2_ || _loc3_))
                           {
                              addr141:
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc2_ || _loc2_)
                        {
                           §§push(_loc1_);
                           if(!_loc3_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§goto(addr98);
                                 }
                              }
                              else
                              {
                                 §§push(SUBURBAN_PLAYFIELD_GFXID);
                                 if(_loc2_ || _loc1_)
                                 {
                                 }
                                 addr143:
                                 if(§§pop() === _loc1_)
                                 {
                                    addr145:
                                    §§push(3);
                                    if(_loc2_ || Boolean(this))
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(4);
                                 }
                              }
                           }
                        }
                     }
                     addr158:
                  }
                  addr118:
                  if(§§pop() === §§pop())
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                     §§goto(addr158);
                  }
                  else
                  {
                     §§goto(addr143);
                     §§push(MOUNTAIN_PLAYFIELD_GFXID);
                  }
                  §§goto(addr145);
               }
               §§push(_loc1_);
               if(!_loc3_)
               {
                  §§goto(addr118);
               }
               §§goto(addr143);
            }
            §§push(2);
            if(_loc2_ || _loc3_)
            {
               §§goto(addr141);
            }
            §§goto(addr158);
         }
         switch(§§pop())
         {
            case 0:
               §§push(this.LOADER_PREFIX);
               if(!(_loc3_ && _loc2_))
               {
                  return §§pop();
               }
               addr30:
               §§push(§§pop() + this._gfxId + "_");
               if(!_loc3_)
               {
                  return §§pop();
               }
               break;
            case 1:
            case 2:
            case 3:
               §§goto(addr30);
               §§push(this.LOADER_PREFIX);
            default:
               §§push("");
         }
         return §§pop();
      }
      
      public function get maxHorizontalTiles() : int
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._gfxId);
         if(!(_loc2_ && _loc3_))
         {
            loop0:
            while(true)
            {
               var _loc1_:* = §§pop();
               if(_loc3_ || _loc2_)
               {
                  §§push(CITY_PLAYFIELD_GFXID);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(_loc1_);
                     if(_loc3_ || _loc1_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc2_)
                           {
                              addr125:
                              §§push(1);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           §§push(COASTAL_PLAYFIELD_GFXID);
                           if(!(_loc2_ && _loc1_))
                           {
                              §§push(_loc1_);
                              if(_loc2_)
                              {
                              }
                              addr140:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc2_ && _loc3_))
                                 {
                                    §§push(2);
                                    if(_loc3_)
                                    {
                                       addr158:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(MOUNTAIN_PLAYFIELD_GFXID);
                              }
                              §§push(3);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        addr170:
                        if(!_loc2_)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(this.CITY_MAX_HORIZONTAL_SLICES);
                                 if(!_loc2_)
                                 {
                                    return §§pop();
                                 }
                                 break;
                              case 1:
                                 §§push(this.COASTAL_MAX_HORIZONTAL_SLICES);
                                 if(!_loc2_)
                                 {
                                    return §§pop();
                                 }
                                 break loop0;
                              case 2:
                                 §§push(this.SUBURBAN_MAX_HORIZONTAL_SLICES);
                                 if(_loc3_ || _loc3_)
                                 {
                                    return §§pop();
                                 }
                                 continue;
                              case 3:
                                 §§push(this.MOUNTAIN_MAX_HORIZONTAL_SLICES);
                                 if(_loc3_ || _loc3_)
                                 {
                                    break loop0;
                                 }
                                 continue;
                              default:
                                 §§push(0);
                           }
                        }
                     }
                     if(§§pop() === §§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr170);
                     }
                     else
                     {
                        §§push(SUBURBAN_PLAYFIELD_GFXID);
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(_loc1_);
                           if(_loc3_)
                           {
                              §§goto(addr140);
                           }
                           addr161:
                           if(§§pop() !== §§pop())
                           {
                              §§push(4);
                           }
                           §§goto(addr170);
                        }
                     }
                     §§goto(addr140);
                  }
                  §§goto(addr161);
                  §§push(_loc1_);
               }
               §§push(0);
               if(_loc2_)
               {
                  §§goto(addr158);
               }
               §§goto(addr170);
            }
            return §§pop();
         }
         return §§pop();
      }
      
      public function get maxVerticalTiles() : int
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this._gfxId);
         if(!_loc2_)
         {
            var _loc1_:* = §§pop();
            if(!_loc2_)
            {
               §§push(CITY_PLAYFIELD_GFXID);
               if(!_loc2_)
               {
                  §§push(_loc1_);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc2_)
                        {
                           §§push(0);
                           if(_loc2_)
                           {
                              addr108:
                           }
                        }
                     }
                     else
                     {
                        §§push(COASTAL_PLAYFIELD_GFXID);
                        if(_loc3_)
                        {
                        }
                        addr135:
                        if(§§pop() === _loc1_)
                        {
                           addr137:
                           §§push(3);
                           if(!(_loc2_ && _loc3_))
                           {
                              addr145:
                           }
                        }
                        else
                        {
                           §§push(4);
                        }
                     }
                     addr150:
                     if(!_loc2_)
                     {
                        loop0:
                        while(true)
                        {
                           switch(§§pop())
                           {
                              case 0:
                                 §§push(this.CITY_MAX_VERTICAL_SLICES);
                                 if(_loc3_)
                                 {
                                    return §§pop();
                                 }
                                 break loop0;
                              case 1:
                                 §§push(this.COASTAL_MAX_VERTICAL_SLICES);
                                 if(!_loc2_)
                                 {
                                    break loop0;
                                 }
                                 break;
                              case 2:
                                 §§push(this.SUBURBAN_MAX_VERTICAL_SLICES);
                                 if(!_loc2_)
                                 {
                                    break;
                                 }
                                 continue;
                              case 3:
                                 §§push(this.MOUNTAIN_MAX_VERTICAL_SLICES);
                                 if(!_loc2_)
                                 {
                                    return §§pop();
                                 }
                                 continue;
                              default:
                                 return 0;
                           }
                           return §§pop();
                        }
                        return §§pop();
                     }
                  }
                  addr115:
                  if(§§pop() === §§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr150);
                  }
                  else
                  {
                     §§goto(addr135);
                     §§push(MOUNTAIN_PLAYFIELD_GFXID);
                  }
                  §§goto(addr137);
               }
               §§push(_loc1_);
               if(_loc3_ || Boolean(this))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(1);
                        if(_loc3_ || _loc3_)
                        {
                           §§goto(addr108);
                        }
                        else
                        {
                           §§goto(addr145);
                        }
                     }
                     §§goto(addr150);
                  }
                  else
                  {
                     §§push(SUBURBAN_PLAYFIELD_GFXID);
                     if(_loc3_)
                     {
                        §§push(_loc1_);
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr135);
                  }
               }
               §§goto(addr115);
            }
            §§push(2);
            if(!(_loc3_ || _loc3_))
            {
               §§goto(addr145);
            }
            §§goto(addr150);
         }
         return §§pop();
      }
   }
}

