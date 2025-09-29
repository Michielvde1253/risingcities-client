package net.bigpoint.cityrama.model.common.vo
{
   import flash.errors.IllegalOperationError;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class RewardItemComponentVo
   {
      public static const TYPE_SPECIAL_GOOD:String = "TYPE_SPECIAL_GOOD";
      
      public static const TYPE_SPECIAL_PERMISSION:String = "TYPE_SPECIAL_PERMISSION";
      
      public static const TYPE_NORMAL_PERMISSION:String = "TYPE_NORMAL_PERMISSION";
      
      public static const TYPE_NORMAL_GOOD:String = "TYPE_NORMAL_GOOD";
      
      public static const TYPE_EVENT_GOOD:String = "TYPE_EVENT_GOOD";
      
      public static const TYPE_RESOURCE:String = "TYPE_RESOURCE";
      
      public static const TYPE_IMPROVEMENT:String = "TYPE_IMPROVEMENT";
      
      public static const TYPE_ASSIST:String = "TYPE_ASSIST";
      
      public static const PRICE_ICON_GOOD:String = "PRICE_ICON_GOOD";
      
      public static const PRICE_ICON_PERMISSSON:String = "PRICE_ICON_PERMISSSON";
      
      public static const PRICE_ICON_CONSTRUCTED:String = "PRICE_ICON_CONSTRUCTED";
      
      public static const PRICE_ICON_VC:String = "PRICE_ICON_VC";
      
      public static const PRICE_ICON_PP:String = "PRICE_ICON_PP";
      
      public static const PRICE_ICON_EP:String = "PRICE_ICON_EP";
      
      public static const PRICE_ICON_RC:String = "PRICE_ICON_RC";
      
      public static const PRICE_ICON_NONE:String = "PRICE_ICON_NONE";
      
      public static const SIZE_BIG:String = "bigskin";
      
      public static const SIZE_SMALL:String = "smallskin";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || RewardItemComponentVo)
      {
         TYPE_SPECIAL_GOOD = "TYPE_SPECIAL_GOOD";
         if(_loc2_)
         {
            TYPE_SPECIAL_PERMISSION = "TYPE_SPECIAL_PERMISSION";
            if(_loc2_)
            {
               TYPE_NORMAL_PERMISSION = "TYPE_NORMAL_PERMISSION";
               if(_loc2_)
               {
                  TYPE_NORMAL_GOOD = "TYPE_NORMAL_GOOD";
                  if(!(_loc1_ && RewardItemComponentVo))
                  {
                     TYPE_EVENT_GOOD = "TYPE_EVENT_GOOD";
                     if(!_loc1_)
                     {
                        TYPE_RESOURCE = "TYPE_RESOURCE";
                        if(_loc2_)
                        {
                           TYPE_IMPROVEMENT = "TYPE_IMPROVEMENT";
                           if(_loc1_)
                           {
                           }
                           §§goto(addr123);
                        }
                        addr113:
                        PRICE_ICON_PP = "PRICE_ICON_PP";
                        if(!(_loc1_ && _loc1_))
                        {
                           §§goto(addr123);
                        }
                     }
                     addr135:
                     PRICE_ICON_RC = "PRICE_ICON_RC";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr123);
                  }
                  PRICE_ICON_NONE = "PRICE_ICON_NONE";
                  if(_loc1_ && RewardItemComponentVo)
                  {
                  }
                  §§goto(addr155);
               }
               addr78:
               PRICE_ICON_GOOD = "PRICE_ICON_GOOD";
               if(!_loc1_)
               {
                  PRICE_ICON_PERMISSSON = "PRICE_ICON_PERMISSSON";
                  if(_loc2_ || RewardItemComponentVo)
                  {
                     PRICE_ICON_CONSTRUCTED = "PRICE_ICON_CONSTRUCTED";
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
                  §§goto(addr155);
               }
               §§goto(addr135);
            }
            SIZE_BIG = "bigskin";
            if(!_loc1_)
            {
               addr155:
               SIZE_SMALL = "smallskin";
            }
            §§goto(addr123);
         }
         TYPE_ASSIST = "TYPE_ASSIST";
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr78);
         }
         §§goto(addr108);
      }
      
      public static const PRICE_ICON_XP:String = "PRICE_ICON_XP";
      
      if(!_loc1_)
      {
         addr108:
         PRICE_ICON_VC = "PRICE_ICON_VC";
         if(!_loc1_)
         {
            §§goto(addr113);
         }
         addr123:
         PRICE_ICON_EP = "PRICE_ICON_EP";
         if(_loc2_)
         {
         }
         return;
      }
      §§goto(addr135);
      
      private var typeValidationList:Array;
      
      private var iconValidationList:Array;
      
      private var qualityBadgeValidationList:Array;
      
      private var _size:String;
      
      private var _type:String;
      
      private var _price:Number;
      
      private var _priceIcon:String;
      
      private var _itemIconLib:String;
      
      private var _itemIcon:String;
      
      private var _quality:String;
      
      private var _useNew:Boolean = false;
      
      private var _showCreationAnimation:Boolean = false;
      
      private var _orderId:uint;
      
      private var _bonusFactor:uint = 1;
      
      private var _tooltip:String;
      
      private var _cid:Number;
      
      private var _buffGfxId:Number = -1;
      
      public function RewardItemComponentVo(param1:Object)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this.typeValidationList = [TYPE_RESOURCE,TYPE_SPECIAL_GOOD,TYPE_SPECIAL_PERMISSION,TYPE_NORMAL_PERMISSION,TYPE_NORMAL_GOOD,TYPE_EVENT_GOOD,TYPE_IMPROVEMENT,TYPE_ASSIST];
            if(!(_loc3_ && _loc3_))
            {
               this.iconValidationList = [PRICE_ICON_GOOD,PRICE_ICON_PERMISSSON,PRICE_ICON_CONSTRUCTED,PRICE_ICON_XP,PRICE_ICON_VC,PRICE_ICON_PP,PRICE_ICON_EP,PRICE_ICON_RC,PRICE_ICON_NONE];
               if(_loc2_)
               {
                  this.qualityBadgeValidationList = [ServerImprovementConstants.QUALITY_COMMON,ServerImprovementConstants.QUALITY_RARE,ServerImprovementConstants.QUALITY_EPIC,ServerImprovementConstants.QUALITY_LEGENDARY];
                  if(!(_loc3_ && _loc2_))
                  {
                     super();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        this.checkVo(param1);
                        if(_loc2_ || Boolean(param1))
                        {
                           this._type = param1.type;
                           if(_loc2_ || _loc2_)
                           {
                              this._size = param1.size;
                              if(_loc2_ || _loc3_)
                              {
                                 this._useNew = param1.useNew;
                                 if(_loc2_)
                                 {
                                 }
                                 addr147:
                                 this._price = param1.price;
                                 if(_loc3_)
                                 {
                                 }
                              }
                           }
                           addr153:
                           this._tooltip = param1.tooltip;
                           if(_loc2_)
                           {
                              this._bonusFactor = param1.factor;
                              if(_loc2_)
                              {
                              }
                              addr183:
                              this._cid = param1.cid;
                              if(_loc3_ && _loc3_)
                              {
                              }
                           }
                           this._buffGfxId = param1.buffGFX;
                        }
                        §§goto(addr203);
                     }
                  }
               }
               §§goto(addr165);
            }
            this._priceIcon = param1.priceIcon;
            if(!_loc3_)
            {
               this._itemIconLib = param1.itemIconLib;
               if(_loc2_ || Boolean(this))
               {
               }
               addr165:
               this._quality = param1.quality;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr183);
               }
               §§goto(addr203);
            }
            this._itemIcon = param1.itemIcon;
            if(_loc2_)
            {
               §§goto(addr147);
            }
            §§goto(addr153);
         }
         if(param1.buffGFX)
         {
            if(!_loc3_)
            {
               §§goto(addr153);
            }
         }
         addr203:
      }
      
      private static function validate(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!param1)
            {
               if(!_loc2_)
               {
                  throw new IllegalOperationError("RewardItemComponentVo:: object malformed!!");
               }
            }
         }
      }
      
      private function checkVo(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(§§findproperty(validate));
            §§push(param1 == null);
            if(!_loc3_)
            {
               §§push(!§§pop());
            }
            §§pop().validate(§§pop());
            if(_loc2_ || Boolean(param1))
            {
               §§push(§§findproperty(validate));
               §§push(param1.type == null);
               if(_loc2_ || Boolean(param1))
               {
                  §§push(!§§pop());
               }
               §§pop().validate(§§pop());
               if(!(_loc3_ && _loc2_))
               {
                  §§push(§§findproperty(validate));
                  §§push(this.typeValidationList.indexOf(param1.type) == -1);
                  if(_loc2_)
                  {
                     §§push(!§§pop());
                  }
                  §§pop().validate(§§pop());
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(§§findproperty(validate));
                     §§push(this.iconValidationList.indexOf(param1.priceIcon) == -1);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(!§§pop());
                     }
                     §§pop().validate(§§pop());
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                     addr127:
                     §§push(§§findproperty(validate));
                     §§push(param1.itemIconLib == null);
                     if(!_loc3_)
                     {
                        §§push(!§§pop());
                     }
                     §§pop().validate(§§pop());
                     if(_loc2_ || _loc2_)
                     {
                        §§push(§§findproperty(validate));
                        §§push(param1.price == null);
                        if(_loc2_ || _loc3_)
                        {
                           §§push(!§§pop());
                        }
                        §§pop().validate(§§pop());
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§push(§§findproperty(validate));
                  if(_loc2_)
                  {
                     §§push(param1.size == SIZE_BIG);
                     if(!_loc3_)
                     {
                        if(!§§pop())
                        {
                           if(_loc3_ && Boolean(param1))
                           {
                           }
                        }
                        addr124:
                        §§pop().validate(§§pop());
                        if(_loc2_)
                        {
                           §§goto(addr127);
                        }
                     }
                     §§pop();
                  }
                  §§goto(addr124);
                  §§push(param1.size == SIZE_SMALL);
               }
               §§push(§§findproperty(validate));
               §§push(param1.itemIcon == null);
               if(!_loc3_)
               {
                  §§push(!§§pop());
               }
               §§pop().validate(§§pop());
               if(_loc2_)
               {
               }
            }
            §§goto(addr200);
         }
         if(param1.type == TYPE_IMPROVEMENT)
         {
            if(_loc2_)
            {
               §§push(§§findproperty(validate));
               §§push(this.qualityBadgeValidationList.indexOf(param1.quality) == -1);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(!§§pop());
               }
               §§pop().validate(§§pop());
            }
         }
         addr200:
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get price() : String
      {
         return LocaUtils.getThousendSeperatedNumber(this._price);
      }
      
      private function get itemIconLib() : String
      {
         return this._itemIconLib;
      }
      
      private function get itemIcon() : String
      {
         return this._itemIcon;
      }
      
      private function get priceIconLib() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this._priceIcon + this._size;
         if(_loc2_)
         {
            §§push(PRICE_ICON_GOOD);
            if(!_loc3_)
            {
               §§push(SIZE_BIG);
               if(_loc2_)
               {
                  if(§§pop() + §§pop() === _loc1_)
                  {
                     if(_loc2_ || _loc3_)
                     {
                        §§push(0);
                        if(!_loc2_)
                        {
                           addr342:
                        }
                     }
                     else
                     {
                        addr429:
                        §§push(14);
                        if(_loc2_)
                        {
                           addr439:
                        }
                        else
                        {
                           addr453:
                        }
                     }
                  }
                  else
                  {
                     §§push(PRICE_ICON_GOOD);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§push(SIZE_SMALL);
                        if(_loc2_)
                        {
                           if(§§pop() + §§pop() === _loc1_)
                           {
                              if(_loc2_)
                              {
                                 §§push(1);
                                 if(_loc3_)
                                 {
                                    addr190:
                                 }
                              }
                              else
                              {
                                 addr409:
                                 §§push(13);
                                 if(!_loc2_)
                                 {
                                    §§goto(addr453);
                                 }
                                 else
                                 {
                                    addr412:
                                 }
                              }
                           }
                           else
                           {
                              §§push(PRICE_ICON_PERMISSSON);
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(SIZE_BIG);
                                 if(_loc2_)
                                 {
                                 }
                                 addr424:
                                 if(§§pop() + §§pop() === _loc1_)
                                 {
                                    if(_loc2_)
                                    {
                                       §§goto(addr429);
                                    }
                                 }
                                 else
                                 {
                                    §§push(PRICE_ICON_RC);
                                 }
                                 addr445:
                                 §§push(15);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    §§goto(addr453);
                                 }
                              }
                           }
                        }
                        addr147:
                        if(§§pop() + §§pop() === _loc1_)
                        {
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(4);
                              if(_loc3_ && Boolean(_loc1_))
                              {
                              }
                           }
                           else
                           {
                              addr299:
                              §§push(9);
                              if(_loc3_ && Boolean(_loc1_))
                              {
                              }
                           }
                           addr392:
                        }
                        else
                        {
                           §§push(PRICE_ICON_CONSTRUCTED);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§push(SIZE_SMALL);
                              if(!_loc3_)
                              {
                                 if(§§pop() + §§pop() === _loc1_)
                                 {
                                    if(!_loc3_)
                                    {
                                       addr182:
                                       §§push(5);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§goto(addr190);
                                       }
                                       else
                                       {
                                          §§goto(addr439);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr409);
                                    }
                                 }
                                 else
                                 {
                                    §§push(PRICE_ICON_XP);
                                    if(_loc2_)
                                    {
                                       §§push(SIZE_BIG);
                                       if(_loc2_ || _loc2_)
                                       {
                                          if(§§pop() + §§pop() === _loc1_)
                                          {
                                             if(!_loc3_)
                                             {
                                                §§push(6);
                                                if(_loc3_ && Boolean(this))
                                                {
                                                   §§goto(addr342);
                                                }
                                             }
                                             else
                                             {
                                                addr364:
                                                §§push(11);
                                                if(!_loc2_)
                                                {
                                                   §§goto(addr392);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(PRICE_ICON_XP);
                                             if(!_loc3_)
                                             {
                                                §§push(SIZE_SMALL);
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   if(§§pop() + §§pop() === _loc1_)
                                                   {
                                                      if(!_loc3_)
                                                      {
                                                         §§push(7);
                                                         if(_loc3_ && _loc2_)
                                                         {
                                                            §§goto(addr453);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr299);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(PRICE_ICON_VC);
                                                      if(_loc3_ && _loc2_)
                                                      {
                                                      }
                                                      addr281:
                                                      §§push(SIZE_SMALL);
                                                      if(_loc3_ && Boolean(this))
                                                      {
                                                      }
                                                   }
                                                }
                                                addr354:
                                                if(§§pop() + §§pop() === _loc1_)
                                                {
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                      §§goto(addr364);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr409);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(PRICE_ICON_EP);
                                                   if(_loc2_)
                                                   {
                                                      §§push(SIZE_BIG);
                                                      if(!(_loc3_ && Boolean(_loc1_)))
                                                      {
                                                         addr379:
                                                         if(§§pop() + §§pop() === _loc1_)
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               addr384:
                                                               §§push(12);
                                                               if(!(_loc3_ && _loc2_))
                                                               {
                                                                  §§goto(addr392);
                                                               }
                                                               else
                                                               {
                                                                  §§goto(addr412);
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(PRICE_ICON_EP);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                         }
                                                         §§goto(addr445);
                                                      }
                                                      §§goto(addr424);
                                                   }
                                                }
                                             }
                                             addr416:
                                             §§push(SIZE_BIG);
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§goto(addr424);
                                             }
                                             if(§§pop() + §§pop() === _loc1_)
                                             {
                                                §§goto(addr424);
                                             }
                                             else
                                             {
                                                §§push(16);
                                             }
                                          }
                                       }
                                       addr404:
                                       if(§§pop() + §§pop() === _loc1_)
                                       {
                                          if(!_loc3_)
                                          {
                                             §§goto(addr409);
                                          }
                                          else
                                          {
                                             §§goto(addr429);
                                          }
                                       }
                                       else
                                       {
                                          §§push(PRICE_ICON_RC);
                                          if(_loc2_)
                                          {
                                             §§goto(addr416);
                                          }
                                       }
                                    }
                                    addr256:
                                    §§push(SIZE_BIG);
                                    if(_loc2_ || _loc3_)
                                    {
                                       if(§§pop() + §§pop() === _loc1_)
                                       {
                                          if(!_loc3_)
                                          {
                                             addr269:
                                             §§push(8);
                                             if(_loc3_ && _loc3_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr409);
                                          }
                                       }
                                       else
                                       {
                                          §§push(PRICE_ICON_VC);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr281);
                                          }
                                          addr316:
                                          §§push(SIZE_BIG);
                                          if(!(_loc3_ && Boolean(_loc1_)))
                                          {
                                             if(§§pop() + §§pop() === _loc1_)
                                             {
                                                if(!(_loc3_ && Boolean(_loc1_)))
                                                {
                                                   §§push(10);
                                                   if(!(_loc3_ && Boolean(_loc1_)))
                                                   {
                                                      §§goto(addr342);
                                                   }
                                                   else
                                                   {
                                                      §§goto(addr412);
                                                   }
                                                }
                                                else
                                                {
                                                   §§goto(addr429);
                                                }
                                             }
                                             else
                                             {
                                                §§push(PRICE_ICON_PP);
                                                if(_loc2_)
                                                {
                                                   §§push(SIZE_SMALL);
                                                   if(_loc2_ || Boolean(_loc1_))
                                                   {
                                                      §§goto(addr354);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr379);
                                       }
                                    }
                                 }
                              }
                              if(§§pop() + §§pop() === _loc1_)
                              {
                                 if(_loc2_ || _loc2_)
                                 {
                                    §§goto(addr299);
                                 }
                                 else
                                 {
                                    §§goto(addr384);
                                 }
                              }
                              else
                              {
                                 §§push(PRICE_ICON_PP);
                                 if(_loc2_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr316);
                                 }
                              }
                           }
                           §§push(SIZE_SMALL);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§goto(addr404);
                           }
                           §§goto(addr424);
                        }
                     }
                     §§goto(addr416);
                     §§push(SIZE_SMALL);
                  }
                  §§goto(addr458);
               }
               if(§§pop() + §§pop() === _loc1_)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     §§push(2);
                     if(_loc3_ && _loc3_)
                     {
                        §§goto(addr342);
                     }
                  }
                  else
                  {
                     §§goto(addr182);
                  }
               }
               else
               {
                  §§push(PRICE_ICON_PERMISSSON);
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr416);
               }
               §§goto(addr458);
            }
            §§push(SIZE_SMALL);
            if(!_loc3_)
            {
               if(§§pop() + §§pop() === _loc1_)
               {
                  if(_loc3_ && _loc2_)
                  {
                     §§goto(addr269);
                  }
               }
               else
               {
                  §§push(PRICE_ICON_CONSTRUCTED);
                  if(_loc2_)
                  {
                     §§push(SIZE_BIG);
                     if(_loc2_ || _loc3_)
                     {
                        §§goto(addr147);
                     }
                     §§goto(addr404);
                  }
                  §§goto(addr256);
               }
               §§goto(addr458);
            }
            §§goto(addr379);
         }
         §§push(3);
         if(!_loc2_)
         {
            §§goto(addr392);
         }
         addr458:
         switch(§§pop())
         {
            case 0:
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
            case 11:
            case 12:
            case 13:
            case 14:
            case 15:
               §§push("gui_resources_icons");
               if(_loc2_ || _loc3_)
               {
                  return §§pop();
               }
               break;
            default:
               §§push("");
         }
         return §§pop();
      }
      
      public function get sortint() : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:int = 0;
         §§push(this._type);
         loop0:
         while(true)
         {
            var _loc2_:* = §§pop();
            if(_loc4_ || Boolean(_loc1_))
            {
               loop1:
               while(true)
               {
                  §§push(TYPE_NORMAL_GOOD);
                  if(_loc4_ || _loc3_)
                  {
                     §§push(_loc2_);
                     if(!_loc3_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc3_)
                           {
                              §§push(0);
                              if(!(_loc3_ && _loc2_))
                              {
                                 while(true)
                                 {
                                    §§goto(addr676);
                                 }
                              }
                              while(true)
                              {
                                 addr676:
                                 loop4:
                                 while(_loc4_)
                                 {
                                    loop5:
                                    while(true)
                                    {
                                       loop30:
                                       switch(§§pop())
                                       {
                                          case 0:
                                             §§push(6);
                                             if(!(_loc3_ && Boolean(_loc1_)))
                                             {
                                                return §§pop();
                                             }
                                             addr55:
                                             return §§pop();
                                             break;
                                          case 1:
                                             §§push(this.useNew);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                if(!§§pop())
                                                {
                                                   §§push(4);
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      return §§pop();
                                                   }
                                                   break loop4;
                                                }
                                                if(_loc4_ || _loc3_)
                                                {
                                                   §§push(2);
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr55);
                                                   }
                                                }
                                                else
                                                {
                                                   addr680:
                                                   §§push(_loc1_);
                                                   break loop4;
                                                   addr196:
                                                }
                                             }
                                             else
                                             {
                                                addr94:
                                                if(§§pop())
                                                {
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                      §§push(1);
                                                      if(!(_loc3_ && Boolean(_loc1_)))
                                                      {
                                                         return §§pop();
                                                      }
                                                      break;
                                                   }
                                                   addr409:
                                                   §§push(3);
                                                   if(_loc4_)
                                                   {
                                                      return §§pop();
                                                   }
                                                   break loop5;
                                                }
                                                §§push(3);
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr176);
                                                }
                                             }
                                             return §§pop();
                                          case 2:
                                             §§push(5);
                                             if(!(_loc3_ && _loc3_))
                                             {
                                                return §§pop();
                                             }
                                             break;
                                          case 3:
                                             §§goto(addr94);
                                             return this.useNew;
                                          case 4:
                                             §§push(7);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                return §§pop();
                                             }
                                             break loop5;
                                          case 5:
                                             §§push(this._priceIcon);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                _loc2_ = §§pop();
                                                if(!(_loc4_ || _loc3_))
                                                {
                                                   continue loop1;
                                                }
                                                §§push(PRICE_ICON_XP);
                                                if(!_loc3_)
                                                {
                                                   §§push(_loc2_);
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            §§push(0);
                                                            if(_loc3_ && _loc2_)
                                                            {
                                                            }
                                                            §§goto(addr353);
                                                         }
                                                         addr575:
                                                         while(true)
                                                         {
                                                            §§push(3);
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               addr583:
                                                               while(true)
                                                               {
                                                                  continue loop4;
                                                               }
                                                               addr583:
                                                            }
                                                         }
                                                         addr575:
                                                      }
                                                      else
                                                      {
                                                         §§push(PRICE_ICON_VC);
                                                         if(_loc4_ || _loc2_)
                                                         {
                                                            §§push(_loc2_);
                                                            if(!_loc3_)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(_loc4_)
                                                                  {
                                                                     §§push(1);
                                                                     if(!(_loc4_ || Boolean(this)))
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           continue loop4;
                                                                        }
                                                                        addr537:
                                                                     }
                                                                  }
                                                                  else
                                                                  {
                                                                     addr338:
                                                                     §§push(4);
                                                                     if(!(_loc4_ || Boolean(this)))
                                                                     {
                                                                        continue loop18;
                                                                     }
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(PRICE_ICON_EP);
                                                                  if(!(_loc3_ && _loc3_))
                                                                  {
                                                                     §§push(_loc2_);
                                                                     if(!_loc3_)
                                                                     {
                                                                        addr671:
                                                                        if(§§pop() === §§pop())
                                                                        {
                                                                           if(_loc4_)
                                                                           {
                                                                              §§push(2);
                                                                              if(!(_loc4_ || _loc3_))
                                                                              {
                                                                                 §§goto(addr583);
                                                                              }
                                                                           }
                                                                        }
                                                                        else
                                                                        {
                                                                           §§push(PRICE_ICON_PP);
                                                                           if(_loc4_ || _loc3_)
                                                                           {
                                                                              §§push(_loc2_);
                                                                              if(_loc4_)
                                                                              {
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(!_loc3_)
                                                                                    {
                                                                                       §§push(3);
                                                                                       if(!(_loc4_ || Boolean(this)))
                                                                                       {
                                                                                          while(true)
                                                                                          {
                                                                                             continue loop4;
                                                                                          }
                                                                                          addr555:
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    addr667:
                                                                                    §§push(PRICE_ICON_RC);
                                                                                    if(_loc4_ || Boolean(this))
                                                                                    {
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       if(§§pop() !== §§pop())
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(7);
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             continue loop4;
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    addr667:
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           continue loop4;
                                                                        }
                                                                        addr671:
                                                                     }
                                                                     else
                                                                     {
                                                                        while(true)
                                                                        {
                                                                           if(§§pop() === §§pop())
                                                                           {
                                                                              if(_loc3_)
                                                                              {
                                                                                 addr649:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(6);
                                                                                    if(!(_loc4_ || _loc3_))
                                                                                    {
                                                                                       continue loop4;
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       continue loop4;
                                                                                    }
                                                                                 }
                                                                                 addr649:
                                                                              }
                                                                           }
                                                                           else
                                                                           {
                                                                              §§push(TYPE_SPECIAL_GOOD);
                                                                              if(!_loc3_)
                                                                              {
                                                                                 §§push(_loc2_);
                                                                                 if(_loc4_)
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!(_loc3_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(2);
                                                                                          if(_loc4_)
                                                                                          {
                                                                                             §§goto(addr555);
                                                                                          }
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                       addr611:
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(TYPE_SPECIAL_PERMISSION);
                                                                                       if(_loc3_ && _loc2_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(4);
                                                                                       if(!(_loc4_ || Boolean(this)))
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                       §§goto(addr611);
                                                                                    }
                                                                                    addr603:
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr671);
                                                                        }
                                                                        addr526:
                                                                     }
                                                                     while(true)
                                                                     {
                                                                        §§push(_loc2_);
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                        §§goto(addr667);
                                                                     }
                                                                  }
                                                               }
                                                               §§goto(addr353);
                                                            }
                                                            while(true)
                                                            {
                                                               if(§§pop() === §§pop())
                                                               {
                                                                  if(!(_loc3_ && Boolean(this)))
                                                                  {
                                                                     §§goto(addr575);
                                                                  }
                                                               }
                                                               else
                                                               {
                                                                  §§push(TYPE_EVENT_GOOD);
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                               }
                                                               §§goto(addr649);
                                                            }
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(_loc2_);
                                                            if(_loc4_ || Boolean(_loc1_))
                                                            {
                                                            }
                                                            §§goto(addr667);
                                                         }
                                                         addr638:
                                                      }
                                                   }
                                                   while(true)
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr649);
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(TYPE_ASSIST);
                                                      }
                                                      §§goto(addr668);
                                                   }
                                                }
                                                §§push(_loc2_);
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(_loc4_ || Boolean(this))
                                                      {
                                                         §§goto(addr338);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr575);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(5);
                                                      if(!_loc3_)
                                                      {
                                                         §§goto(addr353);
                                                      }
                                                   }
                                                   §§goto(addr583);
                                                }
                                                else
                                                {
                                                   while(true)
                                                   {
                                                      if(§§pop() === §§pop())
                                                      {
                                                         if(_loc4_)
                                                         {
                                                         }
                                                      }
                                                      else
                                                      {
                                                         §§push(TYPE_IMPROVEMENT);
                                                         if(!_loc3_)
                                                         {
                                                            §§goto(addr638);
                                                         }
                                                      }
                                                      §§goto(addr668);
                                                   }
                                                   addr623:
                                                }
                                             }
                                             else
                                             {
                                                addr453:
                                                addr451:
                                                if(§§pop() == ServerImprovementConstants.QUALITY_COMMON)
                                                {
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      addr461:
                                                      §§push(1);
                                                      if(_loc3_ && Boolean(_loc1_))
                                                      {
                                                         break loop4;
                                                      }
                                                      §§goto(addr469);
                                                   }
                                                }
                                             }
                                             §§goto(addr680);
                                          case 6:
                                             §§push(this._quality);
                                             if(_loc4_)
                                             {
                                                §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                                if(_loc4_)
                                                {
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(_loc4_)
                                                      {
                                                         §§push(4);
                                                         if(_loc4_)
                                                         {
                                                            return §§pop();
                                                         }
                                                         §§goto(addr353);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(this._quality);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         §§push(ServerImprovementConstants.QUALITY_EPIC);
                                                         if(_loc4_ || _loc3_)
                                                         {
                                                         }
                                                         §§goto(addr453);
                                                      }
                                                      §§goto(addr451);
                                                   }
                                                   §§goto(addr461);
                                                }
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      §§goto(addr409);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(this._quality);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(ServerImprovementConstants.QUALITY_RARE);
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                         if(§§pop() == §§pop())
                                                         {
                                                            if(!_loc3_)
                                                            {
                                                               §§push(2);
                                                               if(!_loc3_)
                                                               {
                                                                  addr353:
                                                                  if(_loc4_ || _loc3_)
                                                                  {
                                                                     addr361:
                                                                     switch(§§pop())
                                                                     {
                                                                        case 1:
                                                                           §§push(10);
                                                                           if(_loc3_ && _loc3_)
                                                                           {
                                                                              §§goto(addr361);
                                                                           }
                                                                           return §§pop();
                                                                        default:
                                                                           §§goto(addr196);
                                                                        case 0:
                                                                           §§push(11);
                                                                           if(!_loc3_)
                                                                           {
                                                                              return §§pop();
                                                                           }
                                                                           addr469:
                                                                           return §§pop();
                                                                           break;
                                                                        case 2:
                                                                        case 3:
                                                                           §§push(12);
                                                                           if(!(_loc4_ || Boolean(_loc1_)))
                                                                           {
                                                                              break;
                                                                           }
                                                                           addr176:
                                                                           return §§pop();
                                                                           break;
                                                                        case 4:
                                                                           §§push(9);
                                                                           if(!_loc3_)
                                                                           {
                                                                              break loop30;
                                                                           }
                                                                           break;
                                                                     }
                                                                  }
                                                                  return §§pop();
                                                               }
                                                            }
                                                            §§goto(addr469);
                                                         }
                                                         else
                                                         {
                                                            §§push(this._quality);
                                                            if(!(_loc4_ || Boolean(_loc1_)))
                                                            {
                                                               continue loop0;
                                                            }
                                                         }
                                                         §§goto(addr461);
                                                      }
                                                   }
                                                   §§goto(addr453);
                                                }
                                             }
                                             continue loop0;
                                             §§goto(addr453);
                                             break;
                                          case 7:
                                             §§push(1);
                                             if(!_loc3_)
                                             {
                                                break loop5;
                                             }
                                             continue;
                                          default:
                                             §§goto(addr680);
                                       }
                                       return §§pop();
                                    }
                                    return §§pop();
                                 }
                                 return §§pop();
                              }
                              addr634:
                           }
                           while(true)
                           {
                              §§push(5);
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 §§goto(addr634);
                              }
                              §§goto(addr664);
                           }
                        }
                        else
                        {
                           §§push(TYPE_NORMAL_PERMISSION);
                           if(!_loc3_)
                           {
                              §§push(_loc2_);
                              if(!_loc3_)
                              {
                                 §§goto(addr526);
                              }
                              §§goto(addr667);
                           }
                        }
                        while(true)
                        {
                           §§push(_loc2_);
                           if(_loc4_ || Boolean(_loc1_))
                           {
                           }
                           §§goto(addr667);
                        }
                     }
                     while(true)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc4_ || _loc3_)
                           {
                              §§goto(addr603);
                           }
                           §§goto(addr668);
                        }
                        else
                        {
                           §§push(TYPE_RESOURCE);
                           if(!_loc3_)
                           {
                              §§push(_loc2_);
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr623);
                              }
                              §§goto(addr667);
                           }
                        }
                     }
                  }
                  while(true)
                  {
                     §§goto(addr667);
                  }
               }
            }
            while(true)
            {
               §§push(1);
               if(_loc4_ || _loc2_)
               {
                  §§goto(addr537);
               }
               §§goto(addr671);
            }
         }
      }
      
      private function get priceIcon() : String
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:* = this._priceIcon + this._size;
         if(_loc2_)
         {
            §§push(PRICE_ICON_GOOD);
            if(_loc2_)
            {
               §§push(SIZE_BIG);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(§§pop() + §§pop() === _loc1_)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        §§push(0);
                        if(!_loc2_)
                        {
                           addr609:
                        }
                     }
                     else
                     {
                        addr409:
                        §§push(6);
                        if(_loc3_)
                        {
                           addr532:
                        }
                     }
                  }
                  else
                  {
                     §§push(PRICE_ICON_GOOD);
                     if(_loc2_)
                     {
                        §§push(SIZE_SMALL);
                        if(!_loc3_)
                        {
                           if(§§pop() + §§pop() === _loc1_)
                           {
                              if(_loc2_)
                              {
                                 §§push(1);
                                 if(_loc3_ && _loc2_)
                                 {
                                    addr362:
                                 }
                              }
                              else
                              {
                                 addr504:
                                 §§push(10);
                                 if(!_loc3_)
                                 {
                                    addr507:
                                 }
                                 else
                                 {
                                    addr623:
                                 }
                              }
                           }
                           else
                           {
                              §§push(PRICE_ICON_PERMISSSON);
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(SIZE_BIG);
                                 if(_loc2_)
                                 {
                                    if(§§pop() + §§pop() === _loc1_)
                                    {
                                       if(!(_loc3_ && Boolean(_loc1_)))
                                       {
                                          §§push(2);
                                          if(_loc2_ || _loc2_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr359:
                                          §§push(4);
                                          if(!_loc2_)
                                          {
                                             §§goto(addr532);
                                          }
                                       }
                                       §§goto(addr362);
                                    }
                                    else
                                    {
                                       §§push(PRICE_ICON_PERMISSSON);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          §§push(SIZE_SMALL);
                                          if(_loc2_ || _loc3_)
                                          {
                                             if(§§pop() + §§pop() === _loc1_)
                                             {
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   §§push(3);
                                                   if(!(_loc2_ || Boolean(this)))
                                                   {
                                                      addr462:
                                                   }
                                                }
                                                else
                                                {
                                                   addr574:
                                                   §§push(13);
                                                   if(!(_loc2_ || Boolean(this)))
                                                   {
                                                      §§goto(addr623);
                                                   }
                                                   else
                                                   {
                                                      addr582:
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                §§push(PRICE_ICON_CONSTRUCTED);
                                                if(_loc3_)
                                                {
                                                }
                                                addr586:
                                                §§push(SIZE_BIG);
                                                if(_loc2_)
                                                {
                                                   addr589:
                                                   if(§§pop() + §§pop() === _loc1_)
                                                   {
                                                      if(_loc2_ || _loc2_)
                                                      {
                                                      }
                                                   }
                                                   else
                                                   {
                                                      addr611:
                                                      §§push(PRICE_ICON_RC);
                                                      §§push(SIZE_SMALL);
                                                   }
                                                   addr615:
                                                   §§push(15);
                                                   if(!(_loc3_ && Boolean(_loc1_)))
                                                   {
                                                      §§goto(addr623);
                                                   }
                                                }
                                                if(§§pop() + §§pop() === _loc1_)
                                                {
                                                   §§goto(addr615);
                                                }
                                                else
                                                {
                                                   §§push(16);
                                                }
                                             }
                                          }
                                          addr499:
                                          if(§§pop() + §§pop() === _loc1_)
                                          {
                                             if(_loc2_)
                                             {
                                                §§goto(addr504);
                                             }
                                             else
                                             {
                                                addr554:
                                                §§push(12);
                                                if(_loc3_)
                                                {
                                                   §§goto(addr582);
                                                }
                                                else
                                                {
                                                   addr557:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(PRICE_ICON_PP);
                                             if(_loc3_)
                                             {
                                             }
                                             §§goto(addr586);
                                          }
                                       }
                                       addr366:
                                       §§push(SIZE_SMALL);
                                       if(_loc2_ || _loc2_)
                                       {
                                          if(§§pop() + §§pop() === _loc1_)
                                          {
                                             if(_loc2_ || _loc2_)
                                             {
                                                §§push(5);
                                                if(_loc3_)
                                                {
                                                   §§goto(addr557);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(PRICE_ICON_XP);
                                             if(_loc2_ || _loc3_)
                                             {
                                                §§push(SIZE_BIG);
                                                if(_loc3_)
                                                {
                                                }
                                                addr514:
                                                if(§§pop() + §§pop() === _loc1_)
                                                {
                                                   if(_loc2_ || Boolean(_loc1_))
                                                   {
                                                      addr524:
                                                      §§push(11);
                                                      if(_loc2_ || _loc3_)
                                                      {
                                                         §§goto(addr532);
                                                      }
                                                   }
                                                   §§goto(addr623);
                                                }
                                                else
                                                {
                                                   §§push(PRICE_ICON_EP);
                                                   if(_loc2_)
                                                   {
                                                      §§push(SIZE_BIG);
                                                      if(!(_loc3_ && _loc3_))
                                                      {
                                                         if(§§pop() + §§pop() === _loc1_)
                                                         {
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               §§goto(addr554);
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(PRICE_ICON_EP);
                                                            if(!(_loc3_ && _loc2_))
                                                            {
                                                               addr566:
                                                               §§push(SIZE_SMALL);
                                                               if(_loc2_)
                                                               {
                                                               }
                                                               §§goto(addr589);
                                                            }
                                                            §§goto(addr611);
                                                         }
                                                      }
                                                      addr569:
                                                      if(§§pop() + §§pop() === _loc1_)
                                                      {
                                                         if(_loc2_)
                                                         {
                                                            §§goto(addr574);
                                                         }
                                                         §§goto(addr623);
                                                      }
                                                      else
                                                      {
                                                         §§push(PRICE_ICON_RC);
                                                         if(_loc2_)
                                                         {
                                                         }
                                                         §§goto(addr611);
                                                      }
                                                   }
                                                   §§goto(addr586);
                                                }
                                             }
                                             addr441:
                                             §§push(SIZE_BIG);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                if(§§pop() + §§pop() === _loc1_)
                                                {
                                                   if(!_loc3_)
                                                   {
                                                      addr454:
                                                      §§push(8);
                                                      if(!(_loc3_ && Boolean(_loc1_)))
                                                      {
                                                         §§goto(addr462);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr507);
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(PRICE_ICON_VC);
                                                   if(_loc2_ || Boolean(this))
                                                   {
                                                   }
                                                }
                                             }
                                             §§goto(addr569);
                                          }
                                          §§goto(addr589);
                                       }
                                       if(§§pop() + §§pop() === _loc1_)
                                       {
                                          if(!_loc3_)
                                          {
                                             addr429:
                                             §§push(7);
                                             if(!(_loc2_ || _loc3_))
                                             {
                                                §§goto(addr532);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr454);
                                          }
                                       }
                                       else
                                       {
                                          §§push(PRICE_ICON_VC);
                                          if(_loc2_)
                                          {
                                             §§goto(addr441);
                                          }
                                          §§goto(addr611);
                                       }
                                    }
                                 }
                              }
                              §§push(SIZE_BIG);
                              if(_loc2_ || Boolean(_loc1_))
                              {
                                 if(§§pop() + §§pop() === _loc1_)
                                 {
                                    if(_loc2_ || _loc3_)
                                    {
                                       §§goto(addr359);
                                    }
                                    else
                                    {
                                       §§goto(addr524);
                                    }
                                 }
                                 else
                                 {
                                    §§push(PRICE_ICON_CONSTRUCTED);
                                    if(_loc2_)
                                    {
                                       §§goto(addr366);
                                    }
                                    addr496:
                                    §§push(SIZE_BIG);
                                    if(_loc2_)
                                    {
                                       §§goto(addr499);
                                    }
                                    §§goto(addr589);
                                 }
                              }
                              §§goto(addr514);
                           }
                        }
                        if(§§pop() + §§pop() === _loc1_)
                        {
                           if(_loc2_ || _loc3_)
                           {
                              §§goto(addr409);
                           }
                           else
                           {
                              §§goto(addr429);
                           }
                        }
                        else
                        {
                           §§push(PRICE_ICON_XP);
                           if(_loc2_)
                           {
                              §§push(SIZE_SMALL);
                              if(_loc2_ || _loc2_)
                              {
                                 §§goto(addr366);
                              }
                              §§goto(addr589);
                           }
                           §§goto(addr566);
                        }
                     }
                     §§push(SIZE_SMALL);
                     if(_loc2_)
                     {
                        §§goto(addr514);
                     }
                     §§goto(addr589);
                  }
                  §§goto(addr628);
               }
               §§goto(addr474);
            }
            §§push(SIZE_SMALL);
            if(_loc2_)
            {
               addr474:
               if(§§pop() + §§pop() === _loc1_)
               {
                  if(_loc2_ || _loc3_)
                  {
                     §§push(9);
                     if(_loc2_)
                     {
                     }
                  }
                  else
                  {
                     §§goto(addr554);
                  }
                  §§goto(addr582);
               }
               else
               {
                  §§push(PRICE_ICON_PP);
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr496);
                  }
                  §§goto(addr566);
               }
            }
            §§goto(addr586);
         }
         §§push(14);
         if(_loc2_)
         {
            §§goto(addr609);
         }
         else
         {
            §§goto(addr623);
         }
         return §§pop();
      }
      
      public function get useNew() : Boolean
      {
         return this._useNew;
      }
      
      public function get size() : String
      {
         return this._size;
      }
      
      public function get tooltip() : String
      {
         return this._tooltip;
      }
      
      public function get showCreationAnimation() : Boolean
      {
         return this._showCreationAnimation;
      }
      
      public function set showCreationAnimation(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._showCreationAnimation = param1;
         }
      }
      
      public function get orderId() : uint
      {
         return this._orderId;
      }
      
      public function set orderId(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._orderId = param1;
         }
      }
      
      public function get bonusFactor() : uint
      {
         return this._bonusFactor;
      }
      
      public function get qualityBadge() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this._quality + this.size;
         if(_loc3_ || _loc3_)
         {
            §§push(ServerImprovementConstants.QUALITY_COMMON);
            if(!_loc2_)
            {
               §§push(SIZE_SMALL);
               if(_loc3_)
               {
                  if(§§pop() + §§pop() === _loc1_)
                  {
                     if(_loc3_)
                     {
                        §§push(0);
                        if(!(_loc3_ || _loc3_))
                        {
                           addr251:
                        }
                     }
                     else
                     {
                        addr170:
                        §§push(2);
                        if(!_loc3_)
                        {
                           addr235:
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerImprovementConstants.QUALITY_RARE);
                     if(_loc2_ && _loc3_)
                     {
                     }
                     addr183:
                     §§push(SIZE_SMALL);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        if(§§pop() + §§pop() === _loc1_)
                        {
                           if(_loc3_)
                           {
                              §§push(3);
                              if(_loc2_ && _loc3_)
                              {
                                 addr279:
                              }
                           }
                           else
                           {
                              addr227:
                              §§push(4);
                              if(!(_loc2_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr235);
                              }
                              else
                              {
                                 addr294:
                              }
                           }
                        }
                        else
                        {
                           §§push(ServerImprovementConstants.QUALITY_COMMON);
                           if(_loc3_ || _loc2_)
                           {
                              §§push(SIZE_BIG);
                              if(_loc3_)
                              {
                              }
                           }
                           addr256:
                           §§push(SIZE_BIG);
                           if(!_loc2_)
                           {
                              if(§§pop() + §§pop() === _loc1_)
                              {
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    addr269:
                                    §§push(6);
                                    if(!_loc2_)
                                    {
                                       §§goto(addr279);
                                    }
                                    else
                                    {
                                       §§goto(addr294);
                                    }
                                 }
                              }
                              else
                              {
                                 addr282:
                                 §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
                                 §§push(SIZE_BIG);
                              }
                              addr286:
                              §§push(7);
                              if(_loc3_ || _loc3_)
                              {
                                 §§goto(addr294);
                              }
                           }
                           if(§§pop() + §§pop() === _loc1_)
                           {
                              §§goto(addr286);
                           }
                           else
                           {
                              §§push(8);
                           }
                        }
                     }
                     addr243:
                     if(§§pop() + §§pop() === _loc1_)
                     {
                        if(_loc3_)
                        {
                           §§push(5);
                           if(!_loc2_)
                           {
                              §§goto(addr251);
                           }
                        }
                     }
                     else
                     {
                        §§push(ServerImprovementConstants.QUALITY_EPIC);
                        if(!_loc2_)
                        {
                           §§goto(addr256);
                        }
                        §§goto(addr282);
                     }
                     §§goto(addr286);
                  }
                  addr299:
                  switch(§§pop())
                  {
                     case 0:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_common_small");
                     case 1:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_rare_small");
                     case 2:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_epic_small");
                     case 3:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_legendary_small");
                     case 4:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_common_big");
                     case 5:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_rare_big");
                     case 6:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_epic_big");
                     case 7:
                        return new BriskDynaVo("gui_popups_paperPopup","hip_badge_legendary_big");
                     default:
                        return null;
                  }
               }
               addr217:
               if(§§pop() + §§pop() === _loc1_)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr227);
                  }
                  else
                  {
                     §§goto(addr269);
                  }
               }
               else
               {
                  §§push(ServerImprovementConstants.QUALITY_RARE);
                  if(_loc3_)
                  {
                     §§push(SIZE_BIG);
                     if(_loc3_)
                     {
                        §§goto(addr243);
                     }
                  }
                  §§goto(addr256);
               }
               §§goto(addr299);
            }
            §§push(SIZE_SMALL);
            if(_loc3_)
            {
               if(§§pop() + §§pop() === _loc1_)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr170);
                  }
                  §§goto(addr235);
               }
               else
               {
                  §§push(ServerImprovementConstants.QUALITY_EPIC);
                  if(_loc3_)
                  {
                     §§push(SIZE_SMALL);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr217);
                  }
                  §§goto(addr256);
               }
            }
            if(§§pop() + §§pop() === _loc1_)
            {
               if(!_loc2_)
               {
                  §§goto(addr170);
               }
               else
               {
                  §§goto(addr227);
               }
            }
            else
            {
               §§push(ServerImprovementConstants.QUALITY_LEGENDARY);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr183);
               }
               §§goto(addr282);
            }
            §§goto(addr299);
         }
         §§push(1);
         if(_loc2_ && _loc3_)
         {
            §§goto(addr235);
         }
         §§goto(addr299);
      }
      
      public function get buffGfxVo() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(§§findproperty(BriskDynaVo));
         §§push("gui_popups_citywheel");
         §§push("buff_");
         if(_loc2_)
         {
            §§push(§§pop() + this._buffGfxId);
            if(_loc2_ || _loc2_)
            {
               §§push(§§pop() + "_small");
            }
         }
         return new §§pop().BriskDynaVo(§§pop(),§§pop());
      }
      
      public function get configId() : Number
      {
         return this._cid;
      }
      
      public function get priceIconVo() : BriskDynaVo
      {
         return new BriskDynaVo(this.priceIconLib,this.priceIcon);
      }
      
      public function get itemIconVo() : BriskDynaVo
      {
         return new BriskDynaVo(this.itemIconLib,this.itemIcon);
      }
      
      public function get showBuff() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._buffGfxId == -1);
            if(!(_loc2_ && _loc1_))
            {
               §§push(!§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr77);
                  }
               }
               addr71:
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
                  §§goto(addr79);
               }
               addr79:
               return §§pop();
               §§push(false);
            }
            §§pop();
            if(_loc1_ || _loc1_)
            {
               §§push(this._size == SIZE_SMALL);
               if(_loc1_ || Boolean(this))
               {
                  §§goto(addr71);
               }
               §§goto(addr79);
            }
         }
         §§push(true);
         if(_loc1_)
         {
            addr77:
            return §§pop();
         }
         §§goto(addr79);
      }
   }
}

