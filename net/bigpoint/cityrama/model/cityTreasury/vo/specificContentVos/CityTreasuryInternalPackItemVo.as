package net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class CityTreasuryInternalPackItemVo
   {
      private var _paymentPack:ConfigPaymentPackDTO;
      
      private var _hasDiscount:Boolean;
      
      private var _icon:String;
      
      public function CityTreasuryInternalPackItemVo(param1:ConfigPaymentPackDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super();
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr40);
         }
         this._paymentPack = param1;
         addr40:
      }
      
      public function get price() : Number
      {
         return Math.abs(this._paymentPack.priceRC);
      }
      
      public function get hasDiscount() : Boolean
      {
         return this._hasDiscount;
      }
      
      public function set hasDiscount(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._hasDiscount = param1;
         }
      }
      
      public function get listBackgroundGfx() : BriskDynaVo
      {
         return new BriskDynaVo("gui_popups_paperPopup","special_goldbg_mini");
      }
      
      public function get amountIconGfx() : BriskDynaVo
      {
         return new BriskDynaVo("gui_popups_paperPopup","mini_icon_good");
      }
      
      public function get smallPackGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(§§findproperty(BriskDynaVo));
         §§push("gui_popups_goodRebuyPopup");
         §§push("rebuyPack_");
         if(!_loc1_)
         {
            §§push(§§pop() + this._paymentPack.gfxId);
            if(_loc1_ && Boolean(this))
            {
            }
            §§goto(addr39);
         }
         addr39:
         §§pop() + "_small";
         return new §§pop().BriskDynaVo(§§pop(),§§pop());
      }
      
      public function set icon(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._icon = param1;
         }
      }
      
      public function get smallTopLeftIconGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            if(this._icon)
            {
               if(_loc1_ || _loc1_)
               {
               }
            }
            return new BriskDynaVo("gui_popups_paperPopup","improvement_shop_sparkle");
         }
         return new BriskDynaVo("gui_popups_paperPopup",this._icon + "_small");
      }
      
      public function get bigPackIconGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(this._icon)
            {
               if(_loc1_ || _loc1_)
               {
                  return new BriskDynaVo("gui_popups_paperPopup",this._icon + "_medium");
               }
            }
         }
         return null;
      }
      
      public function get tooltip() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(LocaUtils);
         §§push("rcl.purchasePacks.name");
         §§push("rcl.purchasePacks.name.");
         if(!_loc2_)
         {
            §§push(§§pop() + this._paymentPack.locaId);
         }
         return §§pop().getString(§§pop(),§§pop());
      }
      
      public function get priceText() : String
      {
         return LocaUtils.getThousendSeperatedNumber(this.price);
      }
      
      public function get paymentPack() : ConfigPaymentPackDTO
      {
         return this._paymentPack;
      }
      
      public function get packContentAmount() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._paymentPack);
            if(_loc1_)
            {
               if(§§pop().resources.length > 0)
               {
                  if(!_loc2_)
                  {
                     §§push(this._paymentPack);
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr62);
               }
               §§push(this._paymentPack);
               if(!_loc2_)
               {
                  if(§§pop().goods.length > 0)
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  return 0;
               }
               §§goto(addr62);
            }
            return §§pop().resources[0].outputAmount;
         }
         addr62:
         this._paymentPack;
         return §§pop().goods[0].outputAmount;
      }
      
      public function get packName() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(LocaUtils);
         §§push("rcl.purchasePacks.name");
         §§push("rcl.purchasePacks.name.");
         if(_loc1_)
         {
            §§push(§§pop() + this._paymentPack.locaId);
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr38);
         }
         addr38:
         §§pop() + ".capital";
         return §§pop().getString(§§pop(),§§pop());
      }
      
      public function get packDescriptionText() : String
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigGoodDTO = null;
         var _loc2_:ConfigResourceDTO = null;
         if(_loc5_)
         {
            §§push(this._paymentPack);
            if(_loc5_)
            {
               addr244:
               if(§§pop().goods.length > 0)
               {
                  if(_loc5_)
                  {
                     §§push(this._paymentPack);
                     if(_loc5_ || _loc3_)
                     {
                        if(§§pop().goods[0].goodConfig)
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        addr438:
                        return "";
                        addr241:
                     }
                  }
                  addr271:
                  _loc2_ = this.paymentPack.resources[0].resourceConfig;
                  §§push(_loc2_.type);
                  loop0:
                  while(true)
                  {
                     var _loc3_:* = §§pop();
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                        if(_loc5_)
                        {
                           §§push(_loc3_);
                           if(_loc5_)
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                                 addr436:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.educationpoints.flavor",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                          return §§pop();
                                       }
                                       break;
                                    case 1:
                                       §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.productionpoints.flavor",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                                       if(_loc5_)
                                       {
                                          return §§pop();
                                       }
                                       break;
                                    case 2:
                                       §§push(LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.virtualcurrency.flavor",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                                       if(!_loc4_)
                                       {
                                          return §§pop();
                                       }
                                       break loop0;
                                    case 3:
                                       §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.realCurrency",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                                       if(_loc5_)
                                       {
                                          break loop0;
                                       }
                                       break;
                                    default:
                                       §§goto(addr438);
                                 }
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                 if(_loc4_ && Boolean(_loc2_))
                                 {
                                 }
                                 addr426:
                                 §§push(_loc3_);
                              }
                              addr428:
                              §§push(3);
                              if(!_loc4_)
                              {
                                 addr431:
                              }
                              §§goto(addr436);
                           }
                           addr427:
                           if(§§pop() === §§pop())
                           {
                              §§goto(addr428);
                           }
                           else
                           {
                              §§push(4);
                           }
                           §§goto(addr436);
                        }
                        §§push(_loc3_);
                        if(_loc5_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!_loc4_)
                              {
                                 §§push(1);
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 addr420:
                                 §§push(2);
                                 if(_loc4_)
                                 {
                                    §§goto(addr431);
                                 }
                              }
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                              if(_loc5_ || Boolean(_loc1_))
                              {
                                 §§push(_loc3_);
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr427);
                              }
                              §§goto(addr426);
                           }
                           §§goto(addr436);
                        }
                        if(§§pop() === §§pop())
                        {
                           if(!_loc4_)
                           {
                              §§goto(addr420);
                           }
                           §§goto(addr436);
                        }
                        else
                        {
                           §§goto(addr426);
                           §§push(ServerResConst.RESOURCE_REALCURRENCY);
                        }
                        §§goto(addr428);
                     }
                     §§push(0);
                     if(_loc4_ && Boolean(_loc1_))
                     {
                        §§goto(addr431);
                     }
                     §§goto(addr436);
                  }
                  return §§pop();
                  addr269:
               }
               else
               {
                  §§push(this._paymentPack);
               }
               if(§§pop().resources.length > 0)
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     §§push(this.paymentPack);
                     if(_loc5_ || Boolean(_loc2_))
                     {
                        if(!§§pop().resources[0].resourceConfig)
                        {
                        }
                     }
                     §§goto(addr271);
                  }
                  §§goto(addr269);
               }
               §§goto(addr438);
            }
            addr57:
            _loc1_ = §§pop().goods[0].goodConfig;
            if(_loc5_ || _loc3_)
            {
               §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.GOOD_KEY));
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.keys.plural",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr240);
                  }
               }
               addr147:
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN));
                     if(_loc5_)
                     {
                        addr156:
                        if(§§pop())
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.wheelBuffToken.plural",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                              if(!_loc4_)
                              {
                                 §§goto(addr175);
                              }
                              else
                              {
                                 §§goto(addr240);
                              }
                           }
                        }
                        else
                        {
                           §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN));
                           if(_loc4_ && Boolean(_loc2_))
                           {
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.wheelToken.plural",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                           if(_loc5_)
                           {
                              return §§pop();
                           }
                        }
                        else
                        {
                           addr231:
                           §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.granite.plural",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                        }
                        addr240:
                        return §§pop();
                     }
                     addr223:
                  }
                  §§goto(addr241);
               }
               else
               {
                  §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_GOOD_GRANITE));
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§goto(addr231);
                  }
               }
               §§goto(addr438);
            }
            §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.GOOD_DEXTRO));
            if(_loc5_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(LocaUtils.getString("rcl.purchasePacks.description","rcl.purchasePacks.description.dextro.plural",[LocaUtils.getThousendSeperatedNumber(this.packContentAmount)]));
                     if(_loc5_ || Boolean(this))
                     {
                        return §§pop();
                     }
                     addr175:
                     return §§pop();
                  }
                  §§goto(addr223);
               }
               else
               {
                  §§push(_loc1_.isTaggedGoodByTagName(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN));
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     §§goto(addr147);
                  }
               }
               §§goto(addr438);
            }
            §§goto(addr156);
         }
         §§push(this._paymentPack);
         if(_loc5_ || Boolean(this))
         {
            §§goto(addr57);
         }
         else
         {
            §§goto(addr244);
         }
      }
      
      public function get bigPackGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(§§findproperty(BriskDynaVo));
         §§push("gui_popups_goodRebuyPopup");
         §§push("rebuyPack_");
         if(!_loc2_)
         {
            §§push(§§pop() + this._paymentPack.gfxId);
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr38);
         }
         addr38:
         §§pop() + "_big";
         return new §§pop().BriskDynaVo(§§pop(),§§pop());
      }
      
      public function get buttonAffordableTooltip() : String
      {
         return LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.button.enabled.tooltip");
      }
      
      public function get buttonNotAffordableTooltip() : String
      {
         return LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.button.plus.tooltip");
      }
   }
}

