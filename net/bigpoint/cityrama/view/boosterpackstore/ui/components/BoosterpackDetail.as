package net.bigpoint.cityrama.view.boosterpackstore.ui.components
{
   import flash.accessibility.*;
   import flash.debugger.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   import mx.binding.*;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.filters.*;
   import mx.styles.*;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.BriskMCDynaLib;
   import net.bigpoint.cityrama.view.common.components.DynamicImageButton;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   
   public class BoosterpackDetail extends Group
   {
      public static const SCROLL_LEFT:String = "SCROLL_LEFT";
      
      public static const SCROLL_RIGHT:String = "SCROLL_RIGHT";
      
      public static const BUY_BOOSTER_GOOD:String = "BUY_BOOSTER_GOOD";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || BoosterpackDetail)
      {
         SCROLL_LEFT = "SCROLL_LEFT";
         if(_loc1_ || _loc2_)
         {
            SCROLL_RIGHT = "SCROLL_RIGHT";
            if(_loc1_)
            {
            }
            §§goto(addr59);
         }
         BUY_BOOSTER_GOOD = "BUY_BOOSTER_GOOD";
         if(!(_loc2_ && BoosterpackDetail))
         {
            §§goto(addr59);
         }
      }
      
      public static const OPEN_TREASURY:String = "OPEN_TREASURY";
      
      addr59:
      
      public static const BUY_BOOSTER_RC:String = "BUY_BOOSTER_RC";
      
      if(_loc1_)
      {
      }
      
      private var _1893627029backgroundGfx:BriskImageDynaLib;
      
      private var _523126938boosterPackGeneralContent:BriskImageDynaLib;
      
      private var _779621070boosterpackImage:BriskImageDynaLib;
      
      private var _777207093boosterpackLabel:LocaLabel;
      
      private var _2116806775boosterpackSpecialContent:BriskImageDynaLib;
      
      private var _1950300443goodBuyButton:MultistateButton;
      
      private var _1806488446normalContentLabel:LocaLabel;
      
      private var _2121281877pricingBg:BriskImageDynaLib;
      
      private var _1756850759rCBuyButton:MultistateButton;
      
      private var _66047092scrollLeft:DynamicImageButton;
      
      private var _2053120847scrollRight:DynamicImageButton;
      
      private var _1151040172specialContentLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean = false;
      
      private var _autoStartAnim:Boolean = false;
      
      private var _data:BoosterpackVo;
      
      public function BoosterpackDetail()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         mx_internal::_document = this;
         if(_loc2_)
         {
            this.mxmlContent = [this._BoosterpackDetail_HGroup1_c()];
         }
         addr41:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:BoosterpackVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._data = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     this._isDirty = true;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr70);
         }
         invalidateProperties();
         addr70:
      }
      
      override protected function commitProperties() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = null;
         if(!(_loc4_ && _loc3_))
         {
            super.commitProperties();
            if(_loc5_ || Boolean(_loc1_))
            {
               §§push(this._isDirty);
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  if(§§pop())
                  {
                     if(!(_loc4_ && _loc3_))
                     {
                        this._isDirty = false;
                        if(_loc5_ || Boolean(this))
                        {
                           §§push(this.boosterpackImage);
                           §§push("large_");
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              §§push(§§pop() + this._data.gfxId);
                           }
                           §§pop().dynaBmpSourceName = §§pop();
                           if(_loc4_ && _loc3_)
                           {
                           }
                           addr320:
                           this.scrollRight.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowRight");
                           if(_loc5_)
                           {
                              addr380:
                              §§push(this.goodBuyButton);
                              if(!_loc4_)
                              {
                                 §§pop().enabled = this._data.userCanAffordGoodPrice;
                                 addr378:
                                 if(_loc5_ || _loc3_)
                                 {
                                    addr423:
                                    §§push(this._data);
                                    if(_loc5_ || _loc3_)
                                    {
                                       addr355:
                                       if(§§pop().defaultCostConfig.goodConfig)
                                       {
                                          if(_loc4_)
                                          {
                                          }
                                          addr449:
                                          §§push(this.rCBuyButton);
                                          if(!_loc4_)
                                          {
                                             addr453:
                                             §§push(LocaUtils.getThousendSeperatedNumber(this._data.realCurrencyCostAmount));
                                             if(_loc5_)
                                             {
                                                §§pop().label = §§pop();
                                                addr515:
                                                if(_loc5_ || _loc3_)
                                                {
                                                   §§push(this.rCBuyButton);
                                                   if(_loc5_ || Boolean(_loc1_))
                                                   {
                                                   }
                                                   addr539:
                                                   §§push(LocaUtils.getString("rcl.tooltips.boosterpackstore","rcl.tooltips.boosterpackstore.buyButton.amountType",[this.rCBuyButton.label,_loc2_]));
                                                }
                                                §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.realcurrency"));
                                                if(!_loc4_)
                                                {
                                                   addr528:
                                                   §§push(§§pop());
                                                }
                                                _loc2_ = §§pop();
                                                if(!(_loc4_ && Boolean(_loc2_)))
                                                {
                                                   addr537:
                                                   §§goto(addr539);
                                                   §§push(this.rCBuyButton);
                                                }
                                             }
                                             §§pop().toolTip = §§pop();
                                          }
                                          addr477:
                                          §§push(this._data);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             addr486:
                                             §§push(§§pop().userCanAffordRCPrice);
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                §§push(!§§pop());
                                                if(!_loc4_)
                                                {
                                                   addr497:
                                                   §§pop().showPlus = §§pop();
                                                   if(_loc5_)
                                                   {
                                                      addr500:
                                                      §§push(this.rCBuyButton);
                                                      if(_loc5_ || Boolean(_loc1_))
                                                      {
                                                         §§push(this._data);
                                                      }
                                                      §§goto(addr539);
                                                   }
                                                   §§goto(addr537);
                                                }
                                             }
                                             addr512:
                                             §§pop().showSparkle = §§pop();
                                             if(!_loc4_)
                                             {
                                                §§goto(addr515);
                                             }
                                          }
                                          §§goto(addr512);
                                          §§push(§§pop().userCanAffordRCPrice);
                                       }
                                    }
                                    §§push(§§pop().hasRealCurrencyPrice());
                                 }
                                 §§push(this.goodBuyButton);
                              }
                              §§pop().toolTip = LocaUtils.getString("rcl.tooltips.boosterpackstore","rcl.tooltips.boosterpackstore.buyButton.amountType",[this.goodBuyButton.label,_loc1_]);
                              if(_loc4_)
                              {
                              }
                           }
                           §§push(LocaUtils);
                           §§push("rcl.goods.goodname");
                           §§push("rcl.goods.goodname.");
                           if(_loc5_)
                           {
                              §§push(§§pop() + this._data.defaultCostConfig.goodConfig.gfxId);
                           }
                           §§push(§§pop().getString(§§pop(),§§pop()));
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 _loc1_ = §§pop();
                                 if(_loc5_)
                                 {
                                    §§goto(addr378);
                                 }
                                 addr421:
                                 §§goto(addr423);
                                 §§push(this._data);
                              }
                              §§goto(addr528);
                           }
                           §§goto(addr515);
                        }
                        addr427:
                        §§push(this.rCBuyButton);
                        if(_loc5_)
                        {
                           §§push(this._data);
                           if(_loc5_ || Boolean(_loc2_))
                           {
                              §§pop().priceToConfirm = §§pop().realCurrencyCostAmount;
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§goto(addr449);
                              }
                              §§goto(addr500);
                           }
                           §§goto(addr486);
                        }
                        §§goto(addr477);
                     }
                     addr110:
                     §§push(this.boosterpackLabel);
                     §§push(LocaUtils);
                     §§push("rcl.goods.goodname");
                     §§push("rcl.goods.goodname.");
                     if(_loc5_ || _loc3_)
                     {
                        §§push(§§pop() + this._data.locaId);
                     }
                     §§pop().text = §§pop().getString(§§pop(),§§pop());
                     if(!_loc4_)
                     {
                        §§push(this.normalContentLabel);
                        §§push(LocaUtils);
                        §§push("rcl.booklayer.boosterpackStore");
                        §§push("rcl.booklayer.boosterpackStore.contentLabel.");
                        if(!_loc4_)
                        {
                           §§push(§§pop() + this._data.locaId);
                        }
                        §§pop().text = §§pop().getString(§§pop(),§§pop());
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           §§push(this.specialContentLabel);
                           §§push(LocaUtils);
                           §§push("rcl.booklayer.boosterpackStore");
                           §§push("rcl.booklayer.boosterpackStore.specialContentLabel.");
                           if(_loc5_ || _loc3_)
                           {
                              §§push(§§pop() + this._data.locaId);
                           }
                           §§pop().text = §§pop().getString(§§pop(),§§pop());
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(this.goodBuyButton);
                              if(!_loc4_)
                              {
                                 §§push(LocaUtils.getThousendSeperatedNumber(this._data.defaultCostAmount));
                                 if(_loc5_)
                                 {
                                    §§pop().label = §§pop();
                                    if(_loc5_ || _loc3_)
                                    {
                                       §§push(this._data);
                                       if(_loc5_ || Boolean(_loc1_))
                                       {
                                          §§push(§§pop().defaultCostConfig);
                                          if(!(_loc4_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop().goodConfig);
                                             if(!_loc4_)
                                             {
                                                if(§§pop())
                                                {
                                                   if(!(_loc4_ && _loc3_))
                                                   {
                                                      §§push(this.goodBuyButton);
                                                      if(_loc5_)
                                                      {
                                                         §§push("gui_popups_boosterpackBook");
                                                         if(!(_loc4_ && Boolean(_loc1_)))
                                                         {
                                                            §§pop().libNameRight = §§pop();
                                                            if(!(_loc4_ && Boolean(_loc1_)))
                                                            {
                                                               §§push(this.goodBuyButton);
                                                               if(_loc4_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         addr276:
                                                         §§pop().imageNameRight = §§pop();
                                                         if(_loc5_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr380);
                                                   }
                                                }
                                             }
                                          }
                                          §§goto(addr355);
                                       }
                                       §§goto(addr423);
                                    }
                                    addr281:
                                    §§push(this.backgroundGfx);
                                    §§push(this.boosterpackImage);
                                    §§push(LocaUtils);
                                    §§push("rcl.goods.goodname");
                                    §§push("rcl.goods.goodname.");
                                    if(_loc5_ || _loc3_)
                                    {
                                       §§push(§§pop() + this._data.locaId);
                                    }
                                    var _loc3_:*;
                                    §§pop().toolTip = _loc3_ = §§pop().getString(§§pop(),§§pop());
                                    §§pop().toolTip = _loc3_;
                                    if(_loc5_)
                                    {
                                       addr306:
                                       this.scrollLeft.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.arrowLeft");
                                       if(_loc5_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr320);
                                       }
                                    }
                                    §§goto(addr320);
                                 }
                                 §§goto(addr380);
                              }
                              §§push("icon_");
                              if(!(_loc4_ && Boolean(_loc3_)))
                              {
                                 §§push(§§pop() + this._data.defaultCostConfig.goodConfig.gfxId);
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§push(§§pop() + "_small");
                                 }
                              }
                              §§goto(addr276);
                           }
                           §§goto(addr500);
                        }
                        §§goto(addr449);
                     }
                     §§goto(addr380);
                  }
                  §§goto(addr549);
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     §§goto(addr427);
                  }
               }
               §§goto(addr549);
            }
            §§push(this.rCBuyButton);
            if(_loc5_)
            {
               this.rCBuyButton.visible = _loc3_ = this._data.hasRealCurrencyPrice();
               §§push(_loc3_);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§pop().includeInLayout = §§pop();
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     §§goto(addr421);
                  }
                  §§goto(addr427);
               }
               §§goto(addr497);
            }
            §§goto(addr453);
         }
         §§push(this.backgroundGfx);
         if(!_loc4_)
         {
            §§pop().dynaBmpSourceName = "special_cardboard_big";
            if(!_loc4_)
            {
               §§push(this.boosterpackSpecialContent);
               §§push("polaroid_right_btm_");
               if(!_loc4_)
               {
                  §§push(§§pop() + this._data.gfxId);
               }
               §§pop().dynaBmpSourceName = §§pop();
               if(_loc5_ || Boolean(this))
               {
                  §§goto(addr110);
               }
               addr549:
               return;
            }
            §§goto(addr306);
         }
         §§goto(addr281);
      }
      
      private function handleBuy(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            if(param1.currentTarget.id == "goodBuyButton")
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  dispatchEvent(new Event(BUY_BOOSTER_GOOD,true,true));
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr89:
            }
            else if(param1.currentTarget.id == "rCBuyButton")
            {
               if(!(_loc2_ && _loc2_))
               {
                  if(this.rCBuyButton.showPlus)
                  {
                     if(_loc3_)
                     {
                        dispatchEvent(new Event(OPEN_TREASURY,true,true));
                        if(_loc3_)
                        {
                           §§goto(addr89);
                        }
                     }
                  }
                  else
                  {
                     dispatchEvent(new Event(BUY_BOOSTER_RC,true,true));
                  }
               }
            }
            §§goto(addr97);
         }
         addr97:
      }
      
      private function handleRight() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new Event(SCROLL_RIGHT,true));
         }
      }
      
      private function handleLeft() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            dispatchEvent(new Event(SCROLL_LEFT,true));
         }
      }
      
      public function updateData() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this.goodBuyButton.enabled = this._data.userCanAffordGoodPrice;
         }
      }
      
      private function _BoosterpackDetail_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            _loc1_.mxmlContent = [this._BoosterpackDetail_Group2_c(),this._BoosterpackDetail_Group4_c(),this._BoosterpackDetail_Group5_c()];
            §§goto(addr51);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
            _loc1_.top = -20;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr51:
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && _loc2_))
                     {
                        addr84:
                        _loc1_.document = this;
                     }
                  }
               }
               return _loc1_;
            }
         }
         §§goto(addr84);
      }
      
      private function _BoosterpackDetail_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.width = 290;
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._BoosterpackDetail_BriskImageDynaLib1_i(),this._BoosterpackDetail_BriskImageDynaLib2_i(),this._BoosterpackDetail_BriskImageDynaLib3_i(),this._BoosterpackDetail_BriskMCDynaLib1_c(),this._BoosterpackDetail_BriskImageDynaLib4_c(),this._BoosterpackDetail_VGroup1_c(),this._BoosterpackDetail_VGroup2_c(),this._BoosterpackDetail_VGroup3_c()];
            §§goto(addr42);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            addr42:
            if(!_loc2_)
            {
               addr70:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr78);
            }
            _loc1_.document = this;
            addr78:
            return _loc1_;
         }
         §§goto(addr70);
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.top = 200;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_paperPopup";
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               _loc1_.id = "pricingBg";
               if(_loc3_ && _loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            this.pricingBg = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.top = 20;
                  if(_loc2_ && _loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
         }
         _loc1_.id = "backgroundGfx";
         if(_loc3_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr84:
                  _loc1_.document = this;
                  if(!_loc2_)
                  {
                     addr89:
                     this.backgroundGfx = _loc1_;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     §§goto(addr105);
                  }
                  BindingManager.executeBindings(this,"backgroundGfx",this.backgroundGfx);
                  §§goto(addr105);
               }
               addr105:
               return _loc1_;
            }
            §§goto(addr89);
         }
         §§goto(addr84);
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.top = 54;
            if(_loc3_)
            {
            }
            addr62:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            §§goto(addr84);
         }
         _loc1_.horizontalCenter = 0;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
            if(_loc3_ || _loc3_)
            {
            }
            addr84:
            this.boosterpackImage = _loc1_;
            if(!(_loc2_ && _loc3_))
            {
               addr94:
               BindingManager.executeBindings(this,"boosterpackImage",this.boosterpackImage);
            }
            addr100:
            return _loc1_;
         }
         _loc1_.id = "boosterpackImage";
         if(_loc3_ || _loc3_)
         {
            §§goto(addr62);
         }
         §§goto(addr94);
      }
      
      private function _BoosterpackDetail_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_ || Boolean(this))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(_loc2_ || _loc2_)
               {
               }
            }
            _loc1_.width = 110;
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.top = 13;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib4_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.top = 40;
                  if(!_loc3_)
                  {
                     _loc1_.mouseEnabled = false;
                     if(!_loc3_)
                     {
                        _loc1_.mouseChildren = false;
                        if(!(_loc3_ && Boolean(this)))
                        {
                           _loc1_.dynaBmpSourceName = "sparkles_shadow";
                           if(_loc2_ || _loc2_)
                           {
                           }
                           §§goto(addr96);
                        }
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr96);
               }
            }
         }
         _loc1_.document = this;
         addr96:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 41;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr79);
               }
               _loc1_.left = 0;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr79);
            }
         }
         _loc1_.paddingTop = 76;
         if(!_loc2_)
         {
            §§goto(addr79);
         }
         addr79:
         _loc1_.mxmlContent = [this._BoosterpackDetail_DynamicImageButton1_i()];
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr99);
         }
         _loc1_.document = this;
         addr99:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "listLeft";
            if(_loc3_)
            {
               _loc1_.addEventListener("click",this.__scrollLeft_click);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "scrollLeft";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr76);
               }
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr76);
            }
         }
         this.scrollLeft = _loc1_;
         if(_loc3_)
         {
            §§goto(addr76);
         }
         addr76:
         BindingManager.executeBindings(this,"scrollLeft",this.scrollLeft);
         return _loc1_;
      }
      
      public function __scrollLeft_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this.handleLeft();
         }
      }
      
      private function _BoosterpackDetail_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.right = 0;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.width = 41;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr78:
                  _loc1_.mxmlContent = [this._BoosterpackDetail_DynamicImageButton2_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr98);
               }
               §§goto(addr85);
            }
         }
         _loc1_.paddingTop = 76;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr78);
         }
         addr85:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr98:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.styleName = "listRight";
            if(_loc3_)
            {
            }
            §§goto(addr66);
         }
         _loc1_.addEventListener("click",this.__scrollRight_click);
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.id = "scrollRight";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr66);
                  }
                  addr66:
                  _loc1_.document = this;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     addr76:
                     this.scrollRight = _loc1_;
                     if(_loc3_)
                     {
                        addr81:
                        BindingManager.executeBindings(this,"scrollRight",this.scrollRight);
                     }
                  }
                  return _loc1_;
               }
            }
            §§goto(addr81);
         }
         §§goto(addr76);
      }
      
      public function __scrollRight_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this.handleRight();
         }
      }
      
      private function _BoosterpackDetail_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.gap = 0;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc3_)
                     {
                     }
                     §§goto(addr100);
                  }
                  _loc1_.paddingTop = 212;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr97);
            }
            §§goto(addr87);
         }
         _loc1_.mxmlContent = [this._BoosterpackDetail_HGroup2_c(),this._BoosterpackDetail_Group3_c(),this._BoosterpackDetail_MultistateButton1_i(),this._BoosterpackDetail_MultistateButton2_i()];
         if(_loc3_)
         {
            addr87:
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
                  addr97:
                  _loc1_.document = this;
                  §§goto(addr100);
               }
            }
            §§goto(addr100);
         }
         addr100:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.width = 170;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr71:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr81);
            }
            _loc1_.mxmlContent = [this._BoosterpackDetail_LocaLabel1_i()];
            §§goto(addr52);
         }
         _loc1_.height = 38;
         if(_loc3_)
         {
            addr52:
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr71);
            }
            addr81:
            _loc1_.document = this;
            addr84:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _BoosterpackDetail_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
                  _loc1_.styleName = "boosterpackLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "boosterpackLabel";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr94);
                  }
                  addr73:
                  _loc1_.document = this;
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr73);
            }
         }
         addr78:
         this.boosterpackLabel = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            addr88:
            BindingManager.executeBindings(this,"boosterpackLabel",this.boosterpackLabel);
            §§goto(addr94);
         }
         addr94:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.height = 10;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr50);
            }
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.width = 205;
         if(_loc3_ || _loc3_)
         {
            _loc1_.verticalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               addr57:
               _loc1_.addEventListener("click",this.__goodBuyButton_click);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "goodBuyButton";
                  if(!(_loc2_ && _loc3_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
                        {
                           _loc1_.document = this;
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     this.goodBuyButton = _loc1_;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr117);
               }
               BindingManager.executeBindings(this,"goodBuyButton",this.goodBuyButton);
               §§goto(addr117);
            }
            addr117:
            return _loc1_;
         }
         §§goto(addr57);
      }
      
      public function __goodBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.handleBuy(param1);
         }
      }
      
      private function _BoosterpackDetail_MultistateButton2_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.useConfirmation = true;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.bottom = 0;
               if(_loc3_)
               {
               }
               addr116:
               BindingManager.executeBindings(this,"rCBuyButton",this.rCBuyButton);
               §§goto(addr122);
            }
            addr84:
            _loc1_.id = "rCBuyButton";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               addr101:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr111);
            }
            §§goto(addr116);
         }
         _loc1_.width = 205;
         if(!_loc2_)
         {
            _loc1_.verticalCenter = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.imageNameRight = "layer_rc_icon";
               if(_loc3_)
               {
                  _loc1_.libNameRight = "gui_resources_icons";
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.addEventListener("click",this.__rCBuyButton_click);
                     if(_loc2_)
                     {
                     }
                     addr111:
                     this.rCBuyButton = _loc1_;
                     if(_loc2_)
                     {
                     }
                     addr122:
                     return _loc1_;
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr101);
         }
         §§goto(addr116);
      }
      
      public function __rCBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this.handleBuy(param1);
         }
      }
      
      private function _BoosterpackDetail_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.top = 10;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._BoosterpackDetail_BriskImageDynaLib5_c()];
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        _loc1_.document = this;
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(!_loc3_)
               {
                  _loc1_.dynaBmpSourceName = "blue_line_long";
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._BoosterpackDetail_VGroup4_c(),this._BoosterpackDetail_VGroup5_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.gap = 0;
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalAlign = "right";
                  if(_loc2_)
                  {
                  }
                  addr68:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr81);
               }
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._BoosterpackDetail_BriskImageDynaLib6_i(),this._BoosterpackDetail_BriskImageDynaLib7_i()];
         if(!_loc2_)
         {
            §§goto(addr68);
         }
         addr78:
         _loc1_.document = this;
         addr81:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib6_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "polaroid_right_top";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "boosterPackGeneralContent";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr85);
               }
               §§goto(addr79);
            }
         }
         this.boosterPackGeneralContent = _loc1_;
         if(!_loc2_)
         {
            addr79:
            BindingManager.executeBindings(this,"boosterPackGeneralContent",this.boosterPackGeneralContent);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc2_)
            {
               _loc1_.id = "boosterpackSpecialContent";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc3_)
                        {
                        }
                     }
                     addr74:
                     BindingManager.executeBindings(this,"boosterpackSpecialContent",this.boosterpackSpecialContent);
                  }
               }
            }
            §§goto(addr80);
         }
         this.boosterpackSpecialContent = _loc1_;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            §§goto(addr74);
         }
         addr80:
         return _loc1_;
      }
      
      private function _BoosterpackDetail_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.width = 180;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.left = 16;
               if(!_loc3_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._BoosterpackDetail_Group6_c(),this._BoosterpackDetail_LocaLabel2_i(),this._BoosterpackDetail_Group7_c(),this._BoosterpackDetail_LocaLabel3_i()];
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(!_loc3_)
                           {
                              _loc1_.document = this;
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 6;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc2_)
            {
            }
            §§goto(addr34);
         }
         _loc1_.percentWidth = 100;
         if(_loc2_ || Boolean(this))
         {
            addr34:
            _loc1_.styleName = "boosterpackInfo";
            if(!_loc3_)
            {
               _loc1_.id = "normalContentLabel";
               if(_loc2_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr78);
               }
               _loc1_.document = this;
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr78);
               }
            }
            BindingManager.executeBindings(this,"normalContentLabel",this.normalContentLabel);
            §§goto(addr78);
         }
         addr78:
         this.normalContentLabel = _loc1_;
         if(_loc3_ && Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _BoosterpackDetail_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 140;
            if(_loc2_)
            {
            }
            §§goto(addr42);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr42);
            }
         }
         addr42:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackDetail_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.percentWidth = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.styleName = "boosterpackInfo";
                  if(!_loc2_)
                  {
                     _loc1_.id = "specialContentLabel";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.specialContentLabel = _loc1_;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
               BindingManager.executeBindings(this,"specialContentLabel",this.specialContentLabel);
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get backgroundGfx() : BriskImageDynaLib
      {
         return this._1893627029backgroundGfx;
      }
      
      public function set backgroundGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1893627029backgroundGfx;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1893627029backgroundGfx = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundGfx",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterPackGeneralContent() : BriskImageDynaLib
      {
         return this._523126938boosterPackGeneralContent;
      }
      
      public function set boosterPackGeneralContent(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._523126938boosterPackGeneralContent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._523126938boosterPackGeneralContent = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterPackGeneralContent",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImage() : BriskImageDynaLib
      {
         return this._779621070boosterpackImage;
      }
      
      public function set boosterpackImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._779621070boosterpackImage;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._779621070boosterpackImage = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImage",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackLabel() : LocaLabel
      {
         return this._777207093boosterpackLabel;
      }
      
      public function set boosterpackLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._777207093boosterpackLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._777207093boosterpackLabel = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackSpecialContent() : BriskImageDynaLib
      {
         return this._2116806775boosterpackSpecialContent;
      }
      
      public function set boosterpackSpecialContent(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2116806775boosterpackSpecialContent;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._2116806775boosterpackSpecialContent = param1;
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackSpecialContent",_loc2_,param1));
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get goodBuyButton() : MultistateButton
      {
         return this._1950300443goodBuyButton;
      }
      
      public function set goodBuyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1950300443goodBuyButton;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._1950300443goodBuyButton = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodBuyButton",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get normalContentLabel() : LocaLabel
      {
         return this._1806488446normalContentLabel;
      }
      
      public function set normalContentLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1806488446normalContentLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1806488446normalContentLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"normalContentLabel",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get pricingBg() : BriskImageDynaLib
      {
         return this._2121281877pricingBg;
      }
      
      public function set pricingBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2121281877pricingBg;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._2121281877pricingBg = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get rCBuyButton() : MultistateButton
      {
         return this._1756850759rCBuyButton;
      }
      
      public function set rCBuyButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1756850759rCBuyButton;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1756850759rCBuyButton = param1;
         if(_loc4_ || Boolean(this))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rCBuyButton",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeft() : DynamicImageButton
      {
         return this._66047092scrollLeft;
      }
      
      public function set scrollLeft(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._66047092scrollLeft;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._66047092scrollLeft = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeft",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRight() : DynamicImageButton
      {
         return this._2053120847scrollRight;
      }
      
      public function set scrollRight(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2053120847scrollRight;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._2053120847scrollRight = param1;
                  if(_loc4_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRight",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get specialContentLabel() : LocaLabel
      {
         return this._1151040172specialContentLabel;
      }
      
      public function set specialContentLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1151040172specialContentLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._1151040172specialContentLabel = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"specialContentLabel",_loc2_,param1));
               }
            }
         }
         addr68:
      }
   }
}

