package net.bigpoint.cityrama.view.boosterpackstore.ui.components
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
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
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class BoosterpackSublevelDetail extends Group
   {
      public static const SCROLL_LEFT:String = "SCROLL_LEFT";
      
      public static const SCROLL_RIGHT:String = "SCROLL_RIGHT";
      
      public static const BUY_BOOSTER_GOOD:String = "BUY_BOOSTER_GOOD";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         SCROLL_LEFT = "SCROLL_LEFT";
         if(_loc1_)
         {
            SCROLL_RIGHT = "SCROLL_RIGHT";
            if(!_loc2_)
            {
               BUY_BOOSTER_GOOD = "BUY_BOOSTER_GOOD";
            }
         }
      }
      
      private var _1893627029backgroundGfx:BriskImageDynaLib;
      
      private var _523126938boosterPackGeneralContent:BriskImageDynaLib;
      
      private var _779621070boosterpackImage:BriskImageDynaLib;
      
      private var _777207093boosterpackLabel:LocaLabel;
      
      private var _1950300443goodBuyButton:MultistateButton;
      
      private var _1105049158headerTextLabel:LocaLabel;
      
      private var _1806488446normalContentLabel:LocaLabel;
      
      private var _2121281877pricingBg:BriskImageDynaLib;
      
      private var _66047092scrollLeft:DynamicImageButton;
      
      private var _2053120847scrollRight:DynamicImageButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _isDirty:Boolean = false;
      
      private var _data:BoosterpackVo;
      
      public function BoosterpackSublevelDetail()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr50);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.mxmlContent = [this._BoosterpackSublevelDetail_HGroup1_c()];
         }
         addr50:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      public function set data(param1:BoosterpackVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(!RandomUtilities.isEqual(param1,this._data))
            {
               if(_loc3_ || Boolean(this))
               {
                  this._data = param1;
                  if(_loc2_)
                  {
                  }
               }
               addr51:
               invalidateProperties();
            }
            §§goto(addr53);
         }
         this._isDirty = true;
         if(_loc3_)
         {
            §§goto(addr51);
         }
         addr53:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.commitProperties();
            if(!_loc2_)
            {
               if(this._isDirty)
               {
                  if(!_loc2_)
                  {
                     this._isDirty = false;
                     if(!(_loc2_ && _loc2_))
                     {
                        §§push(this.boosterpackImage);
                        §§push("large_");
                        if(_loc1_ || _loc2_)
                        {
                           §§push(§§pop() + this._data.gfxId);
                        }
                        §§pop().dynaBmpSourceName = §§pop();
                        if(!_loc2_)
                        {
                           this.backgroundGfx.dynaBmpSourceName = "sublevel_booster_background_big";
                           if(_loc2_ && _loc2_)
                           {
                           }
                           addr147:
                           this.setLabels();
                        }
                     }
                     addr138:
                     this.checkButtonStates();
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr147);
                     }
                  }
                  §§push(this.goodBuyButton);
                  if(!_loc2_)
                  {
                     §§pop().label = LocaUtils.getThousendSeperatedNumber(this._data.defaultCostAmount);
                     if(!_loc2_)
                     {
                        if(this._data.defaultCostConfig.goodConfig)
                        {
                           if(_loc1_)
                           {
                              §§push(this.goodBuyButton);
                              if(!_loc2_)
                              {
                                 §§push("gui_popups_boosterpackBook");
                                 if(_loc1_ || Boolean(this))
                                 {
                                    §§pop().libNameRight = §§pop();
                                    if(_loc1_ || _loc1_)
                                    {
                                    }
                                    §§goto(addr147);
                                 }
                                 addr135:
                                 §§pop().imageNameRight = §§pop() + "_small";
                                 if(_loc1_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr138);
                     }
                  }
                  addr110:
                  §§push("icon_");
                  if(_loc1_ || _loc1_)
                  {
                     §§push(§§pop() + this._data.defaultCostConfig.goodConfig.gfxId);
                     if(_loc1_)
                     {
                     }
                  }
                  §§goto(addr135);
               }
            }
            §§goto(addr110);
            §§push(this.goodBuyButton);
         }
      }
      
      public function checkButtonStates() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this._data != null)
            {
               if(_loc1_)
               {
                  this.goodBuyButton.enabled = this._data.userCanAffordGoodPrice;
               }
            }
         }
      }
      
      private function setLabels() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.headerTextLabel);
            §§push(LocaUtils);
            §§push("rcl.goods.goodname");
            §§push("rcl.goods.goodname.");
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(§§pop() + this._data.locaId);
               if(_loc3_)
               {
                  §§push(§§pop() + ".capital");
               }
            }
            §§pop().text = §§pop().getString(§§pop(),§§pop());
            if(_loc3_ || _loc2_)
            {
               §§push(this.boosterpackLabel);
               §§push(LocaUtils);
               §§push("rcl.goods.goodname");
               §§push("rcl.goods.goodname.");
               if(_loc3_ || Boolean(this))
               {
                  §§push(§§pop() + this._data.locaId);
               }
               §§pop().text = §§pop().getString(§§pop(),§§pop());
            }
         }
         §§push(LocaUtils);
         §§push("rcl.goods.goodname");
         §§push("rcl.goods.goodname.");
         if(_loc3_ || _loc2_)
         {
            §§push(§§pop() + this._data.defaultCostConfig.goodConfig.gfxId);
         }
         §§push(§§pop().getString(§§pop(),§§pop()));
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         if(_loc3_)
         {
            this.goodBuyButton.toolTip = LocaUtils.getString("rcl.tooltips.boosterpackstore","rcl.tooltips.boosterpackstore.buyButton.amountType",[this.goodBuyButton.label,_loc1_]);
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr147);
         }
         §§push(this.normalContentLabel);
         §§push(LocaUtils);
         §§push("rcl.booklayer.boosterpackStore");
         §§push("rcl.booklayer.boosterpackStore.contentLabel.");
         if(!(_loc2_ && _loc3_))
         {
            §§push(§§pop() + this._data.locaId);
         }
         §§pop().text = §§pop().getString(§§pop(),§§pop());
         addr147:
      }
      
      private function handleBuy(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            dispatchEvent(new Event(BUY_BOOSTER_GOOD,true));
         }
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
         if(_loc2_ || _loc2_)
         {
            dispatchEvent(new Event(SCROLL_LEFT,true));
         }
      }
      
      private function _BoosterpackSublevelDetail_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr82);
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_Group2_c(),this._BoosterpackSublevelDetail_Group4_c(),this._BoosterpackSublevelDetail_VGroup4_c()];
            §§goto(addr51);
         }
         _loc1_.top = -20;
         if(_loc2_)
         {
            addr51:
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                  }
               }
               §§goto(addr82);
            }
            _loc1_.document = this;
            §§goto(addr82);
         }
         addr82:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.width = 290;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_BriskImageDynaLib1_i(),this._BoosterpackSublevelDetail_BriskImageDynaLib2_i(),this._BoosterpackSublevelDetail_BriskImageDynaLib3_i(),this._BoosterpackSublevelDetail_BriskMCDynaLib1_c(),this._BoosterpackSublevelDetail_VGroup1_c(),this._BoosterpackSublevelDetail_VGroup2_c(),this._BoosterpackSublevelDetail_VGroup3_c()];
                  if(_loc3_ || _loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr96);
         }
         _loc1_.document = this;
         addr96:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.top = 200;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               addr72:
               _loc1_.id = "pricingBg";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        addr89:
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.pricingBg = _loc1_;
               if(!(_loc2_ && _loc2_))
               {
                  BindingManager.executeBindings(this,"pricingBg",this.pricingBg);
               }
            }
            §§goto(addr110);
         }
         _loc1_.dynaLibName = "gui_popups_paperPopup";
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaBmpSourceName = "rewardcomponentPriceBg_big";
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr72);
            }
            §§goto(addr89);
         }
         addr110:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_)
               {
               }
            }
            addr73:
            this.backgroundGfx = _loc1_;
            if(_loc2_ || _loc3_)
            {
               addr83:
               BindingManager.executeBindings(this,"backgroundGfx",this.backgroundGfx);
            }
            §§goto(addr89);
         }
         _loc1_.top = 20;
         if(_loc2_)
         {
            _loc1_.id = "backgroundGfx";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  addr89:
                  return _loc1_;
               }
               §§goto(addr73);
            }
         }
         §§goto(addr83);
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.top = 54;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.dynaLibName = "gui_popups_largeGoodIcons";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr88:
               BindingManager.executeBindings(this,"boosterpackImage",this.boosterpackImage);
               §§goto(addr94);
            }
            _loc1_.id = "boosterpackImage";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr94:
                  return _loc1_;
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr88);
         }
         this.boosterpackImage = _loc1_;
         if(_loc3_ && _loc2_)
         {
         }
         §§goto(addr88);
      }
      
      private function _BoosterpackSublevelDetail_BriskMCDynaLib1_c() : BriskMCDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskMCDynaLib = new BriskMCDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaMCSourceName = "stickytape_top";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.width = 110;
                  if(_loc3_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr94:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.top = 13;
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr94);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.width = 41;
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.left = 0;
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr85);
               }
            }
            _loc1_.paddingTop = 76;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr85);
         }
         _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_DynamicImageButton1_i()];
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr85);
         }
         addr85:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_DynamicImageButton1_i() : DynamicImageButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(!_loc2_)
         {
            _loc1_.styleName = "listLeft";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.addEventListener("click",this.__scrollLeft_click);
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "scrollLeft";
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr81:
                     this.scrollLeft = _loc1_;
                     if(_loc3_ || _loc3_)
                     {
                        addr91:
                        BindingManager.executeBindings(this,"scrollLeft",this.scrollLeft);
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr81);
            }
            §§goto(addr91);
         }
         return _loc1_;
      }
      
      public function __scrollLeft_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this.handleLeft();
         }
      }
      
      private function _BoosterpackSublevelDetail_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.right = 0;
               if(_loc3_)
               {
                  _loc1_.width = 41;
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr91);
         }
         _loc1_.paddingTop = 76;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_DynamicImageButton2_i()];
            if(_loc3_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     addr91:
                     _loc1_.document = this;
                     §§goto(addr94);
                  }
               }
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_DynamicImageButton2_i() : DynamicImageButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DynamicImageButton = new DynamicImageButton();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.styleName = "listRight";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.addEventListener("click",this.__scrollRight_click);
               if(_loc2_)
               {
                  _loc1_.id = "scrollRight";
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr91);
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr75:
            this.scrollRight = _loc1_;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr85:
               BindingManager.executeBindings(this,"scrollRight",this.scrollRight);
            }
            addr91:
            return _loc1_;
         }
         §§goto(addr85);
      }
      
      public function __scrollRight_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleRight();
         }
      }
      
      private function _BoosterpackSublevelDetail_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && Boolean(this))
            {
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_HGroup2_c(),this._BoosterpackSublevelDetail_Group3_c(),this._BoosterpackSublevelDetail_MultistateButton1_i()];
            addr71:
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr102);
         }
         _loc1_.percentHeight = 100;
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.paddingTop = 212;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            addr102:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _BoosterpackSublevelDetail_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.width = 170;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.height = 38;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_LocaLabel1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         addr78:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 2;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentWidth = 90;
               if(_loc2_)
               {
               }
               §§goto(addr95);
            }
            addr89:
            BindingManager.executeBindings(this,"boosterpackLabel",this.boosterpackLabel);
            §§goto(addr95);
         }
         _loc1_.styleName = "boosterpackLabel";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.id = "boosterpackLabel";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr95);
                  }
               }
            }
         }
         this.boosterpackLabel = _loc1_;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr89);
         }
         addr95:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 10;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr47);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr47);
            }
         }
         addr47:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.bottom = 0;
            if(_loc3_)
            {
               _loc1_.width = 205;
               if(_loc3_)
               {
                  _loc1_.verticalCenter = 0;
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.addEventListener("click",this.__goodBuyButton_click);
                     if(!_loc2_)
                     {
                        _loc1_.id = "goodBuyButton";
                        if(_loc3_ || Boolean(this))
                        {
                           if(!_loc1_.document)
                           {
                              if(_loc3_)
                              {
                              }
                           }
                           addr86:
                           this.goodBuyButton = _loc1_;
                           if(_loc2_)
                           {
                           }
                        }
                        §§goto(addr97);
                     }
                  }
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr86);
            }
            §§goto(addr97);
         }
         BindingManager.executeBindings(this,"goodBuyButton",this.goodBuyButton);
         addr97:
         return _loc1_;
      }
      
      public function __goodBuyButton_click(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.handleBuy(param1);
         }
      }
      
      private function _BoosterpackSublevelDetail_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.top = 10;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_BriskImageDynaLib4_c()];
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr52);
         }
         _loc1_.document = this;
         addr52:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib4_c() : BriskImageDynaLib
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
               if(_loc3_)
               {
               }
               §§goto(addr53);
            }
         }
         _loc1_.dynaBmpSourceName = "blue_line_long";
         if(_loc2_)
         {
            addr53:
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr58:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _BoosterpackSublevelDetail_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.width = 440;
            if(!_loc3_)
            {
               _loc1_.maxWidth = 440;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr82);
               }
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_Group5_c(),this._BoosterpackSublevelDetail_Group8_c(),this._BoosterpackSublevelDetail_Group9_c()];
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr82);
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group5_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.height = 160;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_VGroup5_c()];
                  if(_loc3_)
                  {
                  }
                  addr66:
                  _loc1_.document = this;
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr66);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               §§goto(addr88);
            }
            §§goto(addr78);
         }
         _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_Group6_c(),this._BoosterpackSublevelDetail_LocaLabel3_i()];
         if(_loc3_)
         {
            addr78:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr88);
               }
            }
            §§goto(addr88);
         }
         addr88:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 75;
               if(_loc3_)
               {
               }
               addr70:
               _loc1_.document = this;
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_Rect1_c(),this._BoosterpackSublevelDetail_LocaLabel2_i(),this._BoosterpackSublevelDetail_Group7_c()];
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr70);
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || _loc2_)
         {
            _loc1_.left = 20;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.right = 20;
               if(_loc3_)
               {
                  _loc1_.top = 30;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               addr102:
               _loc1_.topLeftRadiusY = 30;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.topRightRadiusX = 10;
                  if(!_loc2_)
                  {
                     addr117:
                     _loc1_.topRightRadiusY = 30;
                     if(!(_loc2_ && _loc3_))
                     {
                        _loc1_.percentHeight = 100;
                        if(_loc2_)
                        {
                        }
                        §§goto(addr186);
                     }
                  }
                  addr182:
                  _loc1_.initialized(this,null);
                  §§goto(addr186);
               }
            }
            _loc1_.minHeight = 34;
            if(_loc3_ || _loc2_)
            {
               _loc1_.maxHeight = 34;
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr186);
            }
            _loc1_.fill = this._BoosterpackSublevelDetail_RadialGradient1_c();
            if(!(_loc2_ && Boolean(this)))
            {
               addr170:
               _loc1_.filters = [this._BoosterpackSublevelDetail_DropShadowFilter1_c()];
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr182);
               }
            }
            §§goto(addr186);
         }
         _loc1_.bottomLeftRadiusX = 10;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.bottomLeftRadiusY = 30;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.bottomRightRadiusX = 10;
               if(!_loc2_)
               {
                  _loc1_.bottomRightRadiusY = 30;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.topLeftRadiusX = 10;
                     if(_loc3_ || _loc3_)
                     {
                     }
                     addr186:
                     return _loc1_;
                  }
                  §§goto(addr117);
               }
            }
            §§goto(addr102);
         }
         §§goto(addr170);
      }
      
      private function _BoosterpackSublevelDetail_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(!_loc3_)
         {
            _loc1_.entries = [this._BoosterpackSublevelDetail_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc2_)
         {
            _loc1_.color = 165328;
            if(_loc3_)
            {
               _loc1_.ratio = 0.5;
               if(_loc3_)
               {
                  _loc1_.alpha = 0.45;
               }
            }
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.distance = 0;
            if(!_loc2_)
            {
               _loc1_.blurX = 3;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr64);
            }
            _loc1_.blurY = 3;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr64);
         }
         _loc1_.alpha = 0.45;
         addr64:
         _loc1_.color = 165328;
         if(_loc3_ || _loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "StatusBarStylePadding";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  §§goto(addr101);
               }
               §§goto(addr95);
            }
            §§goto(addr80);
         }
         _loc1_.setStyle("paddingTop",41);
         if(!_loc3_)
         {
            _loc1_.id = "headerTextLabel";
            if(_loc2_)
            {
               addr80:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr85:
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     addr95:
                     BindingManager.executeBindings(this,"headerTextLabel",this.headerTextLabel);
                  }
                  §§goto(addr101);
               }
               this.headerTextLabel = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr95);
               }
               §§goto(addr101);
            }
            §§goto(addr85);
         }
         addr101:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group7_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.top = 22;
            if(_loc3_ || _loc2_)
            {
               _loc1_.left = 25;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_BriskImageDynaLib5_c()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib5_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_ || Boolean(_loc1_))
               {
               }
               §§goto(addr72);
            }
            §§goto(addr59);
         }
         _loc1_.dynaBmpSourceName = "infolayer_icon_info";
         if(!_loc2_)
         {
            addr59:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr72);
         }
         addr72:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.maxDisplayedLines = 3;
            if(!_loc3_)
            {
               _loc1_.percentWidth = 80;
               if(_loc2_)
               {
                  _loc1_.styleName = "largeDetailComponentSubtextBig";
                  if(_loc2_)
                  {
                     _loc1_.setStyle("textAlign","center");
                     if(_loc2_)
                     {
                        _loc1_.setStyle("fontSize",13);
                        if(_loc2_ || _loc2_)
                        {
                           _loc1_.id = "normalContentLabel";
                           if(_loc3_ && Boolean(this))
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr106);
               }
               addr85:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr95);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr85);
               }
            }
            addr95:
            this.normalContentLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr106);
         }
         BindingManager.executeBindings(this,"normalContentLabel",this.normalContentLabel);
         addr106:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group8_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.height = 5;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_BriskImageDynaLib6_c()];
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr71);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               addr71:
               _loc1_.document = this;
               §§goto(addr74);
            }
         }
         addr74:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc2_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc3_)
               {
               }
               addr59:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr67);
         }
         _loc1_.dynaBmpSourceName = "horizontal_line";
         if(_loc3_ || _loc2_)
         {
            §§goto(addr59);
         }
         addr67:
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_Group9_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 190;
               if(_loc3_)
               {
               }
               addr60:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr65:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._BoosterpackSublevelDetail_BriskImageDynaLib7_i()];
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr60);
            }
            §§goto(addr65);
         }
         return _loc1_;
      }
      
      private function _BoosterpackSublevelDetail_BriskImageDynaLib7_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_boosterpackBook";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "polaroid_right_btm_sublevel";
               if(!_loc3_)
               {
                  _loc1_.id = "boosterPackGeneralContent";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               addr63:
               this.boosterPackGeneralContent = _loc1_;
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr73:
                  BindingManager.executeBindings(this,"boosterPackGeneralContent",this.boosterPackGeneralContent);
               }
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr63);
            }
            §§goto(addr73);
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
               if(!_loc3_)
               {
                  this._1893627029backgroundGfx = param1;
                  if(!(_loc3_ && _loc3_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"backgroundGfx",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterPackGeneralContent() : BriskImageDynaLib
      {
         return this._523126938boosterPackGeneralContent;
      }
      
      public function set boosterPackGeneralContent(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._523126938boosterPackGeneralContent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterPackGeneralContent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._523126938boosterPackGeneralContent = param1;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackImage() : BriskImageDynaLib
      {
         return this._779621070boosterpackImage;
      }
      
      public function set boosterpackImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._779621070boosterpackImage;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._779621070boosterpackImage = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackImage",_loc2_,param1));
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get boosterpackLabel() : LocaLabel
      {
         return this._777207093boosterpackLabel;
      }
      
      public function set boosterpackLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._777207093boosterpackLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._777207093boosterpackLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"boosterpackLabel",_loc2_,param1));
                  }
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
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1950300443goodBuyButton = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"goodBuyButton",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerTextLabel() : LocaLabel
      {
         return this._1105049158headerTextLabel;
      }
      
      public function set headerTextLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1105049158headerTextLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerTextLabel",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._1105049158headerTextLabel = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this._1806488446normalContentLabel = param1;
         if(_loc3_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"normalContentLabel",_loc2_,param1));
         addr72:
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
               if(!_loc3_)
               {
                  this._2121281877pricingBg = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"pricingBg",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollLeft() : DynamicImageButton
      {
         return this._66047092scrollLeft;
      }
      
      public function set scrollLeft(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._66047092scrollLeft;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollLeft",_loc2_,param1));
                  }
               }
            }
            §§goto(addr67);
         }
         this._66047092scrollLeft = param1;
         if(!_loc4_)
         {
            §§goto(addr48);
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get scrollRight() : DynamicImageButton
      {
         return this._2053120847scrollRight;
      }
      
      public function set scrollRight(param1:DynamicImageButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2053120847scrollRight;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._2053120847scrollRight = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr43:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"scrollRight",_loc2_,param1));
            }
            §§goto(addr51);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr43);
            }
         }
         addr51:
      }
   }
}

