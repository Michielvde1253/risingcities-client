package net.bigpoint.cityrama.view.cityTreasury.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.SolidColor;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.common.components.RewardItemRenderer;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.primitives.Rect;
   import spark.skins.SparkSkin;
   
   public class CityTreasuryExternalPackSkin extends SparkSkin
   {
      private var _693351384bigItemBg:BriskImageDynaLib;
      
      private var _1138409996bigItemGroup:Group;
      
      private var _358215371buttonIcon:BriskImageDynaLib;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _1524129570packContentList:List;
      
      private var _807087456packGfx:BriskImageDynaLib;
      
      private var _979153895packIconGfx:BriskImageDynaLib;
      
      private var _1481293013priceLabel:LocaLabel;
      
      private var _2125985571priceLine:Rect;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var _1341947277purchaseLabel:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CityTreasuryContentComponent;
      
      public function CityTreasuryExternalPackSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(!_loc2_)
               {
                  this.percentWidth = 100;
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr67);
            }
            this.percentHeight = 100;
            if(_loc1_)
            {
            }
            §§goto(addr67);
         }
         this.mxmlContent = [this._CityTreasuryExternalPackSkin_HGroup1_c()];
         addr67:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     return;
                  }
               }
            }
            §§goto(addr44);
         }
         this.__moduleFactoryInitialized = true;
         addr44:
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr70);
            }
            _loc1_.gap = 3;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_VGroup1_c(),this._CityTreasuryExternalPackSkin_Group4_c()];
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               addr70:
               return _loc1_;
            }
            §§goto(addr62);
         }
         _loc1_.document = this;
         §§goto(addr62);
      }
      
      private function _CityTreasuryExternalPackSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.verticalAlign = "top";
               if(!_loc2_)
               {
                  _loc1_.gap = 0;
                  if(_loc3_)
                  {
                  }
                  addr63:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || _loc3_)
                     {
                     }
                  }
                  §§goto(addr76);
               }
            }
            §§goto(addr73);
         }
         _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_Group1_i(),this._CityTreasuryExternalPackSkin_VGroup2_c()];
         if(_loc3_)
         {
            §§goto(addr63);
         }
         addr73:
         _loc1_.document = this;
         addr76:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_BriskImageDynaLib1_i(),this._CityTreasuryExternalPackSkin_HGroup2_c(),this._CityTreasuryExternalPackSkin_BriskImageDynaLib3_i()];
            if(_loc3_)
            {
               _loc1_.id = "bigItemGroup";
               if(!_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  addr60:
                  this.bigItemGroup = _loc1_;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr71);
            }
            BindingManager.executeBindings(this,"bigItemGroup",this.bigItemGroup);
            §§goto(addr71);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr60);
         }
         addr71:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "special_cardboard_big";
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
            addr69:
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.id = "bigItemBg";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            addr74:
            this.bigItemBg = _loc1_;
            if(_loc3_ || _loc2_)
            {
               BindingManager.executeBindings(this,"bigItemBg",this.bigItemBg);
            }
            return _loc1_;
         }
         §§goto(addr69);
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         _loc1_.horizontalCenter = 0;
         if(!_loc3_)
         {
            addr46:
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               addr56:
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_BriskImageDynaLib2_i()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr88);
               }
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr85:
                  _loc1_.document = this;
                  §§goto(addr88);
               }
            }
            addr88:
            return _loc1_;
         }
         §§goto(addr56);
      }
      
      private function _CityTreasuryExternalPackSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc3_)
            {
               _loc1_.id = "packGfx";
               if(_loc3_)
               {
               }
               §§goto(addr59);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr59);
               }
               addr59:
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr74);
            }
         }
         this.packGfx = _loc1_;
         if(!_loc2_)
         {
            addr74:
            BindingManager.executeBindings(this,"packGfx",this.packGfx);
            return _loc1_;
         }
         §§goto(addr59);
      }
      
      private function _CityTreasuryExternalPackSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "packIconGfx";
               if(_loc2_ && Boolean(this))
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr69:
            this.packIconGfx = _loc1_;
            if(_loc3_)
            {
               addr74:
               BindingManager.executeBindings(this,"packIconGfx",this.packIconGfx);
            }
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _CityTreasuryExternalPackSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr51);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || Boolean(this))
         {
            addr51:
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_HGroup3_c(),this._CityTreasuryExternalPackSkin_HGroup4_c(),this._CityTreasuryExternalPackSkin_Group3_c()];
                  addr61:
                  if(_loc2_ || Boolean(this))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr92);
            }
            _loc1_.document = this;
            addr92:
            return _loc1_;
         }
         §§goto(addr61);
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 20;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.verticalAlign = "middle";
                  if(!(_loc2_ && _loc2_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
               }
               _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_LocaLabel1_i()];
               if(_loc3_)
               {
               }
               §§goto(addr86);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr86:
               _loc1_.document = this;
               §§goto(addr89);
            }
         }
         addr89:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.styleName = "miniLayerFlavourTextXpresso";
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.id = "purchaseLabel";
                  if(_loc3_)
                  {
                  }
                  addr63:
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr78:
                  BindingManager.executeBindings(this,"purchaseLabel",this.purchaseLabel);
               }
               addr73:
               this.purchaseLabel = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr78);
               }
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr63);
            }
            addr84:
            return _loc1_;
         }
         §§goto(addr73);
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_Group2_c()];
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
            }
         }
         addr84:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.minWidth = 15;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr57);
         }
         _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_LocaLabel2_i(),this._CityTreasuryExternalPackSkin_Rect1_i()];
         if(!(_loc3_ && _loc2_))
         {
            addr57:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  addr62:
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _CityTreasuryExternalPackSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.styleName = "priceTreasuryOld";
            if(_loc3_)
            {
               _loc1_.percentWidth = 100;
               if(!_loc2_)
               {
                  _loc1_.id = "priceLabel";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
            }
            this.priceLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr75);
         }
         BindingManager.executeBindings(this,"priceLabel",this.priceLabel);
         addr75:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_Rect1_i() : Rect
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Rect = new Rect();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 2;
            if(_loc2_)
            {
               _loc1_.left = 0;
               if(!_loc3_)
               {
                  _loc1_.right = 0;
                  if(_loc2_)
                  {
                  }
               }
               _loc1_.top = 4;
               if(_loc2_)
               {
               }
               addr89:
               _loc1_.initialized(this,"priceLine");
               if(_loc2_)
               {
                  addr95:
                  this.priceLine = _loc1_;
                  if(_loc2_)
                  {
                     addr100:
                     BindingManager.executeBindings(this,"priceLine",this.priceLine);
                  }
               }
               §§goto(addr106);
            }
            addr61:
            _loc1_.visible = false;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.fill = this._CityTreasuryExternalPackSkin_SolidColor1_c();
                  if(_loc3_)
                  {
                  }
                  addr106:
                  return _loc1_;
               }
               §§goto(addr89);
            }
            §§goto(addr95);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr61);
         }
         §§goto(addr100);
      }
      
      private function _CityTreasuryExternalPackSkin_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(_loc3_ || _loc2_)
         {
            _loc1_.color = 16733995;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_MultistateButton1_i(),this._CityTreasuryExternalPackSkin_BriskImageDynaLib4_i()];
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr61);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr61:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 188;
            if(_loc3_ || _loc3_)
            {
               _loc1_.id = "purchaseButton";
               if(_loc2_)
               {
               }
               §§goto(addr69);
            }
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         this.purchaseButton = _loc1_;
         if(_loc3_)
         {
            §§goto(addr69);
         }
         addr69:
         BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "buttonIcon";
            if(_loc2_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                  }
               }
               this.buttonIcon = _loc1_;
               if(_loc2_)
               {
               }
            }
            §§goto(addr79);
         }
         BindingManager.executeBindings(this,"buttonIcon",this.buttonIcon);
         addr79:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.height = 310;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_DebossedBackgroundComponent1_c(),this._CityTreasuryExternalPackSkin_VGroup3_c()];
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 98;
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            addr66:
            _loc1_.percentHeight = 80;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_Group5_c(),this._CityTreasuryExternalPackSkin_HGroup6_c(),this._CityTreasuryExternalPackSkin_HGroup7_c()];
               if(!(_loc3_ && _loc2_))
               {
                  addr94:
                  if(!_loc1_.document)
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr102);
               }
            }
            addr99:
            _loc1_.document = this;
            §§goto(addr102);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.horizontalAlign = "center";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.paddingTop = 10;
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc2_)
                  {
                  }
                  addr102:
                  return _loc1_;
               }
               §§goto(addr94);
            }
            §§goto(addr99);
         }
         §§goto(addr66);
      }
      
      private function _CityTreasuryExternalPackSkin_Group5_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.height = 40;
               if(_loc2_)
               {
               }
               addr62:
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_BlueBarComponent1_c(),this._CityTreasuryExternalPackSkin_HGroup5_c()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr62);
         }
         addr70:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr59);
         }
         _loc1_.percentHeight = 100;
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr59:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup5_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr73);
               }
            }
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
            }
         }
         addr73:
         _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_LocaLabel3_i()];
         if(_loc2_)
         {
         }
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.styleName = "InfoBarStyle";
         if(_loc2_ || _loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr78);
         }
         addr51:
         _loc1_.id = "headerLabel";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               §§goto(addr88);
            }
            §§goto(addr78);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr78:
            this.headerLabel = _loc1_;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr88);
         }
         addr88:
         BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup6_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_)
                  {
                     _loc1_.height = 80;
                     if(_loc3_)
                     {
                        _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_LocaLabel4_i()];
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourTextXpresso";
               if(_loc2_)
               {
               }
               addr57:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr84);
               }
               §§goto(addr79);
            }
            §§goto(addr74);
         }
         _loc1_.maxDisplayedLines = 6;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.id = "mainText";
            if(!(_loc2_ && Boolean(this)))
            {
               §§goto(addr57);
            }
            addr74:
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr79:
               this.mainText = _loc1_;
               if(_loc3_)
               {
               }
            }
            §§goto(addr84);
         }
         addr84:
         BindingManager.executeBindings(this,"mainText",this.mainText);
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_HGroup7_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.percentWidth = 95;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr78:
                  _loc1_.mxmlContent = [this._CityTreasuryExternalPackSkin_List1_i()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr78);
               }
               §§goto(addr98);
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr98);
         }
         _loc1_.document = this;
         addr98:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || _loc2_)
         {
            _loc1_.itemRenderer = this._CityTreasuryExternalPackSkin_ClassFactory1_c();
            if(_loc3_ || _loc2_)
            {
               _loc1_.setStyle("skinClass",CityTreasuryExternalPackListSkin);
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "packContentList";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr102);
               }
               addr86:
               this.packContentList = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr102);
            }
            BindingManager.executeBindings(this,"packContentList",this.packContentList);
            §§goto(addr102);
         }
         _loc1_.document = this;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr86);
         }
         addr102:
         return _loc1_;
      }
      
      private function _CityTreasuryExternalPackSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || _loc3_)
         {
            _loc1_.generator = RewardItemRenderer;
         }
         return _loc1_;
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr67);
         }
         this._693351384bigItemBg = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemBg",_loc2_,param1));
         addr67:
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
               if(!_loc3_)
               {
                  this._1138409996bigItemGroup = param1;
                  if(_loc4_)
                  {
                  }
                  addr55:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemGroup",_loc2_,param1));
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
      public function get buttonIcon() : BriskImageDynaLib
      {
         return this._358215371buttonIcon;
      }
      
      public function set buttonIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._358215371buttonIcon;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._358215371buttonIcon = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buttonIcon",_loc2_,param1));
         addr63:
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
               if(!_loc3_)
               {
                  this._1166031975headerLabel = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerLabel",_loc2_,param1));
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._8439162mainText;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._8439162mainText = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ || _loc3_)
               {
                  §§goto(addr60);
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get packContentList() : List
      {
         return this._1524129570packContentList;
      }
      
      public function set packContentList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1524129570packContentList;
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1524129570packContentList = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packContentList",_loc2_,param1));
         addr73:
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
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._807087456packGfx = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packGfx",_loc2_,param1));
         addr72:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packIconGfx",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._979153895packIconGfx = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get priceLabel() : LocaLabel
      {
         return this._1481293013priceLabel;
      }
      
      public function set priceLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1481293013priceLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1481293013priceLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr42:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLabel",_loc2_,param1));
               }
            }
            §§goto(addr50);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr42);
            }
         }
         addr50:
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._2125985571priceLine = param1;
                  if(!_loc4_)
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
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"priceLine",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get purchaseButton() : MultistateButton
      {
         return this._1082037139purchaseButton;
      }
      
      public function set purchaseButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1082037139purchaseButton;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1082037139purchaseButton = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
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
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1341947277purchaseLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(param1)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : CityTreasuryContentComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:CityTreasuryContentComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr55);
            }
         }
         addr63:
      }
   }
}

