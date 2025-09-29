package net.bigpoint.cityrama.view.cityTreasury.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import net.bigpoint.cityrama.view.cityTreasury.ui.components.CityTreasuryContentComponent;
   import net.bigpoint.cityrama.view.common.components.BlueBarComponent;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.DebossedBackgroundComponent;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class CityTreasuryCashForActionSkin extends SparkSkin
   {
      private var _693351384bigItemBg:BriskImageDynaLib;
      
      private var _1138409996bigItemGroup:Group;
      
      private var _1166031975headerLabel:LocaLabel;
      
      private var _8439162mainText:LocaLabel;
      
      private var _807087456packGfx:BriskImageDynaLib;
      
      private var _1082037139purchaseButton:MultistateButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:CityTreasuryContentComponent;
      
      public function CityTreasuryCashForActionSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc2_)
               {
               }
            }
            this.percentWidth = 100;
            if(_loc1_)
            {
               this.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            §§goto(addr72);
         }
         this.mxmlContent = [this._CityTreasuryCashForActionSkin_HGroup1_c()];
         addr72:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(param1))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      private function _CityTreasuryCashForActionSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.gap = 3;
                  if(!_loc3_)
                  {
                     _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_VGroup1_c(),this._CityTreasuryCashForActionSkin_Group2_c()];
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr75);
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
      
      private function _CityTreasuryCashForActionSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_Group1_i()];
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               addr81:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr81);
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_BriskImageDynaLib1_i(),this._CityTreasuryCashForActionSkin_HGroup2_c()];
            if(_loc3_)
            {
               _loc1_.id = "bigItemGroup";
               if(_loc3_)
               {
               }
               §§goto(addr84);
            }
            addr68:
            this.bigItemGroup = _loc1_;
            if(!(_loc2_ && Boolean(this)))
            {
               addr78:
               BindingManager.executeBindings(this,"bigItemGroup",this.bigItemGroup);
            }
            §§goto(addr84);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc2_)
               {
               }
               addr84:
               return _loc1_;
            }
            §§goto(addr78);
         }
         §§goto(addr68);
      }
      
      private function _CityTreasuryCashForActionSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "special_cardboard_big";
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "bigItemBg";
                  if(_loc2_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.bigItemBg = _loc1_;
               if(_loc2_ || Boolean(this))
               {
               }
            }
            BindingManager.executeBindings(this,"bigItemBg",this.bigItemBg);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_HGroup2_c() : HGroup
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
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr90:
                  _loc1_.document = this;
               }
               addr56:
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_BriskImageDynaLib2_i()];
                  if(!(_loc3_ && _loc3_))
                  {
                     addr80:
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                           §§goto(addr90);
                        }
                     }
                  }
               }
            }
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc2_))
            {
               §§goto(addr56);
            }
            §§goto(addr80);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_goodRebuyPopup";
            if(_loc2_)
            {
               _loc1_.id = "packGfx";
               if(_loc2_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
            §§goto(addr53);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr53:
            this.packGfx = _loc1_;
            if(!_loc3_)
            {
               addr58:
               BindingManager.executeBindings(this,"packGfx",this.packGfx);
            }
            addr64:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _CityTreasuryCashForActionSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.height = 310;
               if(_loc2_)
               {
               }
               §§goto(addr76);
            }
            §§goto(addr73);
         }
         _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_DebossedBackgroundComponent1_c(),this._CityTreasuryCashForActionSkin_VGroup2_c()];
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  addr73:
                  _loc1_.document = this;
                  §§goto(addr76);
               }
            }
         }
         addr76:
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_DebossedBackgroundComponent1_c() : DebossedBackgroundComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DebossedBackgroundComponent = new DebossedBackgroundComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 98;
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr105:
                  _loc1_.document = this;
               }
               _loc1_.paddingTop = 10;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.percentWidth = 95;
                  if(_loc3_)
                  {
                     _loc1_.percentHeight = 80;
                     if(_loc3_)
                     {
                     }
                     addr100:
                     if(!_loc1_.document)
                     {
                        if(_loc3_)
                        {
                           §§goto(addr105);
                        }
                     }
                  }
               }
            }
            _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_Group3_c(),this._CityTreasuryCashForActionSkin_HGroup4_c(),this._CityTreasuryCashForActionSkin_MultistateButton1_i()];
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§goto(addr100);
            }
            §§goto(addr105);
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.height = 40;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_BlueBarComponent1_c(),this._CityTreasuryCashForActionSkin_HGroup3_c()];
                  if(_loc2_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || Boolean(_loc1_))
                        {
                           _loc1_.document = this;
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_BlueBarComponent1_c() : BlueBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BlueBarComponent = new BlueBarComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            addr58:
            _loc1_.document = this;
            §§goto(addr61);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc3_ && Boolean(this)))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr61:
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _CityTreasuryCashForActionSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.percentWidth = 90;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(!_loc3_)
                  {
                     _loc1_.verticalAlign = "middle";
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
                  addr85:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
                  §§goto(addr98);
               }
            }
            _loc1_.document = this;
            addr98:
            return _loc1_;
         }
         _loc1_.horizontalAlign = "center";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_LocaLabel1_i()];
            if(!_loc3_)
            {
               §§goto(addr85);
            }
         }
         §§goto(addr85);
      }
      
      private function _CityTreasuryCashForActionSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
            }
            §§goto(addr89);
         }
         _loc1_.styleName = "InfoBarStyle";
         if(!_loc2_)
         {
            _loc1_.maxDisplayedLines = 1;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.id = "headerLabel";
               if(_loc3_ || Boolean(this))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                        _loc1_.document = this;
                        if(_loc3_ || _loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
            }
            addr89:
            this.headerLabel = _loc1_;
            if(_loc3_ || _loc2_)
            {
               addr99:
               BindingManager.executeBindings(this,"headerLabel",this.headerLabel);
            }
            return _loc1_;
         }
         §§goto(addr99);
      }
      
      private function _CityTreasuryCashForActionSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(!_loc2_)
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 95;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  _loc1_.mxmlContent = [this._CityTreasuryCashForActionSkin_LocaLabel2_i()];
                  addr57:
                  if(_loc3_ || _loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  §§goto(addr89);
               }
               _loc1_.document = this;
               addr89:
               return _loc1_;
            }
         }
         _loc1_.percentHeight = 100;
         if(_loc2_)
         {
         }
         §§goto(addr57);
      }
      
      private function _CityTreasuryCashForActionSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.styleName = "miniLayerFlavourTextXpresso";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.maxDisplayedLines = 6;
                  if(_loc2_)
                  {
                  }
                  addr57:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  this.mainText = _loc1_;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               _loc1_.id = "mainText";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  §§goto(addr57);
               }
            }
            §§goto(addr90);
         }
         BindingManager.executeBindings(this,"mainText",this.mainText);
         addr90:
         return _loc1_;
      }
      
      private function _CityTreasuryCashForActionSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:MultistateButton = new MultistateButton();
         if(_loc2_)
         {
            _loc1_.width = 188;
            if(_loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.id = "purchaseButton";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr53);
               }
            }
            §§goto(addr58);
         }
         addr53:
         _loc1_.document = this;
         if(_loc2_)
         {
            addr58:
            this.purchaseButton = _loc1_;
            if(!_loc3_)
            {
               BindingManager.executeBindings(this,"purchaseButton",this.purchaseButton);
            }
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
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr53:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemBg",_loc2_,param1));
                  }
               }
            }
            §§goto(addr72);
         }
         this._693351384bigItemBg = param1;
         if(!_loc4_)
         {
            §§goto(addr53);
         }
         addr72:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr55:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bigItemGroup",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._1138409996bigItemGroup = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr49);
         }
         §§goto(addr55);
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._1166031975headerLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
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
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._8439162mainText = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"mainText",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get packGfx() : BriskImageDynaLib
      {
         return this._807087456packGfx;
      }
      
      public function set packGfx(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._807087456packGfx;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._807087456packGfx = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"packGfx",_loc2_,param1));
            }
         }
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
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1082037139purchaseButton = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"purchaseButton",_loc2_,param1));
         addr72:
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
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr72:
      }
   }
}

