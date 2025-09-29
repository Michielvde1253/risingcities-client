package net.bigpoint.cityrama.view.cityTreasury.ui.components
{
   import flash.events.MouseEvent;
   import mx.events.FlexEvent;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryCategoryVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryBonusCodeVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryCashForActionVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryExternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackItemVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRealCurrencyPackItemVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRealCurrencyPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRentCollectorVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.view.cityTreasury.event.CityTreasuryEvent;
   import net.bigpoint.cityrama.view.cityTreasury.event.ItemPurchaseEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryBonusCodeSkin;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryCashForActionSkin;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryExternalPackSkin;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryInternalPackSkin;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryRealCurrencySkin;
   import net.bigpoint.cityrama.view.cityTreasury.ui.skins.CityTreasuryRentCollectorSkin;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.List;
   import spark.components.supportClasses.SkinnableComponent;
   import spark.events.IndexChangeEvent;
   import spark.primitives.Rect;
   
   public class CityTreasuryContentComponent extends SkinnableComponent
   {
      public static const TYPE_INTERNAL_PACK:String = "TYPE_INTERNAL_PACK";
      
      public static const TYPE_EXTERNAL_PACK:String = "TYPE_EXTERNAL_PACK";
      
      public static const TYPE_CASH_FOR_ACTION:String = "TYPE_CASH_FOR_ACTION";
      
      public static const TYPE_BONUS_CODE:String = "TYPE_BONUS_CODE";
      
      public static const TYPE_REAL_CURRENCY:String = "TYPE_REAL_CURRENCY";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         TYPE_INTERNAL_PACK = "TYPE_INTERNAL_PACK";
         if(_loc1_ || CityTreasuryContentComponent)
         {
            TYPE_EXTERNAL_PACK = "TYPE_EXTERNAL_PACK";
            if(!_loc2_)
            {
               TYPE_CASH_FOR_ACTION = "TYPE_CASH_FOR_ACTION";
               if(_loc1_ || _loc2_)
               {
               }
            }
            TYPE_BONUS_CODE = "TYPE_BONUS_CODE";
            if(!(_loc2_ && _loc2_))
            {
               TYPE_REAL_CURRENCY = "TYPE_REAL_CURRENCY";
               if(_loc2_ && CityTreasuryContentComponent)
               {
               }
               §§goto(addr116);
            }
         }
         _skinParts = {
            "packList":false,
            "listHeaderLabel":false,
            "packGfx":false,
            "headerLabel":false,
            "oldPriceLabel":false,
            "purchaseButton":true,
            "purchaseLabel":false,
            "plusIcon":false,
            "buttonIcon":false,
            "priceLine":false,
            "runtimeLabel":false,
            "mainText":false,
            "packContentList":false,
            "packIconGfx":false,
            "extraText":false,
            "errorLabel":false,
            "priceLabel":false
         };
         §§goto(addr72);
      }
      
      public static const TYPE_RENTCOLLECTOR:String = "TYPE_RENTCOLLECTOR";
      
      if(!_loc2_)
      {
         addr72:
         §§goto(addr116);
      }
      addr116:
      
      public var purchaseButton:MultistateButton;
      
      public var packList:List;
      
      public var listHeaderLabel:LocaLabel;
      
      public var mainText:LocaLabel;
      
      public var headerLabel:LocaLabel;
      
      public var packGfx:BriskImageDynaLib;
      
      public var packIconGfx:BriskImageDynaLib;
      
      public var purchaseLabel:LocaLabel;
      
      public var packContentList:List;
      
      public var errorLabel:LocaLabel;
      
      public var plusIcon:BriskImageDynaLib;
      
      public var priceLabel:LocaLabel;
      
      public var oldPriceLabel:LocaLabel;
      
      public var priceLine:Rect;
      
      public var buttonIcon:BriskImageDynaLib;
      
      public var extraText:LocaLabel;
      
      public var runtimeLabel:LocaLabel;
      
      private var _data:CityTreasuryCategoryVo;
      
      private var _isDirty:Boolean;
      
      private var _currentSelectedPackIndex:int = -1;
      
      public function CityTreasuryContentComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.commitProperties();
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._data);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     §§goto(addr60);
                  }
                  §§pop();
                  if(_loc1_ || _loc1_)
                  {
                     §§push(this._isDirty);
                     if(_loc1_)
                     {
                        §§push(§§pop());
                        if(!(_loc2_ && _loc2_))
                        {
                           §§goto(addr60);
                        }
                        addr169:
                        if(§§pop())
                        {
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§goto(addr301);
                           }
                           §§goto(addr288);
                        }
                        §§goto(addr199);
                     }
                     addr220:
                     if(§§pop())
                     {
                        if(!_loc2_)
                        {
                           §§goto(addr223);
                        }
                        §§goto(addr288);
                     }
                  }
                  §§goto(addr232);
               }
               §§push(§§pop().contentVo);
               if(_loc1_)
               {
                  §§push(§§pop() is CityTreasuryCashForActionVo);
                  if(_loc1_ || Boolean(this))
                  {
                     §§goto(addr220);
                  }
                  §§goto(addr243);
               }
               §§goto(addr199);
            }
            §§push(this.purchaseButton);
            if(!(_loc2_ && _loc2_))
            {
               §§push(true);
               if(_loc1_ || _loc1_)
               {
                  §§pop().enabled = §§pop();
                  if(_loc1_)
                  {
                     §§push(this.purchaseButton);
                     if(_loc2_ && _loc1_)
                     {
                     }
                     §§goto(addr292);
                  }
                  §§goto(addr243);
               }
               §§goto(addr187);
            }
            §§push(false);
            if(!_loc2_)
            {
               §§pop().useConfirmation = §§pop();
               if(!_loc2_)
               {
                  §§push(this._data);
                  if(_loc1_)
                  {
                     §§push(§§pop().contentVo);
                     if(!_loc2_)
                     {
                        §§push(§§pop() is CityTreasuryRealCurrencyPackVo);
                        if(_loc1_ || _loc1_)
                        {
                           if(§§pop())
                           {
                              if(!_loc2_)
                              {
                                 this.handleRealCurrencyPackVo();
                                 if(_loc1_ || _loc1_)
                                 {
                                 }
                              }
                              §§goto(addr187);
                           }
                           §§push(this._data);
                           if(_loc2_ && _loc2_)
                           {
                           }
                           §§goto(addr199);
                        }
                        §§goto(addr271);
                     }
                     §§goto(addr267);
                  }
                  §§push(§§pop().contentVo);
                  if(_loc1_ || _loc2_)
                  {
                     §§push(§§pop() is CityTreasuryInternalPackVo);
                     if(_loc1_ || _loc1_)
                     {
                        §§goto(addr169);
                     }
                     §§goto(addr271);
                  }
                  §§goto(addr267);
               }
               §§goto(addr243);
            }
            §§goto(addr187);
         }
         this.handleBonusCodeVo();
         addr60:
         if(§§pop())
         {
            if(_loc1_)
            {
               this._isDirty = false;
               if(_loc2_ && Boolean(this))
               {
               }
               addr301:
               §§push(this.purchaseButton);
               if(_loc1_ || _loc2_)
               {
                  addr187:
                  §§pop().useConfirmation = true;
                  if(_loc1_)
                  {
                     this.handleInternalPackVo();
                     if(!(_loc2_ && _loc1_))
                     {
                        addr199:
                        §§push(this._data);
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr323:
                        if(§§pop().contentVo is CityTreasuryBonusCodeVo)
                        {
                           if(_loc1_ || _loc2_)
                           {
                           }
                        }
                     }
                     addr223:
                     this.handleCashForActionVo();
                     if(_loc1_ || _loc1_)
                     {
                        addr232:
                        §§push(this._data);
                        if(_loc1_)
                        {
                           §§push(§§pop().contentVo);
                           if(!_loc2_)
                           {
                              §§push(§§pop() is CityTreasuryExternalPackVo);
                              if(_loc1_)
                              {
                                 addr243:
                                 if(§§pop())
                                 {
                                    if(!(_loc2_ && _loc2_))
                                    {
                                       this.handleExternalPackVo();
                                       if(_loc2_ && _loc1_)
                                       {
                                       }
                                    }
                                 }
                                 §§push(this._data);
                                 if(_loc1_)
                                 {
                                    §§push(§§pop().contentVo);
                                    if(_loc1_)
                                    {
                                    }
                                    §§goto(addr323);
                                 }
                              }
                              §§goto(addr323);
                           }
                           addr267:
                           §§push(§§pop() is CityTreasuryRentCollectorVo);
                           if(_loc1_)
                           {
                              addr271:
                              if(§§pop())
                              {
                                 if(_loc2_ && _loc2_)
                                 {
                                 }
                              }
                              addr288:
                              §§push(this.purchaseButton);
                              if(!_loc2_)
                              {
                                 addr292:
                                 §§pop().removeEventListener(MouseEvent.CLICK,this.handlePurchaseButtonClick);
                                 if(_loc2_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr323);
                     }
                     this.handleRentCollectorVo();
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr288);
                     }
                  }
                  addr320:
                  §§goto(addr323);
                  §§push(this._data);
               }
               §§pop().addEventListener(MouseEvent.CLICK,this.handlePurchaseButtonClick);
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr320);
               }
            }
            §§goto(addr301);
            §§push(this.purchaseButton);
         }
      }
      
      private function handleBonusCodeVo() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CityTreasuryBonusCodeVo = this._data.contentVo as CityTreasuryBonusCodeVo;
         if(_loc3_ || _loc2_)
         {
            §§push(this.headerLabel);
            if(_loc3_ || _loc2_)
            {
               addr52:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this.headerLabel);
                  }
               }
               §§push(this.mainText);
               if(_loc3_)
               {
                  addr66:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                     addr87:
                     this.packGfx.briskDynaVo = _loc1_.packGfx;
                     addr85:
                     if(!_loc2_)
                     {
                        addr92:
                        §§push(this.errorLabel);
                        if(_loc3_)
                        {
                           §§goto(addr116);
                        }
                        §§pop().text = _loc1_.errorLabel;
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§goto(addr116);
                        }
                     }
                     addr116:
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§push(this.errorLabel);
                        }
                     }
                     §§push(this.purchaseButton);
                     if(_loc3_)
                     {
                        §§push(_loc1_.buttonLabel);
                        if(_loc3_ || Boolean(this))
                        {
                           §§pop().label = §§pop();
                           §§goto(addr160);
                        }
                        §§pop().toolTip = §§pop();
                        if(_loc2_ && _loc2_)
                        {
                        }
                        §§goto(addr160);
                     }
                     §§pop().removeEventListener(MouseEvent.CLICK,this.handlePurchaseButtonClick);
                     addr160:
                     if(!_loc2_)
                     {
                        §§push(this.purchaseButton);
                        if(_loc3_)
                        {
                           §§push(_loc1_.buttonTooltip);
                        }
                     }
                     return;
                     §§push(this.purchaseButton);
                  }
                  §§push(this.packGfx);
                  if(!(_loc2_ && _loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr85);
                     }
                     §§goto(addr92);
                  }
                  §§goto(addr87);
               }
               §§pop().text = _loc1_.mainText;
               if(!_loc2_)
               {
                  §§goto(addr66);
               }
               §§goto(addr160);
            }
            §§pop().text = _loc1_.headerLabel;
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr52);
            }
            §§goto(addr116);
         }
         §§goto(addr52);
         §§push(this.mainText);
      }
      
      private function handleRentCollectorVo() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:CityTreasuryRentCollectorVo = this._data.contentVo as CityTreasuryRentCollectorVo;
         if(!(_loc4_ && _loc3_))
         {
            §§push(this.headerLabel);
            if(!_loc4_)
            {
               addr46:
               if(§§pop())
               {
                  addr464:
                  addr503:
                  if(!(_loc4_ && _loc2_))
                  {
                     §§push(this.headerLabel);
                  }
                  §§push(this.purchaseButton);
                  if(_loc3_)
                  {
                     §§push(_loc1_.buttonLabel);
                     if(!_loc4_)
                     {
                        §§pop().label = §§pop();
                        §§goto(addr524);
                     }
                     §§goto(addr523);
                  }
                  addr523:
                  §§pop().toolTip = §§pop();
                  addr524:
                  if(_loc3_ || _loc2_)
                  {
                     addr519:
                     §§push(this.purchaseButton);
                  }
                  return;
                  §§push(_loc1_.buttonTooltip);
               }
               §§push(this.packGfx);
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr70:
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(this.packGfx);
                     }
                  }
                  §§push(this.mainText);
                  if(_loc3_)
                  {
                     addr94:
                     if(§§pop())
                     {
                        addr279:
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(this.mainText);
                        }
                        §§push(this.buttonIcon);
                        if(_loc3_)
                        {
                           addr283:
                           §§pop().briskDynaVo = _loc1_.smallPackIconGfx;
                           addr342:
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              addr347:
                              §§push(this.buttonIcon);
                              if(_loc3_)
                              {
                                 §§push(this.buttonIcon);
                                 if(!_loc4_)
                                 {
                                    §§push(true);
                                    if(_loc3_ || Boolean(this))
                                    {
                                       addr350:
                                       §§push(§§pop());
                                       if(!_loc4_)
                                       {
                                          var _loc2_:* = §§pop();
                                          if(!(_loc4_ && Boolean(this)))
                                          {
                                             §§pop().includeInLayout = §§pop();
                                             if(_loc3_ || Boolean(this))
                                             {
                                                §§push(_loc2_);
                                                if(_loc3_ || _loc2_)
                                                {
                                                   if(!_loc4_)
                                                   {
                                                      §§pop().visible = §§pop();
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      addr378:
                                                      if(_loc1_.hasDiscount)
                                                      {
                                                         if(_loc3_)
                                                         {
                                                            §§push(this.priceLabel);
                                                            if(!(_loc4_ && _loc2_))
                                                            {
                                                               addr392:
                                                               §§pop().text = _loc1_.discountLabel;
                                                               if(_loc3_)
                                                               {
                                                                  addr469:
                                                                  §§push(this.priceLabel);
                                                                  if(_loc3_)
                                                                  {
                                                                     §§push(this.priceLabel);
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§push(true);
                                                                        if(_loc3_)
                                                                        {
                                                                           addr472:
                                                                           §§push(§§pop());
                                                                           if(!_loc4_)
                                                                           {
                                                                              _loc2_ = §§pop();
                                                                              if(!(_loc4_ && Boolean(this)))
                                                                              {
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(_loc3_ || _loc2_)
                                                                                 {
                                                                                    §§push(_loc2_);
                                                                                    if(_loc3_)
                                                                                    {
                                                                                       if(!(_loc4_ && _loc3_))
                                                                                       {
                                                                                          §§pop().visible = §§pop();
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             if(this.priceLine)
                                                                                             {
                                                                                                if(_loc4_ && _loc2_)
                                                                                                {
                                                                                                   addr478:
                                                                                                   if(this.priceLine)
                                                                                                   {
                                                                                                      if(_loc4_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr464);
                                                                                          }
                                                                                          §§goto(addr519);
                                                                                       }
                                                                                    }
                                                                                    addr475:
                                                                                    §§pop().visible = §§pop();
                                                                                    if(!_loc4_)
                                                                                    {
                                                                                       §§goto(addr478);
                                                                                    }
                                                                                 }
                                                                                 addr474:
                                                                                 §§goto(addr475);
                                                                              }
                                                                              addr473:
                                                                              §§goto(addr474);
                                                                              §§push(_loc2_);
                                                                           }
                                                                           §§pop().includeInLayout = §§pop();
                                                                           §§goto(addr473);
                                                                        }
                                                                        addr471:
                                                                        _loc2_ = §§pop();
                                                                        §§goto(addr472);
                                                                     }
                                                                     addr470:
                                                                     §§goto(addr471);
                                                                     §§push(§§pop());
                                                                  }
                                                                  §§goto(addr470);
                                                                  §§push(false);
                                                               }
                                                               this.priceLine.includeInLayout = _loc2_ = true;
                                                               this.priceLine.visible = _loc2_;
                                                               if(!_loc4_)
                                                               {
                                                                  §§goto(addr464);
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr524);
                                                      }
                                                      else
                                                      {
                                                         §§push(this.priceLabel);
                                                      }
                                                      §§goto(addr469);
                                                      §§push(this.priceLabel);
                                                   }
                                                   §§goto(addr503);
                                                }
                                                addr353:
                                                §§pop().visible = §§pop();
                                                if(!(_loc4_ && _loc3_))
                                                {
                                                   addr361:
                                                   §§push(this.priceLabel);
                                                   if(!(_loc4_ && _loc2_))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(!(_loc4_ && _loc2_))
                                                         {
                                                            §§goto(addr378);
                                                         }
                                                      }
                                                   }
                                                   §§goto(addr392);
                                                }
                                                §§goto(addr464);
                                             }
                                             addr352:
                                             §§goto(addr353);
                                          }
                                          addr351:
                                          §§goto(addr352);
                                          §§push(_loc2_);
                                       }
                                       §§pop().includeInLayout = §§pop();
                                       §§goto(addr351);
                                    }
                                    addr349:
                                    _loc2_ = §§pop();
                                    §§goto(addr350);
                                 }
                                 addr348:
                                 §§goto(addr349);
                                 §§push(§§pop());
                              }
                              §§goto(addr348);
                              §§push(false);
                           }
                           §§goto(addr361);
                        }
                        §§goto(addr347);
                        §§push(this.buttonIcon);
                     }
                     §§push(this.purchaseLabel);
                     if(_loc3_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              §§push(this.purchaseLabel);
                           }
                           §§goto(addr464);
                        }
                        addr108:
                        §§push(this.extraText);
                        if(_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(this.extraText);
                              }
                              §§goto(addr347);
                           }
                           addr127:
                           §§push(this.runtimeLabel);
                           if(!_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§push(this.runtimeLabel);
                                 }
                                 §§goto(addr347);
                              }
                              addr146:
                              §§push(this.packIconGfx);
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       addr158:
                                       if(_loc1_.bigPackIconGfx)
                                       {
                                          if(_loc3_)
                                          {
                                             addr163:
                                             §§push(this.packIconGfx);
                                             if(_loc3_)
                                             {
                                                §§pop().briskDynaVo = _loc1_.bigPackIconGfx;
                                                if(_loc4_ && _loc3_)
                                                {
                                                }
                                                §§goto(addr342);
                                             }
                                          }
                                          addr241:
                                          §§push(this.packIconGfx);
                                          if(_loc3_ || Boolean(this))
                                          {
                                             §§push(this.packIconGfx);
                                             if(_loc3_ || _loc3_)
                                             {
                                                §§push(true);
                                                if(_loc3_ || _loc3_)
                                                {
                                                   addr244:
                                                   §§push(§§pop());
                                                   if(!_loc4_)
                                                   {
                                                      _loc2_ = §§pop();
                                                      if(_loc3_)
                                                      {
                                                         §§pop().includeInLayout = §§pop();
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(_loc2_);
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               if(_loc3_ || _loc3_)
                                                               {
                                                                  §§pop().visible = §§pop();
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                                  §§goto(addr347);
                                                               }
                                                            }
                                                            addr247:
                                                            §§pop().visible = §§pop();
                                                            if(_loc4_)
                                                            {
                                                            }
                                                         }
                                                         addr246:
                                                         §§goto(addr247);
                                                      }
                                                      addr245:
                                                      §§goto(addr246);
                                                      §§push(_loc2_);
                                                   }
                                                   §§pop().includeInLayout = §§pop();
                                                   §§goto(addr245);
                                                }
                                                addr243:
                                                _loc2_ = §§pop();
                                                §§goto(addr244);
                                             }
                                             addr242:
                                             §§goto(addr243);
                                             §§push(§§pop());
                                          }
                                          §§goto(addr242);
                                          §§push(false);
                                       }
                                       else
                                       {
                                          §§push(this.packIconGfx);
                                       }
                                    }
                                    §§goto(addr464);
                                 }
                                 addr250:
                                 §§push(this.buttonIcon);
                                 if(_loc3_ || _loc3_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          if(_loc1_.smallPackIconGfx)
                                          {
                                             if(_loc3_)
                                             {
                                                §§goto(addr279);
                                             }
                                          }
                                          else
                                          {
                                             §§push(this.buttonIcon);
                                          }
                                          §§goto(addr279);
                                       }
                                       §§goto(addr469);
                                    }
                                    §§goto(addr361);
                                 }
                                 §§goto(addr283);
                              }
                              §§goto(addr241);
                              §§push(this.packIconGfx);
                           }
                           §§pop().text = _loc1_.runtimeText;
                           if(_loc3_)
                           {
                              §§goto(addr146);
                           }
                           §§goto(addr524);
                        }
                        §§pop().text = _loc1_.bottomText;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           §§goto(addr127);
                        }
                        §§goto(addr158);
                     }
                     §§pop().text = _loc1_.purchaseLabel;
                     if(_loc3_)
                     {
                        §§goto(addr108);
                     }
                     §§goto(addr163);
                  }
                  §§pop().text = _loc1_.topText;
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr108);
               }
               §§pop().briskDynaVo = _loc1_.packGfx;
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§goto(addr70);
               }
               §§goto(addr250);
            }
            §§pop().text = _loc1_.headerText;
            if(_loc3_)
            {
               §§goto(addr46);
            }
            §§goto(addr94);
         }
         this.priceLine.includeInLayout = _loc2_ = false;
         this.priceLine.visible = _loc2_;
         if(!_loc4_)
         {
            §§goto(addr464);
         }
         §§goto(addr524);
      }
      
      private function handleExternalPackVo() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:CityTreasuryExternalPackVo = this._data.contentVo as CityTreasuryExternalPackVo;
         if(_loc3_ || _loc2_)
         {
            §§push(this.headerLabel);
            if(_loc3_ || Boolean(_loc1_))
            {
               addr46:
               if(§§pop())
               {
                  addr116:
                  if(_loc3_)
                  {
                     §§push(this.headerLabel);
                  }
                  §§push(this.packIconGfx);
                  if(!_loc4_)
                  {
                     §§pop().briskDynaVo = _loc1_.bigPackIconGfx;
                     if(!(_loc4_ && _loc3_))
                     {
                        addr189:
                        §§push(this.packIconGfx);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(this.packIconGfx);
                           if(!(_loc4_ && Boolean(_loc1_)))
                           {
                              §§push(true);
                              if(!_loc4_)
                              {
                                 addr192:
                                 §§push(§§pop());
                                 if(_loc3_ || _loc3_)
                                 {
                                    var _loc2_:* = §§pop();
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§pop().includeInLayout = §§pop();
                                       if(_loc3_)
                                       {
                                          §§push(_loc2_);
                                          if(!_loc4_)
                                          {
                                             addr291:
                                             if(_loc3_)
                                             {
                                                §§pop().visible = §§pop();
                                                if(_loc3_ || Boolean(_loc1_))
                                                {
                                                   addr203:
                                                   if(this.packContentList)
                                                   {
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         this.packContentList.dataProvider = _loc1_.packContentData;
                                                         if(_loc3_)
                                                         {
                                                         }
                                                         addr486:
                                                      }
                                                      addr234:
                                                      this.purchaseLabel.text = _loc1_.purchaseLabel;
                                                      addr232:
                                                      if(_loc4_)
                                                      {
                                                      }
                                                      addr368:
                                                      §§push(this.priceLabel);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc3_ || Boolean(this))
                                                            {
                                                               addr385:
                                                               if(_loc1_.hasDiscount)
                                                               {
                                                                  addr522:
                                                                  if(_loc3_ || Boolean(_loc1_))
                                                                  {
                                                                     addr395:
                                                                     §§push(this.priceLabel);
                                                                     if(_loc3_)
                                                                     {
                                                                        §§pop().text = _loc1_.priceLabel;
                                                                        if(_loc3_ || Boolean(this))
                                                                        {
                                                                        }
                                                                        addr473:
                                                                        this.priceLine.visible = this.priceLine.includeInLayout = true;
                                                                        if(_loc3_)
                                                                        {
                                                                           §§goto(addr486);
                                                                        }
                                                                     }
                                                                     addr413:
                                                                     §§push(this.priceLabel);
                                                                     if(!(_loc4_ && _loc2_))
                                                                     {
                                                                        §§push(true);
                                                                        if(_loc3_ || Boolean(this))
                                                                        {
                                                                           addr494:
                                                                           §§push(§§pop());
                                                                           if(!_loc4_)
                                                                           {
                                                                              _loc2_ = §§pop();
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§pop().includeInLayout = §§pop();
                                                                                 if(!(_loc4_ && _loc3_))
                                                                                 {
                                                                                    §§push(_loc2_);
                                                                                    if(_loc3_ || _loc2_)
                                                                                    {
                                                                                       if(!(_loc4_ && Boolean(this)))
                                                                                       {
                                                                                          §§pop().visible = §§pop();
                                                                                          if(!_loc4_)
                                                                                          {
                                                                                             if(this.priceLine)
                                                                                             {
                                                                                                if(_loc3_ || _loc2_)
                                                                                                {
                                                                                                   §§goto(addr473);
                                                                                                }
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr486);
                                                                                       }
                                                                                    }
                                                                                    addr497:
                                                                                    §§pop().visible = §§pop();
                                                                                    if(_loc3_ || Boolean(_loc1_))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                                 addr496:
                                                                                 §§goto(addr497);
                                                                              }
                                                                              addr495:
                                                                              §§goto(addr496);
                                                                              §§push(_loc2_);
                                                                           }
                                                                           §§pop().includeInLayout = §§pop();
                                                                           §§goto(addr495);
                                                                        }
                                                                        addr493:
                                                                        _loc2_ = §§pop();
                                                                        §§goto(addr494);
                                                                     }
                                                                     else
                                                                     {
                                                                        addr491:
                                                                        §§push(false);
                                                                     }
                                                                     §§goto(addr493);
                                                                     §§push(§§pop());
                                                                  }
                                                                  this.priceLine.visible = this.priceLine.includeInLayout = false;
                                                               }
                                                               else
                                                               {
                                                                  §§push(this.priceLabel);
                                                               }
                                                            }
                                                            addr409:
                                                            §§push(this.priceLabel);
                                                            if(!_loc4_)
                                                            {
                                                               §§goto(addr413);
                                                            }
                                                            §§goto(addr491);
                                                         }
                                                      }
                                                      §§goto(addr491);
                                                      §§push(this.priceLabel);
                                                   }
                                                   §§push(this.purchaseLabel);
                                                   if(!_loc4_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc3_ || Boolean(_loc1_))
                                                         {
                                                            §§goto(addr232);
                                                         }
                                                         §§goto(addr486);
                                                      }
                                                   }
                                                   §§goto(addr234);
                                                }
                                                addr239:
                                                §§push(this.purchaseButton);
                                                if(_loc3_)
                                                {
                                                   §§push(_loc1_.buttonLabel);
                                                   if(!_loc4_)
                                                   {
                                                      §§pop().label = §§pop();
                                                      addr281:
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         §§push(this.purchaseButton);
                                                      }
                                                      if(_loc1_.smallPackIconGfx)
                                                      {
                                                         if(_loc3_ || Boolean(this))
                                                         {
                                                         }
                                                         §§goto(addr395);
                                                      }
                                                      else
                                                      {
                                                         §§push(this.buttonIcon);
                                                      }
                                                      addr362:
                                                      this.buttonIcon.includeInLayout = _loc2_ = false;
                                                      §§pop().visible = _loc2_;
                                                      if(_loc3_)
                                                      {
                                                         §§goto(addr368);
                                                      }
                                                      §§goto(addr409);
                                                      addr361:
                                                      addr360:
                                                      addr357:
                                                      addr359:
                                                   }
                                                   addr266:
                                                   §§pop().toolTip = §§pop();
                                                   if(_loc3_)
                                                   {
                                                      addr269:
                                                      §§push(this.buttonIcon);
                                                      if(_loc3_ || _loc2_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc3_)
                                                            {
                                                               §§goto(addr281);
                                                            }
                                                            §§goto(addr409);
                                                         }
                                                         §§goto(addr234);
                                                      }
                                                      addr300:
                                                      §§pop().briskDynaVo = _loc1_.smallPackIconGfx;
                                                      if(!(_loc4_ && _loc2_))
                                                      {
                                                         §§push(this.buttonIcon);
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§push(this.buttonIcon);
                                                            if(_loc3_ || _loc3_)
                                                            {
                                                               §§push(true);
                                                               if(_loc3_)
                                                               {
                                                                  §§push(§§pop());
                                                                  if(!(_loc4_ && _loc3_))
                                                                  {
                                                                     _loc2_ = §§pop();
                                                                     if(!_loc4_)
                                                                     {
                                                                        §§pop().includeInLayout = §§pop();
                                                                        if(!_loc4_)
                                                                        {
                                                                           §§push(_loc2_);
                                                                           if(_loc3_)
                                                                           {
                                                                              if(_loc3_)
                                                                              {
                                                                                 §§pop().visible = §§pop();
                                                                                 if(!_loc4_)
                                                                                 {
                                                                                    addr354:
                                                                                    §§goto(addr234);
                                                                                 }
                                                                              }
                                                                              §§goto(addr409);
                                                                           }
                                                                        }
                                                                     }
                                                                     §§goto(addr281);
                                                                  }
                                                                  §§goto(addr362);
                                                               }
                                                               §§goto(addr361);
                                                            }
                                                            §§goto(addr360);
                                                         }
                                                         else
                                                         {
                                                            §§goto(addr357);
                                                         }
                                                      }
                                                      §§goto(addr486);
                                                   }
                                                   §§goto(addr385);
                                                }
                                                §§goto(addr266);
                                                §§push(_loc1_.buttonTooltip);
                                             }
                                             §§push(this.buttonIcon);
                                             if(_loc3_ || _loc2_)
                                             {
                                                §§goto(addr300);
                                             }
                                             §§goto(addr281);
                                          }
                                          addr195:
                                          §§pop().visible = §§pop();
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§goto(addr203);
                                          }
                                          §§goto(addr291);
                                       }
                                       addr194:
                                       §§goto(addr195);
                                    }
                                    addr193:
                                    §§goto(addr194);
                                    §§push(_loc2_);
                                 }
                                 §§pop().includeInLayout = §§pop();
                                 §§goto(addr193);
                              }
                              addr191:
                              _loc2_ = §§pop();
                              §§goto(addr192);
                           }
                           addr190:
                           §§goto(addr191);
                           §§push(§§pop());
                        }
                        §§goto(addr190);
                        §§push(false);
                     }
                     if(this.priceLine)
                     {
                        if(!(_loc4_ && Boolean(this)))
                        {
                           §§goto(addr522);
                        }
                     }
                  }
                  §§goto(addr189);
                  §§push(this.packIconGfx);
               }
               §§push(this.mainText);
               if(!_loc4_)
               {
                  if(§§pop())
                  {
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        §§push(this.mainText);
                     }
                     §§goto(addr239);
                  }
                  addr70:
                  §§push(this.packGfx);
                  if(!_loc4_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           if(_loc1_.packGfx)
                           {
                              if(!(_loc4_ && _loc3_))
                              {
                                 §§push(this.packGfx);
                              }
                              §§goto(addr473);
                           }
                        }
                     }
                     addr94:
                     §§push(this.packIconGfx);
                     if(!(_loc4_ && _loc2_))
                     {
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              if(_loc1_.bigPackIconGfx)
                              {
                                 if(!(_loc4_ && _loc2_))
                                 {
                                    §§goto(addr116);
                                 }
                                 §§goto(addr269);
                              }
                              else
                              {
                                 §§push(this.packIconGfx);
                              }
                           }
                           §§goto(addr522);
                        }
                        §§goto(addr203);
                     }
                     §§goto(addr116);
                  }
                  §§pop().briskDynaVo = _loc1_.packGfx;
                  if(_loc3_)
                  {
                     §§goto(addr94);
                  }
                  §§goto(addr234);
               }
               §§pop().text = _loc1_.packDescription;
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§goto(addr70);
               }
               §§goto(addr354);
            }
            §§pop().text = _loc1_.packName;
            if(_loc3_)
            {
               §§goto(addr46);
            }
            §§goto(addr522);
         }
      }
      
      private function handleCashForActionVo() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CityTreasuryCashForActionVo = this._data.contentVo as CityTreasuryCashForActionVo;
         if(!(_loc2_ && _loc3_))
         {
            §§push(this.headerLabel);
            if(_loc3_ || _loc3_)
            {
               addr52:
               if(§§pop())
               {
                  addr66:
                  addr68:
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(this.headerLabel);
                  }
                  this.mainText.text = _loc1_.mainText;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     addr78:
                     §§push(this.packGfx);
                     if(!_loc2_)
                     {
                        if(§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr134:
                           this.purchaseButton.toolTip = _loc1_.buttonTooltip;
                           addr130:
                        }
                        addr102:
                        §§push(this.purchaseButton);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push(_loc1_.buttonLabel);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                              §§pop().label = §§pop();
                              if(_loc3_)
                              {
                                 §§goto(addr130);
                              }
                           }
                        }
                        §§goto(addr134);
                     }
                     addr92:
                     §§pop().briskDynaVo = _loc1_.packGfx;
                     if(_loc3_ || Boolean(this))
                     {
                        §§goto(addr102);
                     }
                     §§goto(addr134);
                  }
                  §§goto(addr92);
                  §§push(this.packGfx);
               }
               §§push(this.mainText);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                        §§goto(addr66);
                     }
                  }
                  §§goto(addr78);
               }
               §§goto(addr68);
            }
            §§pop().text = _loc1_.headerLabel;
            if(_loc3_)
            {
               §§goto(addr52);
            }
         }
      }
      
      private function handleInternalPackVo() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CityTreasuryInternalPackVo = this._data.contentVo as CityTreasuryInternalPackVo;
         if(!(_loc2_ && _loc2_))
         {
            if(this.packList)
            {
               if(_loc2_ && _loc3_)
               {
               }
               addr110:
               this.selectPack(this._currentSelectedPackIndex);
            }
            §§goto(addr114);
         }
         this.packList.removeEventListener(IndexChangeEvent.CHANGE,this.packListChanged);
         if(_loc3_ || Boolean(this))
         {
            this.packList.addEventListener(IndexChangeEvent.CHANGE,this.packListChanged);
            if(!(_loc2_ && _loc2_))
            {
               this.packList.dataProvider = _loc1_.packsAsListCollection;
               if(!(_loc2_ && _loc2_))
               {
                  if(this._currentSelectedPackIndex == -1)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        this._currentSelectedPackIndex = this._data.preSelectedPackIndex;
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr114:
               return;
            }
         }
         §§goto(addr110);
      }
      
      private function handleRealCurrencyPackVo() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CityTreasuryRealCurrencyPackVo = this._data.contentVo as CityTreasuryRealCurrencyPackVo;
         if(_loc3_ || _loc2_)
         {
            §§push(this.headerLabel);
            if(!_loc2_)
            {
               §§goto(addr47);
            }
            §§pop().text = _loc1_.headerLabel;
            if(_loc3_ || _loc2_)
            {
               addr47:
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§push(this.headerLabel);
                  }
               }
               §§push(this.listHeaderLabel);
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     addr120:
                     if(!_loc2_)
                     {
                        §§push(this.listHeaderLabel);
                     }
                     this.packList.addEventListener(IndexChangeEvent.CHANGE,this.packListChanged);
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        addr134:
                        this.packList.dataProvider = _loc1_.packsAsListCollection;
                        if(_loc3_ || _loc3_)
                        {
                           if(this._currentSelectedPackIndex == -1)
                           {
                              if(_loc3_)
                              {
                                 this._currentSelectedPackIndex = this._data.preSelectedPackIndex;
                                 if(_loc3_ || Boolean(this))
                                 {
                                 }
                                 §§goto(addr175);
                              }
                           }
                        }
                     }
                  }
                  addr61:
                  §§push(this.purchaseButton);
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(_loc1_.buttonLabel);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().label = §§pop();
                        if(!_loc2_)
                        {
                           §§push(this.purchaseButton);
                        }
                        §§goto(addr175);
                     }
                     addr93:
                     §§pop().toolTip = §§pop();
                     if(!_loc2_)
                     {
                        if(this.packList)
                        {
                           if(_loc2_ && Boolean(this))
                           {
                           }
                        }
                        §§goto(addr175);
                     }
                     this.packList.removeEventListener(IndexChangeEvent.CHANGE,this.packListChanged);
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        §§goto(addr120);
                     }
                     §§goto(addr134);
                  }
                  §§goto(addr93);
                  §§push(_loc1_.buttonTooltip);
               }
               §§pop().text = _loc1_.packListHeader;
               if(_loc3_)
               {
                  §§goto(addr61);
               }
               §§goto(addr175);
            }
         }
         this.selectPack(this._currentSelectedPackIndex);
         addr175:
      }
      
      private function handlePackListReady(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.packList.removeEventListener(FlexEvent.UPDATE_COMPLETE,this.handlePackListReady);
            if(_loc3_)
            {
            }
            §§goto(addr49);
         }
         if(this._data.contentVo is CityTreasuryInternalPackVo)
         {
            if(_loc3_ || _loc2_)
            {
               this.selectPack(this._currentSelectedPackIndex);
            }
         }
         addr49:
      }
      
      private function packListChanged(param1:IndexChangeEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            dispatchEvent(param1);
            if(_loc2_ && Boolean(param1))
            {
            }
            §§goto(addr30);
         }
         this.selectPack(param1.newIndex);
         addr30:
      }
      
      private function selectPack(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this.packList)
            {
               if(_loc3_)
               {
               }
               addr57:
               this._currentSelectedPackIndex = param1;
               if(_loc2_ || Boolean(param1))
               {
                  this.setRealCurrencyPackData();
                  if(_loc2_ || Boolean(this))
                  {
                     addr76:
                  }
               }
               this.packList.selectedIndex = param1;
               if(_loc2_)
               {
                  addr103:
                  this._currentSelectedPackIndex = param1;
                  if(!_loc3_)
                  {
                     this.setInternalPackData();
                  }
               }
            }
            §§goto(addr110);
         }
         §§push(this._data);
         if(!_loc3_)
         {
            §§push(§§pop().contentVo);
            if(!_loc3_)
            {
               §§push(§§pop() is CityTreasuryRealCurrencyPackVo);
               if(!(_loc3_ && _loc2_))
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        this.packList.selectedIndex = param1;
                        if(_loc2_)
                        {
                           §§goto(addr57);
                        }
                        §§goto(addr76);
                     }
                     §§goto(addr103);
                  }
                  else
                  {
                     §§push(this._data);
                  }
                  §§goto(addr110);
               }
               §§goto(addr89);
            }
            addr87:
            addr89:
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr57);
               }
               §§goto(addr103);
            }
            addr110:
            return;
            §§push(§§pop() is CityTreasuryInternalPackVo);
         }
         §§goto(addr87);
         §§push(§§pop().contentVo);
      }
      
      private function setInternalPackData() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:CityTreasuryInternalPackItemVo = null;
         if(_loc4_ || _loc2_)
         {
            §§push(this._data);
            if(!(_loc3_ && Boolean(this)))
            {
               addr57:
               §§push(§§pop().skinStyle == TYPE_INTERNAL_PACK);
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc4_)
                        {
                        }
                        addr58:
                        §§push(this._data);
                     }
                  }
               }
               if(§§pop())
               {
                  §§goto(addr58);
               }
               §§goto(addr427);
            }
            _loc1_ = (§§pop().contentVo as CityTreasuryInternalPackVo).packsAsListCollection.source[this._currentSelectedPackIndex];
            if(!(_loc3_ && Boolean(this)))
            {
               if(_loc1_)
               {
                  if(!_loc3_)
                  {
                     §§push(this.packGfx);
                     if(!(_loc3_ && _loc3_))
                     {
                        addr100:
                        if(§§pop())
                        {
                           addr228:
                           addr230:
                           if(!_loc3_)
                           {
                              §§push(this.packGfx);
                           }
                           this.headerLabel.text = _loc1_.packName;
                           if(!_loc3_)
                           {
                              addr235:
                              §§push(this.listHeaderLabel);
                              if(!(_loc3_ && _loc3_))
                              {
                                 if(§§pop())
                                 {
                                    addr320:
                                    if(_loc4_ || _loc3_)
                                    {
                                       if(this._data.contentVo is CityTreasuryInternalPackVo)
                                       {
                                          if(!_loc3_)
                                          {
                                             §§push(this.listHeaderLabel);
                                          }
                                       }
                                    }
                                    §§push(this.plusIcon);
                                    if(_loc4_)
                                    {
                                       addr406:
                                       if(§§pop())
                                       {
                                          addr422:
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(this.plusIcon);
                                             if(_loc3_ && _loc2_)
                                             {
                                             }
                                             addr357:
                                             if(§§pop().visible)
                                             {
                                                if(!(_loc3_ && _loc3_))
                                                {
                                                   addr366:
                                                   §§push(this.purchaseButton);
                                                   if(!_loc3_)
                                                   {
                                                      §§push(_loc1_.buttonNotAffordableTooltip);
                                                      if(_loc4_ || Boolean(_loc1_))
                                                      {
                                                         §§pop().toolTip = §§pop();
                                                         if(_loc4_)
                                                         {
                                                            addr382:
                                                         }
                                                      }
                                                      else
                                                      {
                                                         addr396:
                                                         §§pop().toolTip = §§pop();
                                                         if(_loc4_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   addr424:
                                                   §§pop().priceToConfirm = _loc1_.price;
                                                }
                                             }
                                             else
                                             {
                                                §§push(this.purchaseButton);
                                                if(!_loc3_)
                                                {
                                                   §§push(_loc1_.buttonAffordableTooltip);
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                      §§goto(addr396);
                                                   }
                                                   addr419:
                                                   §§pop().label = §§pop();
                                                   if(_loc4_)
                                                   {
                                                   }
                                                }
                                             }
                                             addr415:
                                             §§goto(addr419);
                                             §§push(LocaUtils.getString("rcl.booklayer.goodrebuy","rcl.booklayer.goodrebuy.button.text.capital"));
                                          }
                                          §§goto(addr424);
                                          §§push(this.purchaseButton);
                                       }
                                       §§push(this.purchaseButton);
                                       if(_loc4_ || _loc3_)
                                       {
                                          §§goto(addr415);
                                       }
                                       §§goto(addr424);
                                    }
                                    §§pop().visible = _loc1_.price > this._data.currentRCStock;
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       addr355:
                                       §§goto(addr357);
                                       §§push(this.plusIcon);
                                    }
                                    §§goto(addr406);
                                 }
                                 addr276:
                                 §§push(this.mainText);
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_ && _loc3_)
                                       {
                                       }
                                       §§goto(addr355);
                                    }
                                    addr300:
                                    §§push(this.priceLabel);
                                    if(!_loc3_)
                                    {
                                       if(§§pop())
                                       {
                                          if(_loc4_ || _loc3_)
                                          {
                                             addr312:
                                             §§push(this.priceLabel);
                                          }
                                       }
                                       §§goto(addr320);
                                    }
                                    §§pop().text = _loc1_.price.toString();
                                    if(_loc4_)
                                    {
                                       §§goto(addr320);
                                    }
                                    §§goto(addr406);
                                 }
                                 §§pop().text = _loc1_.packDescriptionText;
                                 if(_loc4_)
                                 {
                                    §§goto(addr300);
                                 }
                                 §§goto(addr422);
                              }
                              §§pop().text = (this._data.contentVo as CityTreasuryInternalPackVo).packListHeader;
                              if(_loc4_ || Boolean(this))
                              {
                                 §§goto(addr276);
                              }
                           }
                           §§goto(addr276);
                           §§push(this.mainText);
                        }
                        §§push(this.packIconGfx);
                        if(!_loc3_)
                        {
                           if(§§pop())
                           {
                              if(_loc4_ || Boolean(this))
                              {
                              }
                              §§goto(addr366);
                           }
                           addr221:
                           §§push(this.headerLabel);
                           if(_loc4_)
                           {
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    §§goto(addr228);
                                 }
                                 §§goto(addr312);
                              }
                              §§goto(addr235);
                           }
                           §§goto(addr230);
                        }
                        §§pop().briskDynaVo = _loc1_.bigPackIconGfx;
                        if(_loc4_)
                        {
                           addr131:
                           §§push(this.packIconGfx);
                           if(!(_loc3_ && _loc3_))
                           {
                              addr140:
                              §§push(this.packIconGfx);
                              if(_loc4_)
                              {
                                 §§push(true);
                                 if(_loc4_)
                                 {
                                    addr210:
                                    §§push(§§pop());
                                    if(!(_loc3_ && _loc2_))
                                    {
                                       var _loc2_:* = §§pop();
                                       if(!(_loc3_ && Boolean(_loc1_)))
                                       {
                                          §§pop().includeInLayout = §§pop();
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§push(_loc2_);
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                if(!(_loc3_ && _loc2_))
                                                {
                                                   §§pop().visible = §§pop();
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                      §§goto(addr221);
                                                   }
                                                   §§goto(addr235);
                                                }
                                             }
                                             addr213:
                                             §§pop().visible = §§pop();
                                             if(_loc4_ || _loc3_)
                                             {
                                                §§goto(addr221);
                                             }
                                          }
                                          addr212:
                                          §§goto(addr213);
                                       }
                                       addr211:
                                       §§goto(addr212);
                                       §§push(_loc2_);
                                    }
                                    §§pop().includeInLayout = §§pop();
                                    §§goto(addr211);
                                 }
                                 addr202:
                                 _loc2_ = §§pop();
                                 §§goto(addr210);
                              }
                              addr201:
                              §§goto(addr202);
                              §§push(§§pop());
                           }
                           else
                           {
                              addr198:
                              §§push(this.packIconGfx);
                           }
                           §§goto(addr201);
                           §§push(false);
                        }
                        §§goto(addr382);
                     }
                     §§pop().briskDynaVo = _loc1_.bigPackGfx;
                     if(!_loc3_)
                     {
                        §§goto(addr100);
                     }
                     §§goto(addr131);
                  }
               }
               addr427:
               return;
            }
            if(_loc1_.bigPackIconGfx)
            {
               if(_loc4_)
               {
                  §§push(this.packIconGfx);
                  if(_loc4_ || _loc2_)
                  {
                     §§goto(addr100);
                  }
                  §§goto(addr140);
               }
               §§goto(addr228);
            }
            else
            {
               §§push(this.packIconGfx);
            }
            §§goto(addr198);
         }
         §§push(this._currentSelectedPackIndex == -1);
         if(_loc4_)
         {
            §§push(!§§pop());
         }
         §§goto(addr57);
      }
      
      private function setRealCurrencyPackData() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:CityTreasuryRealCurrencyPackItemVo = null;
         if(_loc4_)
         {
            §§push(this._data);
            if(_loc4_)
            {
               §§push(§§pop().skinStyle == TYPE_REAL_CURRENCY);
               if(_loc4_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ || _loc3_)
                     {
                        §§pop();
                        if(!_loc3_)
                        {
                           §§push(this._currentSelectedPackIndex == -1);
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     §§push(!§§pop());
                  }
               }
               if(!§§pop())
               {
               }
               §§goto(addr496);
            }
            addr50:
            _loc1_ = (§§pop().contentVo as CityTreasuryRealCurrencyPackVo).packsAsListCollection.source[this._currentSelectedPackIndex];
            if(_loc4_ || Boolean(this))
            {
               if(_loc1_)
               {
                  if(!_loc3_)
                  {
                     §§push(this.packGfx);
                     if(!_loc3_)
                     {
                        if(§§pop())
                        {
                           addr204:
                           addr190:
                           if(_loc4_)
                           {
                              §§push(this.packGfx);
                           }
                           §§push(this.headerLabel);
                           if(!(_loc3_ && Boolean(this)))
                           {
                              if(§§pop())
                              {
                                 addr464:
                                 if(!_loc3_)
                                 {
                                    §§push(this.headerLabel);
                                 }
                                 var _loc2_:*;
                                 this.priceLine.includeInLayout = _loc2_ = false;
                                 this.priceLine.visible = _loc2_;
                                 if(_loc4_ || _loc2_)
                                 {
                                    addr489:
                                    this.purchaseButton.label = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.button.text.capital");
                                 }
                              }
                              addr223:
                              §§push(this.mainText);
                              if(!_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    addr440:
                                    if(!_loc3_)
                                    {
                                       addr230:
                                       §§push(this.mainText);
                                    }
                                    §§goto(addr489);
                                 }
                                 addr249:
                                 §§push(this.priceLabel);
                                 if(_loc4_)
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                       }
                                       §§goto(addr489);
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       addr351:
                                       §§push(this.oldPriceLabel);
                                       if(_loc4_)
                                       {
                                          addr355:
                                          §§pop().text = this.priceLabel.text;
                                          if(!_loc3_)
                                          {
                                             addr448:
                                             addr447:
                                             addr445:
                                             addr446:
                                             addr361:
                                             §§push(this.oldPriceLabel);
                                             if(_loc3_)
                                             {
                                                addr443:
                                                §§push(this.oldPriceLabel);
                                             }
                                             §§pop().includeInLayout = _loc2_ = false;
                                             addr451:
                                             §§pop().visible = _loc2_;
                                             if(!(_loc3_ && _loc2_))
                                             {
                                                addr459:
                                                if(this.priceLine)
                                                {
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr464);
                                                   }
                                                }
                                             }
                                          }
                                          addr417:
                                          if(this.priceLine)
                                          {
                                             if(!(_loc3_ && Boolean(_loc1_)))
                                             {
                                                addr427:
                                                this.priceLine.visible = this.priceLine.includeInLayout = true;
                                                if(!_loc4_)
                                                {
                                                   §§goto(addr459);
                                                }
                                             }
                                             §§goto(addr464);
                                          }
                                       }
                                       §§push(this.oldPriceLabel);
                                       if(_loc4_)
                                       {
                                          §§push(true);
                                          if(_loc4_)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                _loc2_ = §§pop();
                                                if(!_loc3_)
                                                {
                                                   §§pop().includeInLayout = §§pop();
                                                   if(!(_loc3_ && _loc3_))
                                                   {
                                                      §§push(_loc2_);
                                                      if(_loc4_ || Boolean(_loc1_))
                                                      {
                                                         if(!_loc3_)
                                                         {
                                                            §§pop().visible = §§pop();
                                                            if(!_loc3_)
                                                            {
                                                               addr409:
                                                               this.priceLabel.text = _loc1_.discountPriceLabel;
                                                               addr407:
                                                               if(!(_loc3_ && Boolean(_loc1_)))
                                                               {
                                                                  §§goto(addr417);
                                                               }
                                                            }
                                                            §§goto(addr427);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr451);
                                             }
                                             §§goto(addr448);
                                          }
                                          §§goto(addr447);
                                       }
                                       else
                                       {
                                          §§goto(addr445);
                                       }
                                    }
                                    §§goto(addr489);
                                 }
                                 §§goto(addr440);
                              }
                              §§pop().text = _loc1_.mainText;
                              if(_loc4_ || _loc2_)
                              {
                                 §§goto(addr249);
                              }
                              §§push(this.priceLabel);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§goto(addr249);
                              }
                              §§goto(addr407);
                           }
                           §§pop().text = _loc1_.packName;
                           if(!_loc3_)
                           {
                              §§goto(addr223);
                           }
                           §§goto(addr361);
                        }
                        addr90:
                        §§push(this.packIconGfx);
                        if(_loc4_ || _loc3_)
                        {
                           if(§§pop())
                           {
                              if(!(_loc3_ && _loc2_))
                              {
                                 if(_loc1_.bigPackIconGfx)
                                 {
                                    if(_loc4_)
                                    {
                                       §§push(this.packIconGfx);
                                       if(!(_loc3_ && Boolean(this)))
                                       {
                                          §§pop().briskDynaVo = _loc1_.bigPackIconGfx;
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(this.packIconGfx);
                                             if(_loc4_)
                                             {
                                             }
                                             addr198:
                                             §§pop().includeInLayout = _loc2_ = false;
                                             addr201:
                                             §§pop().visible = _loc2_;
                                             addr200:
                                             addr199:
                                             if(_loc4_)
                                             {
                                             }
                                             addr267:
                                             §§push(this.priceLabel);
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§pop().visible = this.priceLabel.includeInLayout = true;
                                                if(_loc4_ || Boolean(this))
                                                {
                                                }
                                                addr316:
                                                §§push(_loc1_.hasDiscount);
                                                if(_loc4_ || Boolean(_loc1_))
                                                {
                                                   §§push(§§pop());
                                                }
                                                if(§§pop())
                                                {
                                                   if(!(_loc3_ && Boolean(this)))
                                                   {
                                                      §§goto(addr223);
                                                   }
                                                   §§goto(addr407);
                                                }
                                                else
                                                {
                                                   §§push(this.oldPriceLabel);
                                                }
                                                §§goto(addr443);
                                             }
                                             §§goto(addr249);
                                             addr195:
                                             addr197:
                                             addr196:
                                          }
                                          §§goto(addr440);
                                       }
                                    }
                                    §§goto(addr417);
                                 }
                                 else
                                 {
                                    §§push(this.packIconGfx);
                                 }
                                 §§goto(addr195);
                                 §§push(this.packIconGfx);
                              }
                              §§goto(addr230);
                           }
                           §§goto(addr204);
                        }
                        §§push(this.packIconGfx);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(true);
                           if(!(_loc3_ && _loc2_))
                           {
                              §§push(§§pop());
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 _loc2_ = §§pop();
                                 if(_loc4_ || _loc2_)
                                 {
                                    §§pop().includeInLayout = §§pop();
                                    if(_loc4_)
                                    {
                                       §§push(_loc2_);
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          if(!(_loc3_ && Boolean(this)))
                                          {
                                             §§pop().visible = §§pop();
                                             if(_loc4_)
                                             {
                                                §§goto(addr190);
                                             }
                                             §§goto(addr230);
                                          }
                                          §§goto(addr267);
                                       }
                                       §§goto(addr201);
                                    }
                                    §§goto(addr200);
                                 }
                                 §§goto(addr199);
                              }
                              §§goto(addr198);
                           }
                           §§goto(addr197);
                        }
                        else
                        {
                           §§goto(addr198);
                        }
                     }
                     §§pop().briskDynaVo = _loc1_.bigPackGfx;
                     if(_loc4_ || _loc2_)
                     {
                        §§goto(addr90);
                     }
                     §§goto(addr351);
                  }
                  §§push(this.priceLabel);
                  if(_loc4_)
                  {
                     §§push(_loc1_.priceLabel);
                     if(!_loc3_)
                     {
                        §§pop().text = §§pop();
                        if(!_loc3_)
                        {
                           §§goto(addr198);
                        }
                        §§goto(addr459);
                     }
                  }
                  §§goto(addr409);
               }
               addr496:
               return;
            }
            §§push(this.oldPriceLabel);
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(_loc1_)))
                     {
                        §§pop();
                        if(_loc4_)
                        {
                           §§goto(addr316);
                        }
                        §§goto(addr223);
                     }
                  }
               }
               §§goto(addr316);
            }
            §§goto(addr355);
         }
         §§goto(addr50);
         §§push(this._data);
      }
      
      private function handlePurchaseButtonClick(param1:MouseEvent) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc2_:CityTreasuryInternalPackItemVo = null;
         var _loc3_:ItemPurchaseEvent = null;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc5_:CityTreasuryInternalPackItemVo = null;
         if(_loc6_)
         {
            §§push(this._data);
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(§§pop().contentVo);
               if(_loc6_)
               {
                  §§push(§§pop() is CityTreasuryInternalPackVo);
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(param1))
                        {
                           §§pop();
                           if(_loc6_ || Boolean(param1))
                           {
                              §§push(this._data);
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 §§push(§§pop().contentVo);
                                 if(_loc6_ || Boolean(param1))
                                 {
                                    §§push(§§pop() is CityTreasuryRealCurrencyPackVo);
                                    if(_loc6_)
                                    {
                                       §§push(!§§pop());
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr313);
                                    }
                                    addr211:
                                    if(§§pop())
                                    {
                                       if(_loc6_)
                                       {
                                          _loc4_ = null;
                                          if(_loc6_ || Boolean(_loc3_))
                                          {
                                             if(this._currentSelectedPackIndex != -1)
                                             {
                                                if(_loc6_)
                                                {
                                                   _loc5_ = (this._data.contentVo as CityTreasuryRealCurrencyPackVo).packsAsListCollection.source[this._currentSelectedPackIndex];
                                                   _loc4_ = _loc5_.paymentPack;
                                                }
                                             }
                                             dispatchEvent(new CityTreasuryEvent(CityTreasuryEvent.TREASURY_BUTTON_CLICKED,true,true,this._data.skinStyle,_loc4_));
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr316);
                                       }
                                    }
                                    else
                                    {
                                       addr310:
                                       §§push(this._data);
                                       if(_loc6_ || Boolean(_loc2_))
                                       {
                                          addr268:
                                          §§push(§§pop().contentVo);
                                          if(_loc6_)
                                          {
                                          }
                                          addr311:
                                          addr313:
                                          if(§§pop())
                                          {
                                             if(!_loc7_)
                                             {
                                                dispatchEvent(new CityTreasuryEvent(CityTreasuryEvent.TREASURY_BUTTON_CLICKED,true,true,this._data.skinStyle,(this._data.contentVo as CityTreasuryRentCollectorVo).pack));
                                                addr316:
                                                if(_loc7_ && Boolean(param1))
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             dispatchEvent(new CityTreasuryEvent(CityTreasuryEvent.TREASURY_BUTTON_CLICKED,true,true,this._data.skinStyle));
                                          }
                                          return;
                                          §§push(§§pop() is CityTreasuryRentCollectorVo);
                                       }
                                       §§goto(addr311);
                                       §§push(§§pop().contentVo);
                                    }
                                    §§goto(addr313);
                                 }
                                 addr271:
                                 §§push(§§pop() is CityTreasuryExternalPackVo);
                                 if(_loc6_ || Boolean(this))
                                 {
                                    addr280:
                                    if(§§pop())
                                    {
                                       if(_loc7_)
                                       {
                                       }
                                       §§goto(addr316);
                                    }
                                    else
                                    {
                                       §§goto(addr310);
                                       §§push(this._data);
                                    }
                                 }
                                 §§goto(addr313);
                              }
                              addr102:
                              §§push(§§pop().contentVo);
                              if(!_loc6_)
                              {
                                 §§goto(addr271);
                              }
                              §§goto(addr313);
                           }
                           addr307:
                           §§goto(addr313);
                        }
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        if(this._currentSelectedPackIndex != -1)
                        {
                           if(_loc6_)
                           {
                              §§push(this._data);
                              if(_loc6_)
                              {
                                 §§goto(addr102);
                              }
                              §§goto(addr311);
                           }
                           §§goto(addr316);
                        }
                        addr194:
                        §§goto(addr313);
                     }
                  }
                  else
                  {
                     §§push(this._data);
                     if(_loc6_)
                     {
                     }
                  }
                  §§goto(addr268);
               }
               _loc2_ = (§§pop() as CityTreasuryInternalPackVo).packsAsListCollection.source[this._currentSelectedPackIndex];
               if(_loc6_ || Boolean(_loc2_))
               {
                  if(_loc2_)
                  {
                     if(_loc7_)
                     {
                     }
                  }
                  §§goto(addr194);
               }
               if(this._data.currentRCStock >= _loc2_.price)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     this.purchaseButton.enabled = false;
                     if(_loc7_ && Boolean(this))
                     {
                     }
                  }
                  _loc3_ = new ItemPurchaseEvent(ItemPurchaseEvent.PURCHASE_ITEM_PACK,true);
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     _loc3_.itemPack = _loc2_.paymentPack;
                     if(_loc7_)
                     {
                     }
                     addr185:
                  }
                  _loc3_.dropContainer = this.packGfx;
                  if(!_loc7_)
                  {
                     dispatchEvent(_loc3_);
                  }
                  §§goto(addr185);
               }
               else
               {
                  dispatchEvent(new CityTreasuryEvent(CityTreasuryEvent.USER_CANT_AFFORD,true,true));
               }
               §§goto(addr194);
            }
            §§push(§§pop().contentVo);
            if(_loc6_ || Boolean(_loc2_))
            {
               §§push(§§pop() is CityTreasuryRealCurrencyPackVo);
               if(_loc6_)
               {
                  §§goto(addr211);
               }
               §§goto(addr280);
            }
            §§goto(addr271);
         }
         dispatchEvent(new CityTreasuryEvent(CityTreasuryEvent.TREASURY_BUTTON_CLICKED,true,true,this._data.skinStyle,(this._data.contentVo as CityTreasuryExternalPackVo).pack));
         if(_loc6_ || Boolean(_loc2_))
         {
            §§goto(addr307);
         }
         else
         {
            §§goto(addr316);
         }
      }
      
      public function set data(param1:CityTreasuryCategoryVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!RandomUtilities.isEqual(this._data,param1))
            {
               if(_loc2_ || Boolean(this))
               {
                  this._data = param1;
                  if(_loc3_)
                  {
                  }
               }
               this._isDirty = true;
               if(_loc2_)
               {
                  this._currentSelectedPackIndex = -1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr66:
                  invalidateProperties();
               }
            }
            §§goto(addr68);
         }
         this.determineSkin();
         if(_loc2_)
         {
            §§goto(addr66);
         }
         addr68:
      }
      
      private function determineSkin() : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(!this._data)
            {
            }
            §§goto(addr212);
         }
         var _loc1_:* = this._data.skinStyle;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§push(TYPE_INTERNAL_PACK);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(_loc1_);
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  if(§§pop() === §§pop())
                  {
                     if(!_loc3_)
                     {
                        §§push(0);
                        if(_loc3_)
                        {
                           addr163:
                        }
                     }
                  }
                  else
                  {
                     §§push(TYPE_REAL_CURRENCY);
                     if(_loc2_)
                     {
                     }
                     addr149:
                     §§push(_loc1_);
                     if(_loc3_)
                     {
                     }
                     addr175:
                     if(§§pop() === §§pop())
                     {
                        if(_loc3_)
                        {
                        }
                     }
                     else
                     {
                        addr196:
                        if(TYPE_RENTCOLLECTOR !== _loc1_)
                        {
                           §§push(6);
                        }
                     }
                     §§push(5);
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr210);
               }
               addr152:
               if(§§pop() === §§pop())
               {
                  if(_loc2_ || _loc3_)
                  {
                     addr160:
                     §§push(3);
                     if(!_loc3_)
                     {
                        §§goto(addr163);
                     }
                     else
                     {
                        addr193:
                     }
                  }
               }
               else
               {
                  §§push(TYPE_CASH_FOR_ACTION);
                  if(_loc2_ || _loc3_)
                  {
                     §§push(_loc1_);
                     if(!_loc3_)
                     {
                        §§goto(addr175);
                     }
                  }
                  §§goto(addr196);
               }
               §§goto(addr210);
            }
            §§push(_loc1_);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() === §§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(1);
                     if(!_loc2_)
                     {
                        addr145:
                     }
                  }
                  else
                  {
                     §§goto(addr160);
                  }
               }
               else
               {
                  §§push(TYPE_EXTERNAL_PACK);
                  if(!_loc3_)
                  {
                     §§push(_loc1_);
                     if(_loc2_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc2_)
                           {
                              §§push(2);
                              if(_loc2_ || _loc3_)
                              {
                                 §§goto(addr145);
                              }
                              else
                              {
                                 §§goto(addr193);
                              }
                           }
                        }
                        else
                        {
                           §§push(TYPE_BONUS_CODE);
                           if(_loc2_)
                           {
                           }
                           §§goto(addr196);
                        }
                     }
                  }
                  §§goto(addr149);
               }
               §§goto(addr210);
            }
            §§goto(addr152);
         }
         §§push(4);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr193);
         }
         addr210:
         switch(§§pop())
         {
            case 0:
               setStyle("skinClass",CityTreasuryInternalPackSkin);
               if(_loc3_)
               {
               }
               break;
            case 1:
               setStyle("skinClass",CityTreasuryRealCurrencySkin);
               if(!_loc3_)
               {
                  break;
               }
               addr50:
               break;
            case 2:
               setStyle("skinClass",CityTreasuryExternalPackSkin);
               if(_loc2_)
               {
                  break;
               }
               addr58:
               break;
            case 3:
               setStyle("skinClass",CityTreasuryBonusCodeSkin);
               if(_loc2_)
               {
                  §§goto(addr50);
               }
               else
               {
                  §§goto(addr58);
               }
            case 4:
               setStyle("skinClass",CityTreasuryCashForActionSkin);
               if(_loc3_)
               {
                  addr66:
                  break;
               }
               §§goto(addr58);
               break;
            case 5:
               setStyle("skinClass",CityTreasuryRentCollectorSkin);
               if(_loc2_)
               {
                  §§goto(addr66);
               }
         }
         addr212:
      }
   }
}

