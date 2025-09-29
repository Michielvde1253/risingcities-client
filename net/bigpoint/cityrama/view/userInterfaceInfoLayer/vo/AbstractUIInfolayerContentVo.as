package net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo
{
   import flash.geom.Point;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   
   public class AbstractUIInfolayerContentVo
   {
      public static const HEADER_ICON_INFO:String = "HEADER_ICON_INFO";
      
      public static const HEADER_ICON_ALERT:String = "HEADER_ICON_ALERT";
      
      public static const HEADER_ICON_X:String = "HEADER_ICON_X";
      
      public static const HEADER_ICON_UPGRADE:String = "HEADER_ICON_UPGRADE";
      
      public static const HEADER_ICON_GREY_X:String = "HEADER_ICON_GREY_X";
      
      public static const HEADER_ICON_LOCKED:String = "HEADER_ICON_LOCKED";
      
      public static const HEADER_ICON_BONUSDAY:String = "HEADER_ICON_BONUSDAY";
      
      public static const HEADER_ICON_RC:String = "HEADER_ICON_RC";
      
      public static const ALIGN_TOP:uint;
      
      public static const ALIGN_BOTTOM:uint;
      
      public static const ALIGN_LEFT:uint;
      
      public static const ALIGN_RIGHT:uint;
      
      private static const VALID_ALIGNMENTS:Vector.<uint>;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         HEADER_ICON_INFO = "HEADER_ICON_INFO";
         if(!_loc2_)
         {
            HEADER_ICON_ALERT = "HEADER_ICON_ALERT";
            if(!_loc2_)
            {
               HEADER_ICON_X = "HEADER_ICON_X";
               if(_loc1_ || AbstractUIInfolayerContentVo)
               {
                  HEADER_ICON_UPGRADE = "HEADER_ICON_UPGRADE";
                  if(!(_loc2_ && _loc2_))
                  {
                     HEADER_ICON_GREY_X = "HEADER_ICON_GREY_X";
                     if(_loc1_ || AbstractUIInfolayerContentVo)
                     {
                     }
                     addr122:
                     ALIGN_RIGHT = UserInterfaceInfoLayerAlignLineVo.ALIGN_RIGHT;
                     if(_loc1_)
                     {
                     }
                  }
                  HEADER_ICON_LOCKED = "HEADER_ICON_LOCKED";
                  if(_loc1_ || AbstractUIInfolayerContentVo)
                  {
                     HEADER_ICON_BONUSDAY = "HEADER_ICON_BONUSDAY";
                     if(_loc1_ || _loc2_)
                     {
                        HEADER_ICON_RC = "HEADER_ICON_RC";
                        if(_loc2_)
                        {
                        }
                        addr104:
                        ALIGN_LEFT = UserInterfaceInfoLayerAlignLineVo.ALIGN_LEFT;
                        if(!(_loc2_ && AbstractUIInfolayerContentVo))
                        {
                           §§goto(addr122);
                        }
                     }
                     ALIGN_TOP = UserInterfaceInfoLayerAlignLineVo.ALIGN_TOP;
                     if(_loc1_ || AbstractUIInfolayerContentVo)
                     {
                     }
                  }
                  ALIGN_BOTTOM = UserInterfaceInfoLayerAlignLineVo.ALIGN_BOTTOM;
                  if(!_loc2_)
                  {
                     §§goto(addr104);
                  }
               }
               VALID_ALIGNMENTS = new <uint>[ALIGN_TOP,ALIGN_BOTTOM];
            }
         }
      }
      
      private var _pos:Point;
      
      private var _lineId:uint;
      
      private var _alignment:uint;
      
      private var _headerString:String;
      
      private var _headerIconType:String;
      
      public function AbstractUIInfolayerContentVo(param1:uint, param2:Point, param3:String = "", param4:String = "")
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         if(_loc6_ || Boolean(param3))
         {
            super();
            if(!(_loc5_ && Boolean(param1)))
            {
               this._headerString = param3;
               if(_loc5_ && Boolean(param3))
               {
               }
               §§goto(addr67);
            }
         }
         this._lineId = param1;
         if(_loc6_)
         {
            this._pos = param2;
            if(_loc6_)
            {
               this._headerIconType = param4;
            }
         }
         addr67:
      }
      
      public function get lineId() : uint
      {
         return this._lineId;
      }
      
      public function get pos() : Point
      {
         return this._pos;
      }
      
      public function get alignment() : uint
      {
         return this._alignment;
      }
      
      public function set alignment(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(VALID_ALIGNMENTS.indexOf(param1) == -1)
            {
               if(!(_loc2_ && _loc3_))
               {
                  throw new ArgumentError(param1 + " no valid alignment");
               }
            }
         }
         this._alignment = param1;
      }
      
      public function get headerString() : String
      {
         return this._headerString;
      }
      
      public function set headerIconType(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            this._headerIconType = param1;
         }
      }
      
      public function get headerIconDynaVo() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this._headerIconType;
         if(_loc3_ || Boolean(this))
         {
            §§push(HEADER_ICON_ALERT);
            if(!_loc2_)
            {
               §§push(_loc1_);
               if(_loc3_ || _loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc2_)
                     {
                        §§push(0);
                        if(_loc2_)
                        {
                           addr265:
                        }
                     }
                     else
                     {
                        addr150:
                        §§push(1);
                        if(_loc2_ && _loc2_)
                        {
                           addr212:
                        }
                     }
                  }
                  else
                  {
                     §§push(HEADER_ICON_INFO);
                     if(_loc3_)
                     {
                        §§push(_loc1_);
                        if(_loc3_ || _loc2_)
                        {
                        }
                        addr188:
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(3);
                              if(_loc2_)
                              {
                                 addr235:
                              }
                           }
                           else
                           {
                              addr209:
                              §§push(4);
                              if(_loc3_)
                              {
                                 §§goto(addr212);
                              }
                           }
                        }
                        else
                        {
                           §§push(HEADER_ICON_GREY_X);
                           if(_loc3_)
                           {
                              addr198:
                              §§push(_loc1_);
                              if(!_loc2_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc3_ || Boolean(this))
                                    {
                                       §§goto(addr209);
                                    }
                                 }
                                 else
                                 {
                                    §§push(HEADER_ICON_LOCKED);
                                    if(_loc2_ && _loc2_)
                                    {
                                    }
                                    addr268:
                                    if(§§pop() === _loc1_)
                                    {
                                       addr269:
                                       §§push(7);
                                       if(_loc3_)
                                       {
                                          addr272:
                                       }
                                    }
                                    else
                                    {
                                       §§push(8);
                                    }
                                 }
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(_loc3_ || _loc2_)
                                 {
                                    addr232:
                                    §§push(5);
                                    if(_loc3_)
                                    {
                                       §§goto(addr235);
                                    }
                                    else
                                    {
                                       §§goto(addr272);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(HEADER_ICON_BONUSDAY);
                                 if(!_loc2_)
                                 {
                                    §§push(_loc1_);
                                    if(_loc3_ || _loc2_)
                                    {
                                       addr247:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc2_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push(HEADER_ICON_RC);
                                       }
                                       §§goto(addr269);
                                    }
                                 }
                                 §§goto(addr268);
                              }
                           }
                        }
                     }
                  }
                  addr277:
                  switch(§§pop())
                  {
                     case 0:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_attention");
                     case 1:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_info");
                     case 2:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_upgrade");
                     case 3:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_demolish");
                     case 4:
                        return new BriskDynaVo("gui_infield_gui_infolayer","cross_grey");
                     case 5:
                        return new BriskDynaVo("gui_infield_gui_infolayer","levellocked");
                     case 6:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_bonusDay");
                     case 7:
                        return new BriskDynaVo("gui_infield_gui_infolayer","infolayer_icon_rc");
                     default:
                        return null;
                  }
               }
               if(§§pop() === §§pop())
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr150);
                  }
                  else
                  {
                     §§goto(addr232);
                  }
               }
               else
               {
                  §§push(HEADER_ICON_UPGRADE);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(_loc1_);
                     if(_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc2_)
                           {
                              §§push(2);
                              if(_loc2_ && _loc3_)
                              {
                                 §§goto(addr235);
                              }
                           }
                        }
                        else
                        {
                           §§push(HEADER_ICON_X);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr198);
                        }
                        §§goto(addr269);
                     }
                     §§goto(addr198);
                  }
                  §§push(_loc1_);
                  if(!_loc2_)
                  {
                     §§goto(addr188);
                  }
                  §§goto(addr198);
               }
               §§goto(addr277);
            }
            §§push(_loc1_);
            if(!_loc2_)
            {
               §§goto(addr198);
            }
            §§goto(addr247);
         }
         §§push(6);
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr265);
         }
         §§goto(addr277);
      }
   }
}

