package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoTownHallComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _800887486flavourText:LocaLabel;
      
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoTownHallComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.mxmlContent = [this._FieldInfoTownHallComponentSkin_VGroup1_c(),this._FieldInfoTownHallComponentSkin_VGroup2_c()];
                  if(_loc1_)
                  {
                  }
               }
               this.currentState = "normal";
               if(_loc2_)
               {
               }
            }
            §§goto(addr88);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr88:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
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
            this.__moduleFactoryInitialized = true;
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
      
      private function _FieldInfoTownHallComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
               }
            }
            _loc1_.mxmlContent = [this._FieldInfoTownHallComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoTownHallComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoTownHallComponentSkin_BriskImageDynaLib3_c()];
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               §§goto(addr69);
            }
         }
         addr69:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_top";
         if(!_loc2_)
         {
            _loc1_.width = 227;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr69);
         }
         _loc1_.height = 12;
         if(!(_loc2_ && _loc3_))
         {
            addr69:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr74);
         }
         addr74:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr84);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_middle";
         if(_loc2_)
         {
            _loc1_.width = 227;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
         }
         _loc1_.document = this;
         addr84:
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.width = 227;
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr74:
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
            _loc1_.height = 27;
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr74);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.top = 12;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 226;
               if(!_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                     _loc1_.gap = 5;
                     if(!_loc2_)
                     {
                        _loc1_.verticalAlign = "top";
                        if(!(_loc2_ && _loc2_))
                        {
                           _loc1_.horizontalAlign = "center";
                           if(_loc2_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                     _loc1_.bottom = 27;
                     if(_loc2_)
                     {
                     }
                  }
                  addr98:
                  _loc1_.document = this;
               }
               addr93:
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     §§goto(addr98);
                  }
               }
            }
            return _loc1_;
         }
         _loc1_.mxmlContent = [this._FieldInfoTownHallComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoTownHallComponentSkin_VGroup3_c()];
         if(!_loc2_)
         {
            §§goto(addr93);
         }
         §§goto(addr98);
      }
      
      private function _FieldInfoTownHallComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc2_)
         {
            _loc1_.id = "headerComponent";
            if(_loc3_)
            {
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
            }
            §§goto(addr64);
         }
         this.headerComponent = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         }
         addr64:
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "top";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.width = 226;
                  if(_loc3_ || _loc2_)
                  {
                  }
                  §§goto(addr104);
               }
               §§goto(addr91);
            }
            _loc1_.gap = 2;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._FieldInfoTownHallComponentSkin_LocaLabel1_i(),this._FieldInfoTownHallComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoTownHallComponentSkin_Group1_c(),this._FieldInfoTownHallComponentSkin_LocaLabel2_i(),this._FieldInfoTownHallComponentSkin_Group2_c(),this._FieldInfoTownHallComponentSkin_TimerBarComponent1_i()];
               if(!(_loc2_ && Boolean(this)))
               {
                  addr91:
                  if(!_loc1_.document)
                  {
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                  }
               }
               §§goto(addr104);
            }
         }
         _loc1_.document = this;
         addr104:
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.width = 207;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_ || _loc2_)
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc3_)
                  {
                     _loc1_.id = "infoLabel";
                     if(_loc3_ || _loc2_)
                     {
                     }
                  }
                  addr79:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr94);
            }
            addr89:
            this.infoLabel = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr79);
            }
            addr94:
            BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
            return _loc1_;
         }
         §§goto(addr89);
      }
      
      private function _FieldInfoTownHallComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
            }
            _loc1_.id = "splitter";
            §§goto(addr34);
         }
         _loc1_.dynaBmpSourceName = "infolayer_divider_new";
         if(!(_loc3_ && _loc3_))
         {
            addr34:
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.splitter = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr83:
                  BindingManager.executeBindings(this,"splitter",this.splitter);
               }
            }
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _FieldInfoTownHallComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 2;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.styleName = "infoLabel";
            if(!_loc2_)
            {
               _loc1_.width = 207;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.maxDisplayedLines = 6;
                  if(!_loc2_)
                  {
                     _loc1_.id = "flavourText";
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     §§goto(addr90);
                  }
                  §§goto(addr84);
               }
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr69:
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
                  addr79:
                  this.flavourText = _loc1_;
                  if(_loc3_)
                  {
                     addr84:
                     BindingManager.executeBindings(this,"flavourText",this.flavourText);
                     §§goto(addr90);
                  }
               }
               addr90:
               return _loc1_;
            }
            §§goto(addr84);
         }
         §§goto(addr79);
      }
      
      private function _FieldInfoTownHallComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.height = 4;
            if(_loc2_ || Boolean(this))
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
         return _loc1_;
      }
      
      private function _FieldInfoTownHallComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc2_)
         {
            _loc1_.showBoostButton = false;
            if(_loc2_)
            {
               _loc1_.width = 181;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.id = "harvestProgress";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_ || _loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            this.harvestProgress = _loc1_;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr89);
         }
         BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
         addr89:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get flavourText() : LocaLabel
      {
         return this._800887486flavourText;
      }
      
      public function set flavourText(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._800887486flavourText;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._800887486flavourText = param1;
                  if(_loc4_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"flavourText",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get harvestProgress() : TimerBarComponent
      {
         return this._1255241910harvestProgress;
      }
      
      public function set harvestProgress(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1255241910harvestProgress;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1255241910harvestProgress = param1;
                  if(!(_loc3_ && Boolean(param1)))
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : InfoLayerHeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:InfoLayerHeaderComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1449269008headerComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._1449269008headerComponent = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1213523686infoLabel = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get splitter() : BriskImageDynaLib
      {
         return this._1926588729splitter;
      }
      
      public function set splitter(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1926588729splitter;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
            }
            §§goto(addr62);
         }
         this._1926588729splitter = param1;
         if(!(_loc4_ && _loc3_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr62:
            return;
         }
         §§goto(addr54);
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FieldInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FieldInfoComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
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
            if(!(_loc4_ && Boolean(this)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr62:
      }
   }
}

