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
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.BuildCostsComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.SecurityStatusComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerEmergencyComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1075436389buildCostsComponent:BuildCostsComponent;
      
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _698432686securityStatus:SecurityStatusComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerEmergencyComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               §§goto(addr78);
            }
         }
         this.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_VGroup1_c(),this._FieldInfoLayerEmergencyComponentSkin_VGroup2_c()];
         if(!_loc2_)
         {
            this.currentState = "normal";
            if(_loc2_)
            {
            }
            §§goto(addr78);
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr78:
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
            }
            §§goto(addr28);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
            {
               return;
            }
         }
         addr28:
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
      
      private function _FieldInfoLayerEmergencyComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr69);
            }
         }
         _loc1_.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib3_c()];
         if(_loc2_ || _loc2_)
         {
            §§goto(addr69);
         }
         addr69:
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr77);
            }
            _loc1_.width = 227;
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr77);
         }
         _loc1_.height = 12;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  _loc1_.document = this;
               }
            }
         }
         addr77:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc2_)
               {
               }
               §§goto(addr61);
            }
         }
         _loc1_.width = 227;
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         addr61:
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         addr79:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(!_loc2_)
               {
                  _loc1_.width = 227;
                  if(!_loc2_)
                  {
                     _loc1_.height = 27;
                     if(_loc3_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_)
                           {
                           }
                        }
                     }
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.top = 12;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 226;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  addr83:
                  _loc1_.bottom = 27;
                  if(_loc2_)
                  {
                     _loc1_.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerEmergencyComponentSkin_VGroup3_c()];
                     if(!_loc3_)
                     {
                        addr97:
                        if(!_loc1_.document)
                        {
                           if(_loc3_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr105);
               }
               _loc1_.document = this;
               addr105:
               return _loc1_;
            }
            _loc1_.gap = 8;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_)
               {
               }
               §§goto(addr97);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc3_))
         {
            §§goto(addr83);
         }
         §§goto(addr97);
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || _loc2_)
            {
            }
            addr63:
            this.headerComponent = _loc1_;
            if(_loc2_ || _loc2_)
            {
               BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               addr79:
               return _loc1_;
            }
         }
         §§goto(addr63);
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr92);
            }
            §§goto(addr57);
         }
         _loc1_.width = 226;
         if(_loc3_)
         {
            addr57:
            _loc1_.gap = 2;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_LocaLabel1_i(),this._FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerEmergencyComponentSkin_Group1_c(),this._FieldInfoLayerEmergencyComponentSkin_VGroup4_c()];
               if(_loc3_ || _loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr92);
                     }
                  }
               }
            }
            §§goto(addr92);
         }
         addr92:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || _loc3_)
         {
            _loc1_.width = 207;
            if(_loc3_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr74);
               }
               _loc1_.id = "infoLabel";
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
            §§goto(addr84);
         }
         this.infoLabel = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
            §§goto(addr74);
         }
         addr74:
         _loc1_.document = this;
         if(_loc3_)
         {
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_)
               {
               }
            }
            _loc1_.id = "splitter";
            if(_loc2_)
            {
            }
            §§goto(addr75);
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               §§goto(addr75);
            }
            §§goto(addr69);
         }
         this.splitter = _loc1_;
         if(_loc3_)
         {
            addr69:
            BindingManager.executeBindings(this,"splitter",this.splitter);
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 4;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr44);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
            }
         }
         addr44:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.gap = 8;
            if(_loc2_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_ && _loc3_)
               {
               }
               addr67:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr75);
            }
            §§goto(addr72);
         }
         _loc1_.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_Group2_c(),this._FieldInfoLayerEmergencyComponentSkin_TimerBarComponent1_i()];
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr67);
         }
         addr72:
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerEmergencyComponentSkin_SecurityStatusComponent1_i(),this._FieldInfoLayerEmergencyComponentSkin_BuildCostsComponent1_i()];
            if(!(_loc2_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && Boolean(_loc1_)))
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_SecurityStatusComponent1_i() : SecurityStatusComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SecurityStatusComponent = new SecurityStatusComponent();
         if(_loc3_ || _loc3_)
         {
            _loc1_.visible = false;
            if(_loc3_)
            {
               _loc1_.includeInLayout = false;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "securityStatus";
                  if(_loc3_ || Boolean(_loc1_))
                  {
                  }
                  §§goto(addr100);
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc3_)
               {
                  _loc1_.document = this;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  §§goto(addr100);
               }
            }
            this.securityStatus = _loc1_;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr100);
         }
         BindingManager.executeBindings(this,"securityStatus",this.securityStatus);
         addr100:
         return _loc1_;
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_BuildCostsComponent1_i() : BuildCostsComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildCostsComponent = new BuildCostsComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.visible = false;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.includeInLayout = false;
               if(_loc2_)
               {
                  _loc1_.id = "buildCostsComponent";
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr83:
                  this.buildCostsComponent = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            §§goto(addr88);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(this))
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
               addr88:
               BindingManager.executeBindings(this,"buildCostsComponent",this.buildCostsComponent);
               §§goto(addr94);
            }
            addr94:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _FieldInfoLayerEmergencyComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.showBoostButton = false;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.width = 181;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.id = "harvestProgress";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     addr78:
                     this.harvestProgress = _loc1_;
                     if(_loc2_)
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
            _loc1_.document = this;
            if(_loc2_ || Boolean(_loc1_))
            {
               §§goto(addr78);
            }
         }
         BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
         addr89:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get buildCostsComponent() : BuildCostsComponent
      {
         return this._1075436389buildCostsComponent;
      }
      
      public function set buildCostsComponent(param1:BuildCostsComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1075436389buildCostsComponent;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this._1075436389buildCostsComponent = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_ && _loc3_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildCostsComponent",_loc2_,param1));
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get harvestProgress() : TimerBarComponent
      {
         return this._1255241910harvestProgress;
      }
      
      public function set harvestProgress(param1:TimerBarComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1255241910harvestProgress;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1255241910harvestProgress = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1449269008headerComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr63);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
                  this._1213523686infoLabel = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get securityStatus() : SecurityStatusComponent
      {
         return this._698432686securityStatus;
      }
      
      public function set securityStatus(param1:SecurityStatusComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._698432686securityStatus;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._698432686securityStatus = param1;
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityStatus",_loc2_,param1));
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get splitter() : BriskImageDynaLib
      {
         return this._1926588729splitter;
      }
      
      public function set splitter(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926588729splitter;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1926588729splitter = param1;
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(param1))
            {
               §§goto(addr65);
            }
         }
         addr73:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

