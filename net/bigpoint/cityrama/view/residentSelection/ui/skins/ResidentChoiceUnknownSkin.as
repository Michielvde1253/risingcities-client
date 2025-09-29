package net.bigpoint.cityrama.view.residentSelection.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.MultistateButton;
   import net.bigpoint.cityrama.view.residentSelection.ui.components.ResidentChoiceDetailComponent;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class ResidentChoiceUnknownSkin extends SparkSkin implements IStateClient2
   {
      private var _1022398728actionButton:MultistateButton;
      
      private var _1332194002background:BriskImageDynaLib;
      
      private var _838788151currencyAmount:LocaLabel;
      
      private var _177936123infoText:LocaLabel;
      
      private var _1259807996levelAmount:LocaLabel;
      
      private var _1656559075levelIcon:BriskImageDynaLib;
      
      private var _865336879needIcon:BriskImageDynaLib;
      
      private var _311416662residentType:LocaLabel;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:ResidentChoiceDetailComponent;
      
      public function ResidentChoiceUnknownSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
               states = [new State({
                  "name":"up",
                  "overrides":[]
               }),new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"over",
                  "overrides":[]
               }),new State({
                  "name":"down",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
               addr67:
            }
            this.mxmlContent = [this._ResidentChoiceUnknownSkin_VGroup1_c()];
            if(_loc1_ || _loc2_)
            {
               this.currentState = "up";
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr67);
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
            }
         }
         this.__moduleFactoryInitialized = true;
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super.initialize();
         }
      }
      
      private function _ResidentChoiceUnknownSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_Group1_c(),this._ResidentChoiceUnknownSkin_Group4_c()];
            addr72:
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr106);
            }
            §§goto(addr103);
         }
         _loc1_.percentHeight = 100;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = -5;
            if(_loc3_)
            {
            }
            addr103:
            _loc1_.document = this;
            §§goto(addr106);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_ && _loc2_)
            {
            }
            addr106:
            return _loc1_;
         }
         §§goto(addr72);
      }
      
      private function _ResidentChoiceUnknownSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 286;
            if(_loc2_ || Boolean(this))
            {
            }
            addr62:
            _loc1_.document = this;
            §§goto(addr65);
         }
         _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_BriskImageDynaLib1_i(),this._ResidentChoiceUnknownSkin_VGroup2_c()];
         if(!(_loc3_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr65:
            return _loc1_;
         }
         §§goto(addr62);
      }
      
      private function _ResidentChoiceUnknownSkin_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaBmpSourceName = "playcard_inactive";
            if(!_loc3_)
            {
               _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "background";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr78:
                  this.background = _loc1_;
                  if(_loc2_ || _loc2_)
                  {
                     addr88:
                     BindingManager.executeBindings(this,"background",this.background);
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  §§goto(addr88);
               }
               §§goto(addr78);
            }
            §§goto(addr94);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr78);
         }
         addr94:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.width = 155;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.top = 130;
         if(_loc3_)
         {
            _loc1_.left = 28;
            if(_loc3_)
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
               }
               addr79:
               _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_Group2_c(),this._ResidentChoiceUnknownSkin_Group3_c(),this._ResidentChoiceUnknownSkin_HGroup1_c(),this._ResidentChoiceUnknownSkin_HGroup3_c()];
               if(_loc3_)
               {
               }
               §§goto(addr97);
            }
            §§goto(addr92);
         }
         _loc1_.bottom = 26;
         if(!_loc2_)
         {
            _loc1_.right = 28;
            if(_loc3_ || _loc3_)
            {
               §§goto(addr79);
            }
            addr92:
            if(!_loc1_.document)
            {
               if(!_loc2_)
               {
                  §§goto(addr97);
               }
            }
            §§goto(addr97);
         }
         addr97:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 29;
            if(_loc2_)
            {
            }
            §§goto(addr51);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_LocaLabel1_i()];
            if(_loc2_)
            {
            }
            §§goto(addr48);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               addr48:
               _loc1_.document = this;
               §§goto(addr51);
            }
         }
         addr51:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.styleName = "residentName";
            if(_loc2_ || _loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.verticalCenter = 2;
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.id = "residentType";
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr88:
                     _loc1_.document = this;
                     if(!_loc3_)
                     {
                        addr93:
                        this.residentType = _loc1_;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
               BindingManager.executeBindings(this,"residentType",this.residentType);
            }
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr88);
            }
         }
         §§goto(addr93);
      }
      
      private function _ResidentChoiceUnknownSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || _loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.height = 38;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_LocaLabel2_i()];
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr74);
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc2_)
         {
            _loc1_.styleName = "residentInfo";
            if(!_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_)
               {
               }
               §§goto(addr77);
            }
         }
         _loc1_.maxHeight = 24;
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalCenter = 1;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr94);
         }
         _loc1_.id = "infoText";
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr94);
         }
         addr77:
         _loc1_.document = this;
         if(_loc3_ || Boolean(_loc1_))
         {
            addr94:
            this.infoText = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            §§goto(addr110);
         }
         BindingManager.executeBindings(this,"infoText",this.infoText);
         addr110:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(!_loc3_)
         {
            _loc1_.height = 40;
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         _loc1_.width = 155;
         if(_loc2_)
         {
            addr43:
            _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_HGroup2_c(),this._ResidentChoiceUnknownSkin_VGroup3_c()];
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr65);
            }
            _loc1_.document = this;
            §§goto(addr65);
         }
         addr65:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_HGroup2_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_BriskImageDynaLib2_i()];
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr65);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr65);
            }
         }
         addr65:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaBmpSourceName = "layer_needs_icon";
            if(!_loc2_)
            {
               _loc1_.dynaLibName = "gui_resources_icons";
               if(_loc3_)
               {
                  _loc1_.id = "needIcon";
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr79);
               }
            }
            addr74:
            this.needIcon = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr79);
            }
            addr79:
            BindingManager.executeBindings(this,"needIcon",this.needIcon);
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _ResidentChoiceUnknownSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.horizontalAlign = "right";
               if(_loc3_)
               {
                  §§goto(addr69);
               }
            }
            §§goto(addr81);
         }
         addr69:
         _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_LocaLabel3_i()];
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr81:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         addr89:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_LocaLabel3_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc3_ || _loc2_)
            {
            }
            addr64:
            _loc1_.document = this;
            if(_loc3_ || _loc2_)
            {
               addr74:
               this.currencyAmount = _loc1_;
               if(_loc3_)
               {
                  BindingManager.executeBindings(this,"currencyAmount",this.currencyAmount);
               }
            }
            §§goto(addr85);
         }
         _loc1_.text = " --";
         if(!_loc2_)
         {
            _loc1_.id = "currencyAmount";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  addr85:
                  return _loc1_;
               }
               §§goto(addr74);
            }
         }
         §§goto(addr64);
      }
      
      private function _ResidentChoiceUnknownSkin_HGroup3_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.height = 34;
            if(_loc3_ || _loc3_)
            {
               _loc1_.width = 155;
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_HGroup4_c(),this._ResidentChoiceUnknownSkin_VGroup4_c()];
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!_loc2_)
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
      
      private function _ResidentChoiceUnknownSkin_HGroup4_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.verticalAlign = "middle";
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_BriskImageDynaLib3_i()];
               if(_loc2_)
               {
               }
            }
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr70);
            }
         }
         addr70:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_popups_resSelectionPopup";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "icon_buildinglevel";
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
         }
         _loc1_.id = "levelIcon";
         if(!_loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
               §§goto(addr69);
            }
            §§goto(addr64);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr64);
         }
         addr64:
         this.levelIcon = _loc1_;
         if(_loc3_)
         {
            addr69:
            BindingManager.executeBindings(this,"levelIcon",this.levelIcon);
         }
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.verticalAlign = "middle";
               if(!_loc3_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_)
                  {
                  }
                  addr75:
                  _loc1_.document = this;
               }
               _loc1_.horizontalAlign = "right";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_LocaLabel4_i()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr75);
            }
         }
         addr78:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_LocaLabel4_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.styleName = "residentNumbers";
            if(_loc2_)
            {
               _loc1_.text = " --";
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "levelAmount";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr89);
               }
            }
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr89);
            }
         }
         this.levelAmount = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            BindingManager.executeBindings(this,"levelAmount",this.levelAmount);
         }
         addr89:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.horizontalCenter = 0;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.mxmlContent = [this._ResidentChoiceUnknownSkin_MultistateButton1_i()];
               if(_loc3_)
               {
               }
               §§goto(addr68);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr68);
         }
         _loc1_.document = this;
         addr68:
         return _loc1_;
      }
      
      private function _ResidentChoiceUnknownSkin_MultistateButton1_i() : MultistateButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MultistateButton = new MultistateButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 205;
            if(!_loc2_)
            {
               _loc1_.enabled = false;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr67);
            }
            _loc1_.id = "actionButton";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr67);
                  }
                  addr67:
                  _loc1_.document = this;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            addr94:
            BindingManager.executeBindings(this,"actionButton",this.actionButton);
            return _loc1_;
         }
         this.actionButton = _loc1_;
         if(_loc2_ && Boolean(_loc1_))
         {
         }
         §§goto(addr67);
      }
      
      [Bindable(event="propertyChange")]
      public function get actionButton() : MultistateButton
      {
         return this._1022398728actionButton;
      }
      
      public function set actionButton(param1:MultistateButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1022398728actionButton;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._1022398728actionButton = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"actionButton",_loc2_,param1));
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get background() : BriskImageDynaLib
      {
         return this._1332194002background;
      }
      
      public function set background(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1332194002background;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1332194002background = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"background",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get currencyAmount() : LocaLabel
      {
         return this._838788151currencyAmount;
      }
      
      public function set currencyAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._838788151currencyAmount;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._838788151currencyAmount = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!_loc4_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currencyAmount",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get infoText() : LocaLabel
      {
         return this._177936123infoText;
      }
      
      public function set infoText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._177936123infoText;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
               addr59:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     addr65:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoText",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._177936123infoText = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            §§goto(addr59);
         }
         §§goto(addr65);
      }
      
      [Bindable(event="propertyChange")]
      public function get levelAmount() : LocaLabel
      {
         return this._1259807996levelAmount;
      }
      
      public function set levelAmount(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1259807996levelAmount;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1259807996levelAmount = param1;
                  if(_loc4_ || Boolean(_loc2_))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelAmount",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get levelIcon() : BriskImageDynaLib
      {
         return this._1656559075levelIcon;
      }
      
      public function set levelIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1656559075levelIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1656559075levelIcon = param1;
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
            §§goto(addr51);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"levelIcon",_loc2_,param1));
         addr51:
      }
      
      [Bindable(event="propertyChange")]
      public function get needIcon() : BriskImageDynaLib
      {
         return this._865336879needIcon;
      }
      
      public function set needIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._865336879needIcon;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._865336879needIcon = param1;
                  if(_loc3_)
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
            §§goto(addr50);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"needIcon",_loc2_,param1));
         addr50:
      }
      
      [Bindable(event="propertyChange")]
      public function get residentType() : LocaLabel
      {
         return this._311416662residentType;
      }
      
      public function set residentType(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._311416662residentType;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._311416662residentType = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentType",_loc2_,param1));
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : ResidentChoiceDetailComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:ResidentChoiceDetailComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
         }
      }
   }
}

