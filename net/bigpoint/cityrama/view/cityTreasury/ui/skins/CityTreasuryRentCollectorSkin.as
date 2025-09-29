package net.bigpoint.cityrama.view.cityTreasury.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.SolidColor;
   import mx.graphics.SolidColorStroke;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   public class CityTreasuryRentCollectorSkin extends SparkSkin
   {
      private var _693351384bigItemBg:BriskImageDynaLib;
      
      private var _1138409996bigItemGroup:Group;
      
      private var _358215371buttonIcon:BriskImageDynaLib;
      
      private var _253311651extraText:LocaLabel;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _807087456packGfx:BriskImageDynaLib;
      
      private var _979153895packIconGfx:BriskImageDynaLib;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _2125985571priceLine:Rect;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var _1341947277purchaseLabel:LocaLabel;
      
      private var _797549435runtimeHeader:LocaLabel;
      
      private var _1917511164runtimeLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CityTreasuryContentComponent;
      
      public function CityTreasuryRentCollectorSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc2_ && Boolean(this))
            {
            }
            §§goto(addr67);
         }
         mx_internal::_document = this;
         if(_loc1_ || _loc1_)
         {
            this.percentWidth = 100;
            if(_loc1_ || _loc2_)
            {
               §§goto(addr67);
            }
            §§goto(addr72);
         }
         addr67:
         this.percentHeight = 100;
         if(!_loc2_)
         {
            addr72:
            this.mxmlContent = [this._CityTreasuryRentCollectorSkin_HGroup1_c()];
            if(!_loc2_)
            {
               this.addEventListener("creationComplete",this.___CityTreasuryRentCollectorSkin_SparkSkin1_creationComplete);
            }
         }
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
                  if(_loc3_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
            return;
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.initialize();
         }
      }
      
      private function handleCreationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.runtimeHeader.text = LocaUtils.getString("rcl.booklayer.specialrebuy","rcl.booklayer.specialrebuy.rentCollector.runtime");
         }
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.gap = 3;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_VGroup1_c(),this._CityTreasuryRentCollectorSkin_Group5_c()];
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            §§goto(addr85);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr85:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc2_)
               {
                  _loc1_.gap = 0;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_Group1_i(),this._CityTreasuryRentCollectorSkin_VGroup3_c()];
                     if(!(_loc3_ && _loc2_))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc3_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr75);
            }
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_BriskImageDynaLib1_i(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib2_c(),this._CityTreasuryRentCollectorSkin_VGroup2_c(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib4_i()];
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.id = "bigItemGroup";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  addr76:
                  this.bigItemGroup = _loc1_;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr86:
               BindingManager.executeBindings(this,"bigItemGroup",this.bigItemGroup);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr76);
            }
            §§goto(addr86);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "ressource_cardboard_big";
               if(!_loc3_)
               {
                  _loc1_.id = "bigItemBg";
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr58);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr58);
            }
            §§goto(addr63);
         }
         BindingManager.executeBindings(this,"bigItemBg",this.bigItemBg);
         addr58:
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr63:
            this.bigItemBg = _loc1_;
            if(_loc3_ && _loc3_)
            {
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "rentCollector_bg_shine";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.verticalCenter = 0;
                     if(!_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_ || Boolean(this))
               {
               }
               addr83:
               _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_BriskImageDynaLib3_i(),this._CityTreasuryRentCollectorSkin_Group2_c()];
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr102);
            }
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr102:
               _loc1_.document = this;
               return _loc1_;
            }
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               if(!_loc3_)
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr83);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr83);
            }
         }
         §§goto(addr83);
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "packGfx";
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
                  addr73:
                  this.packGfx = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     addr83:
                     BindingManager.executeBindings(this,"packGfx",this.packGfx);
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr73);
               }
               §§goto(addr83);
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.height = 6;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         _loc1_.document = this;
         addr50:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_)
            {
               _loc1_.id = "packIconGfx";
               if(_loc3_ || Boolean(this))
               {
               }
               addr64:
               _loc1_.document = this;
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr64);
               }
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"packIconGfx",this.packIconGfx);
         addr69:
         this.packIconGfx = _loc1_;
         if(_loc3_ || Boolean(_loc1_))
         {
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || _loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || _loc2_)
               {
               }
               §§goto(addr92);
            }
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
         }
         _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_HGroup2_c(),this._CityTreasuryRentCollectorSkin_HGroup3_c(),this._CityTreasuryRentCollectorSkin_Group4_c()];
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  addr89:
                  _loc1_.document = this;
                  §§goto(addr92);
               }
            }
         }
         addr92:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            addr53:
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel1_i()];
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.document = this;
            §§goto(addr73);
         }
         _loc1_.height = 20;
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            addr73:
            return _loc1_;
         }
         §§goto(addr53);
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourTextXpresso";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr62);
         }
         _loc1_.maxDisplayedLines = 1;
         if(!_loc2_)
         {
            _loc1_.id = "purchaseLabel";
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr62);
                  }
               }
            }
            §§goto(addr79);
         }
         addr62:
         _loc1_.document = this;
         if(_loc3_ || Boolean(this))
         {
            addr79:
            this.purchaseLabel = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr95);
         }
         BindingManager.executeBindings(this,"purchaseLabel",this.purchaseLabel);
         addr95:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            §§goto(addr71);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_Group3_c()];
            if(_loc3_ || _loc3_)
            {
               addr71:
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     addr81:
                     _loc1_.document = this;
                  }
               }
               §§goto(addr84);
            }
            §§goto(addr81);
         }
         addr84:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.minWidth = 15;
            if(_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel2_i(),this._CityTreasuryRentCollectorSkin_Rect1_i()];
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
            §§goto(addr49);
         }
         _loc1_.document = this;
         addr49:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.styleName = "priceTreasuryOld";
            if(!_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               addr78:
               BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
               §§goto(addr84);
            }
            _loc1_.id = "priceLabel";
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
            }
            addr84:
            return _loc1_;
         }
         this.priceLabel = _loc1_;
         if(_loc2_)
         {
         }
         §§goto(addr78);
      }
      
      private function _CityTreasuryRentCollectorSkin_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!_loc3_)
         {
            _loc1_.height = 2;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.left = 0;
               if(!(_loc3_ && _loc3_))
               {
                  _loc1_.right = 0;
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.top = 4;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                        _loc1_.percentWidth = 100;
                        if(_loc2_)
                        {
                        }
                        _loc1_.fill = this._CityTreasuryRentCollectorSkin_SolidColor1_c();
                        addr86:
                        if(!_loc3_)
                        {
                           _loc1_.initialized(this,"priceLine");
                           if(_loc3_)
                           {
                           }
                        }
                     }
                     addr81:
                     _loc1_.includeInLayout = false;
                     if(!_loc3_)
                     {
                        §§goto(addr86);
                     }
                  }
                  §§goto(addr110);
               }
            }
            this.priceLine = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr110);
         }
         _loc1_.visible = false;
         if(!(_loc3_ && _loc2_))
         {
            §§goto(addr81);
         }
         addr110:
         BindingManager.executeBindings(this,"priceLine",this.priceLine);
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColor = new SolidColor();
         if(!_loc3_)
         {
            _loc1_.color = 16733995;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_MultistateButton1_i(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib5_i()];
            if(_loc2_)
            {
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 188;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.id = "purchaseButton";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            addr68:
            BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            §§goto(addr74);
         }
         this.purchaseButton = _loc1_;
         if(_loc2_)
         {
            §§goto(addr68);
         }
         addr74:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "buttonIcon";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr64);
               }
               addr53:
               this.buttonIcon = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr64);
            }
            BindingManager.executeBindings(this,"buttonIcon",this.buttonIcon);
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            §§goto(addr53);
         }
         addr64:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc1_.height = 310;
         if(_loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_DebossedBackgroundComponent1_c(),this._CityTreasuryRentCollectorSkin_VGroup4_c()];
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr67);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr67);
            }
         }
         addr67:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 98;
               if(_loc3_ && _loc2_)
               {
               }
            }
            §§goto(addr58);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr58);
            }
         }
         addr58:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ && Boolean(this))
               {
               }
               addr45:
               _loc1_.paddingTop = 10;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr115);
               }
               _loc1_.percentHeight = 80;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_Group6_c(),this._CityTreasuryRentCollectorSkin_HGroup5_c(),this._CityTreasuryRentCollectorSkin_Group7_c(),this._CityTreasuryRentCollectorSkin_HGroup7_c()];
                  if(!(_loc2_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                     }
                  }
               }
               §§goto(addr115);
            }
            _loc1_.document = this;
            addr115:
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
         }
         §§goto(addr45);
      }
      
      private function _CityTreasuryRentCollectorSkin_Group6_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr68);
         }
         _loc1_.height = 40;
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_BlueBarComponent1_c(),this._CityTreasuryRentCollectorSkin_HGroup4_c()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr68);
            }
         }
         addr68:
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr54);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            addr54:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr59:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc3_)
                     {
                     }
                     _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel3_i()];
                     addr61:
                     if(_loc2_ || Boolean(this))
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                     }
                  }
               }
               addr90:
               _loc1_.document = this;
            }
            _loc1_.horizontalAlign = "center";
            if(!_loc3_)
            {
               §§goto(addr61);
            }
            §§goto(addr90);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.styleName = "InfoBarStyle";
               if(!_loc3_)
               {
                  _loc1_.maxDisplayedLines = 1;
                  if(_loc2_)
                  {
                     _loc1_.id = "headerLabel";
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr83:
                     this.headerLabel = _loc1_;
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
               §§goto(addr83);
            }
            §§goto(addr94);
         }
         BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
         addr94:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr83);
               }
               §§goto(addr68);
            }
         }
         _loc1_.height = 58;
         if(_loc2_ || _loc3_)
         {
            addr68:
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel4_i()];
            if(_loc2_)
            {
               addr75:
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr83);
            }
            _loc1_.document = this;
            addr83:
            return _loc1_;
         }
         §§goto(addr75);
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.styleName = "miniLayerFlavourTextXpresso";
               if(!_loc2_)
               {
                  _loc1_.maxDisplayedLines = 3;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "mainText";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
                  addr94:
                  this.mainText = _loc1_;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     BindingManager.executeBindings(this,"mainText",this.mainText);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Group7_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 88;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.percentWidth = 100;
               if(_loc3_ && Boolean(this))
               {
               }
               addr66:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     addr71:
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_HGroup6_c(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib6_c(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib7_c(),this._CityTreasuryRentCollectorSkin_VGroup5_c()];
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr71);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr91);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.left = 0;
            if(_loc3_)
            {
               _loc1_.right = 0;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_Rect2_c()];
            if(_loc3_ || _loc3_)
            {
               §§goto(addr91);
            }
         }
         addr91:
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_Rect2_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!_loc2_)
         {
            _loc1_.bottomLeftRadiusX = 9;
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.bottomLeftRadiusY = 9;
               if(_loc2_ && _loc2_)
               {
               }
               addr55:
               _loc1_.topLeftRadiusX = 9;
               if(!_loc2_)
               {
                  _loc1_.topLeftRadiusY = 9;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr77:
                     _loc1_.topRightRadiusX = 9;
                     if(!(_loc2_ && _loc2_))
                     {
                        _loc1_.topRightRadiusY = 9;
                        if(_loc2_ && _loc2_)
                        {
                        }
                        addr138:
                        _loc1_.initialized(this,null);
                        §§goto(addr142);
                     }
                     _loc1_.stroke = this._CityTreasuryRentCollectorSkin_SolidColorStroke1_c();
                     if(_loc3_)
                     {
                     }
                     §§goto(addr142);
                  }
                  addr125:
                  _loc1_.fill = this._CityTreasuryRentCollectorSkin_LinearGradient1_c();
                  if(_loc3_)
                  {
                     _loc1_.filters = [this._CityTreasuryRentCollectorSkin_DropShadowFilter1_c()];
                     if(_loc2_)
                     {
                     }
                     addr142:
                     return _loc1_;
                  }
                  §§goto(addr138);
               }
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
               §§goto(addr125);
            }
            _loc1_.bottomRightRadiusX = 9;
            if(_loc3_ || _loc2_)
            {
               _loc1_.bottomRightRadiusY = 9;
               if(_loc3_)
               {
                  §§goto(addr55);
               }
               §§goto(addr77);
            }
            §§goto(addr138);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr77);
         }
         §§goto(addr138);
      }
      
      private function _CityTreasuryRentCollectorSkin_SolidColorStroke1_c() : SolidColorStroke
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SolidColorStroke = new SolidColorStroke();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.color = 16777215;
            if(_loc2_)
            {
               _loc1_.alpha = 1;
               if(!_loc3_)
               {
                  _loc1_.weight = 1;
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradient = new LinearGradient();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.rotation = 90;
            if(!_loc2_)
            {
               _loc1_.entries = [this._CityTreasuryRentCollectorSkin_GradientEntry1_c(),this._CityTreasuryRentCollectorSkin_GradientEntry2_c()];
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(!_loc3_)
         {
            _loc1_.color = 16777215;
            if(_loc2_)
            {
               _loc1_.alpha = 1;
               if(_loc3_)
               {
               }
               §§goto(addr39);
            }
         }
         _loc1_.ratio = 0;
         addr39:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.color = 15790320;
            if(_loc2_ || _loc3_)
            {
               _loc1_.alpha = 1;
               if(_loc2_)
               {
               }
               §§goto(addr49);
            }
         }
         _loc1_.ratio = 1;
         addr49:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.distance = 1;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.color = 5789784;
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib6_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.dynaBmpSourceName = "infolayer_icon_info";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.top = -10;
                  if(_loc2_)
                  {
                  }
                  addr74:
                  _loc1_.document = this;
               }
               _loc1_.left = 6;
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(!_loc2_)
                     {
                        §§goto(addr74);
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib7_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "icon_clock";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.left = 48;
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.top = 12;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                  }
               }
               addr84:
               _loc1_.document = this;
            }
            §§goto(addr87);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc2_)
            {
               §§goto(addr84);
            }
         }
         addr87:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_VGroup5_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalAlign = "left";
            if(_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.height = 44;
                  if(!_loc3_)
                  {
                     _loc1_.width = 180;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
                  addr114:
                  _loc1_.document = this;
               }
               addr104:
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§goto(addr114);
                  }
               }
            }
            §§goto(addr117);
         }
         _loc1_.right = 28;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.top = 20;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel5_i(),this._CityTreasuryRentCollectorSkin_BriskImageDynaLib8_c(),this._CityTreasuryRentCollectorSkin_LocaLabel6_i()];
               if(_loc2_ || Boolean(this))
               {
                  §§goto(addr104);
               }
               addr117:
               return _loc1_;
            }
         }
         §§goto(addr114);
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel5_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc3_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_)
            {
               _loc1_.styleName = "twelveBrightBlueLeft";
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
            addr58:
            _loc1_.document = this;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
            §§goto(addr73);
         }
         _loc1_.id = "runtimeHeader";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr63:
            this.runtimeHeader = _loc1_;
            if(_loc2_ || Boolean(_loc1_))
            {
               addr73:
               BindingManager.executeBindings(this,"runtimeHeader",this.runtimeHeader);
            }
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _CityTreasuryRentCollectorSkin_BriskImageDynaLib8_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_ || _loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel6_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.styleName = "seventeenBrightBlueLeft";
               if(!_loc3_)
               {
                  _loc1_.id = "runtimeLabel";
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc3_)
                        {
                           _loc1_.document = this;
                           if(_loc3_)
                           {
                           }
                           addr78:
                           BindingManager.executeBindings(this,"runtimeLabel",this.runtimeLabel);
                        }
                        §§goto(addr84);
                     }
                  }
               }
            }
         }
         this.runtimeLabel = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr84:
         return _loc1_;
      }
      
      private function _CityTreasuryRentCollectorSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc3_)
            {
            }
            addr71:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  _loc1_.document = this;
               }
            }
            §§goto(addr79);
         }
         _loc1_.horizontalAlign = "center";
         if(_loc3_)
         {
            _loc1_.percentWidth = 95;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 80;
               if(_loc3_)
               {
               }
               §§goto(addr79);
            }
            _loc1_.mxmlContent = [this._CityTreasuryRentCollectorSkin_LocaLabel7_i()];
            if(_loc3_)
            {
            }
            addr79:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _CityTreasuryRentCollectorSkin_LocaLabel7_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         _loc1_.styleName = "miniLayerFlavourTextXpresso";
         if(_loc2_)
         {
            _loc1_.maxDisplayedLines = 4;
            if(_loc2_)
            {
               _loc1_.id = "extraText";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                        §§goto(addr68);
                     }
                  }
                  §§goto(addr78);
               }
            }
            addr68:
            _loc1_.document = this;
            if(!(_loc3_ && _loc2_))
            {
               addr78:
               this.extraText = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr89);
            }
            BindingManager.executeBindings(this,"extraText",this.extraText);
            addr89:
            return _loc1_;
         }
         §§goto(addr78);
      }
      
      public function ___CityTreasuryRentCollectorSkin_SparkSkin1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.handleCreationComplete(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bigItemBg() : BriskImageDynaLib
      {
         return this._693351384bigItemBg;
      }
      
      public function set bigItemBg(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._693351384bigItemBg;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._693351384bigItemBg = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemBg",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get bigItemGroup() : Group
      {
         return this._1138409996bigItemGroup;
      }
      
      public function set bigItemGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1138409996bigItemGroup;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1138409996bigItemGroup = param1;
         if(!_loc3_)
         {
            §§goto(addr54);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get buttonIcon() : BriskImageDynaLib
      {
         return this._358215371buttonIcon;
      }
      
      public function set buttonIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._358215371buttonIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this._358215371buttonIcon = param1;
         if(_loc3_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonIcon",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get extraText() : LocaLabel
      {
         return this._253311651extraText;
      }
      
      public function set extraText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._253311651extraText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"extraText",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._253311651extraText = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
      
      [Bindable(event="propertyChange")]
      public function get headerLabel() : LocaLabel
      {
         return this._1166031975headerLabel;
      }
      
      public function set headerLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1166031975headerLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1166031975headerLabel = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     §§goto(addr55);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get mainText() : LocaLabel
      {
         return this._8439162mainText;
      }
      
      public function set mainText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._8439162mainText;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._8439162mainText = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get packGfx() : BriskImageDynaLib
      {
         return this._807087456packGfx;
      }
      
      public function set packGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._807087456packGfx;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._807087456packGfx = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packGfx",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get packIconGfx() : BriskImageDynaLib
      {
         return this._979153895packIconGfx;
      }
      
      public function set packIconGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._979153895packIconGfx;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._979153895packIconGfx = param1;
                  if(_loc4_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packIconGfx",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1481293013priceLabel;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1481293013priceLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLine() : Rect
      {
         return this._2125985571priceLine;
      }
      
      public function set priceLine(param1:Rect) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._2125985571priceLine;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._2125985571priceLine = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLine",_loc2_,param1));
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseButton() : MultistateButton
      {
         return this._1082037139purchaseButton;
      }
      
      public function set purchaseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1082037139purchaseButton;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._1082037139purchaseButton = param1;
                  if(_loc4_)
                  {
                  }
                  addr60:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseLabel() : LocaLabel
      {
         return this._1341947277purchaseLabel;
      }
      
      public function set purchaseLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1341947277purchaseLabel;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1341947277purchaseLabel = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseLabel",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get runtimeHeader() : LocaLabel
      {
         return this._797549435runtimeHeader;
      }
      
      public function set runtimeHeader(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._797549435runtimeHeader;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr63);
         }
         this._797549435runtimeHeader = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || Boolean(param1))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runtimeHeader",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get runtimeLabel() : LocaLabel
      {
         return this._1917511164runtimeLabel;
      }
      
      public function set runtimeLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1917511164runtimeLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1917511164runtimeLabel = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runtimeLabel",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CityTreasuryContentComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CityTreasuryContentComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr62:
      }
   }
}

