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
   
   public class FieldInfoLayerScheduledDropComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerScheduledDropComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc2_))
               {
                  this.mxmlContent = [this._FieldInfoLayerScheduledDropComponentSkin_VGroup1_c(),this._FieldInfoLayerScheduledDropComponentSkin_VGroup2_c()];
                  if(_loc1_)
                  {
                  }
               }
               this.currentState = "normal";
               if(_loc1_ || _loc2_)
               {
                  states = [new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr50);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!(_loc3_ && _loc3_))
            {
               return;
            }
         }
         addr50:
         this.__moduleFactoryInitialized = true;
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
      
      private function _FieldInfoLayerScheduledDropComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.gap = 0;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib3_c()];
                  if(_loc3_)
                  {
                  }
                  §§goto(addr82);
               }
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr82);
            }
         }
         _loc1_.document = this;
         addr82:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc3_)
               {
               }
               addr58:
               _loc1_.height = 12;
               if(_loc2_ || Boolean(_loc1_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               §§goto(addr76);
            }
            _loc1_.document = this;
            addr76:
            return _loc1_;
         }
         _loc1_.width = 227;
         if(_loc2_)
         {
         }
         §§goto(addr58);
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_ || _loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc2_)
               {
                  _loc1_.width = 227;
                  if(_loc2_)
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
                        §§goto(addr74);
                     }
                  }
               }
            }
         }
         _loc1_.document = this;
         addr74:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.width = 227;
                  if(!_loc3_)
                  {
                     _loc1_.height = 27;
                     if(_loc3_ && _loc3_)
                     {
                     }
                     addr73:
                     _loc1_.document = this;
                  }
               }
               if(!_loc1_.document)
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr73);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 12;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.width = 226;
               if(_loc2_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr97);
               }
               addr66:
               _loc1_.bottom = 27;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerScheduledDropComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerScheduledDropComponentSkin_VGroup3_c()];
                  addr76:
                  if(!(_loc3_ && Boolean(this)))
                  {
                     addr97:
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           addr107:
                           _loc1_.document = this;
                        }
                     }
                     return _loc1_;
                  }
               }
               §§goto(addr107);
            }
            _loc1_.gap = 5;
            if(_loc2_)
            {
               _loc1_.verticalAlign = "top";
               if(_loc3_)
               {
               }
               §§goto(addr107);
            }
            §§goto(addr66);
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            §§goto(addr66);
         }
         §§goto(addr76);
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this.headerComponent = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr65);
            }
         }
         BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         addr65:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(_loc2_ || Boolean(this))
            {
            }
            _loc1_.mxmlContent = [this._FieldInfoLayerScheduledDropComponentSkin_LocaLabel1_i(),this._FieldInfoLayerScheduledDropComponentSkin_Group1_c(),this._FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerScheduledDropComponentSkin_Group2_c(),this._FieldInfoLayerScheduledDropComponentSkin_TimerBarComponent1_i()];
            §§goto(addr61);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.width = 226;
            if(_loc2_ || _loc2_)
            {
               _loc1_.gap = 2;
               if(_loc2_)
               {
                  §§goto(addr61);
               }
            }
            §§goto(addr98);
         }
         addr61:
         if(_loc2_ || _loc2_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ || Boolean(_loc1_))
               {
                  addr98:
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_ || _loc2_)
         {
            _loc1_.width = 207;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc2_ || Boolean(this))
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_)
                  {
                  }
                  addr88:
                  this.infoLabel = _loc1_;
                  if(!_loc3_)
                  {
                     addr93:
                     BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
                  }
               }
               addr83:
               _loc1_.document = this;
               if(_loc2_)
               {
                  §§goto(addr88);
               }
               §§goto(addr93);
            }
            §§goto(addr99);
         }
         _loc1_.id = "infoLabel";
         if(!(_loc3_ && _loc3_))
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr83);
               }
            }
            §§goto(addr88);
         }
         addr99:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 1;
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr49);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.document = this;
            }
         }
         addr49:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || _loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.id = "splitter";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               §§goto(addr89);
            }
            §§goto(addr83);
         }
         this.splitter = _loc1_;
         if(_loc2_)
         {
            addr83:
            BindingManager.executeBindings(this,"splitter",this.splitter);
            §§goto(addr89);
         }
         addr89:
         return _loc1_;
      }
      
      private function _FieldInfoLayerScheduledDropComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.height = 2;
            if(!_loc3_)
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
      
      private function _FieldInfoLayerScheduledDropComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.showBoostButton = false;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.width = 181;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.id = "harvestProgress";
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
            }
            addr84:
            this.harvestProgress = _loc1_;
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr94);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
               if(_loc3_ || _loc3_)
               {
               }
            }
            addr94:
            BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
            return _loc1_;
         }
         §§goto(addr84);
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1255241910harvestProgress = param1;
                  if(_loc4_ || _loc3_)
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
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
         addr68:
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
               if(_loc3_ && _loc3_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1449269008headerComponent = param1;
         if(_loc4_ || Boolean(param1))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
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
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
            §§goto(addr68);
         }
         this._1213523686infoLabel = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr68:
            return;
         }
         §§goto(addr60);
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1926588729splitter = param1;
                  if(!_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
         addr63:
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
         if(!(_loc4_ && Boolean(param1)))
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
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
         addr67:
      }
   }
}

