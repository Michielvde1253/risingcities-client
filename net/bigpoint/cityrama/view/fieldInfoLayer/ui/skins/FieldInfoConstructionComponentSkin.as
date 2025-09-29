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
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoConstructionComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1075436389buildCostsComponent:BuildCostsComponent;
      
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoConstructionComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc2_))
               {
                  this.mxmlContent = [this._FieldInfoConstructionComponentSkin_VGroup1_c(),this._FieldInfoConstructionComponentSkin_VGroup2_c()];
                  if(!_loc1_)
                  {
                     this.currentState = "normal";
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr89);
            }
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr89:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr66);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc3_ || Boolean(this))
            {
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
         addr66:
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
      
      private function _FieldInfoConstructionComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || _loc3_)
               {
               }
               §§goto(addr80);
            }
            §§goto(addr70);
         }
         _loc1_.mxmlContent = [this._FieldInfoConstructionComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoConstructionComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoConstructionComponentSkin_BriskImageDynaLib3_c()];
         if(!(_loc2_ && Boolean(this)))
         {
            addr70:
            if(!_loc1_.document)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr80);
               }
            }
            §§goto(addr80);
         }
         addr80:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr53);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_top";
         if(!_loc3_)
         {
            _loc1_.width = 227;
            if(_loc2_)
            {
               §§goto(addr53);
            }
            addr53:
            _loc1_.height = 12;
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr66);
            }
            _loc1_.document = this;
            §§goto(addr66);
         }
         addr66:
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr57);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_middle";
         if(_loc3_)
         {
            _loc1_.width = 227;
            if(_loc3_)
            {
               §§goto(addr57);
            }
            addr57:
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr75);
            }
            _loc1_.document = this;
            §§goto(addr75);
         }
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc3_)
               {
                  _loc1_.width = 227;
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               addr74:
               _loc1_.document = this;
            }
            _loc1_.height = 27;
            if(_loc3_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr74);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.top = 12;
            if(!_loc2_)
            {
               _loc1_.width = 226;
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  _loc1_.mxmlContent = [this._FieldInfoConstructionComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoConstructionComponentSkin_LocaLabel1_i(),this._FieldInfoConstructionComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoConstructionComponentSkin_BuildCostsComponent1_i(),this._FieldInfoConstructionComponentSkin_TimerBarComponent1_i()];
                  §§goto(addr77);
               }
               _loc1_.gap = 7;
               if(_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(!_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr77);
                  }
               }
               §§goto(addr114);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(this))
               {
                  addr114:
                  _loc1_.document = this;
                  §§goto(addr77);
               }
            }
            §§goto(addr77);
         }
         _loc1_.bottom = 27;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr77);
         }
         addr77:
         if(_loc3_ || Boolean(this))
         {
         }
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr68:
                     BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
                  }
               }
               this.headerComponent = _loc1_;
               if(!_loc3_)
               {
                  §§goto(addr68);
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_)
         {
            _loc1_.width = 207;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 1;
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr85);
                  }
                  this.infoLabel = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr85);
               }
               _loc1_.setStyle("fontSize",13);
               if(_loc3_)
               {
               }
               §§goto(addr85);
            }
         }
         _loc1_.id = "infoLabel";
         if(_loc3_)
         {
            §§goto(addr70);
         }
         addr85:
         BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_)
               {
                  _loc1_.id = "splitter";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc2_ && _loc3_))
                        {
                           _loc1_.document = this;
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                  }
                  §§goto(addr90);
               }
            }
            §§goto(addr84);
         }
         this.splitter = _loc1_;
         if(_loc3_)
         {
            addr84:
            BindingManager.executeBindings(this,"splitter",this.splitter);
            §§goto(addr90);
         }
         addr90:
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_BuildCostsComponent1_i() : BuildCostsComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BuildCostsComponent = new BuildCostsComponent();
         if(_loc2_ || _loc2_)
         {
            _loc1_.id = "buildCostsComponent";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr68);
               }
               §§goto(addr63);
            }
         }
         _loc1_.document = this;
         if(!(_loc3_ && Boolean(this)))
         {
            addr63:
            this.buildCostsComponent = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr68);
         }
         addr68:
         BindingManager.executeBindings(this,"buildCostsComponent",this.buildCostsComponent);
         return _loc1_;
      }
      
      private function _FieldInfoConstructionComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(_loc2_ || _loc3_)
            {
               _loc1_.width = 181;
               if(_loc2_ || Boolean(this))
               {
               }
               addr63:
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               addr78:
               BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
               §§goto(addr84);
            }
            _loc1_.id = "harvestProgress";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  addr84:
                  return _loc1_;
               }
            }
            §§goto(addr63);
         }
         this.harvestProgress = _loc1_;
         if(_loc2_)
         {
            §§goto(addr78);
         }
         §§goto(addr63);
      }
      
      [Bindable(event="propertyChange")]
      public function get buildCostsComponent() : BuildCostsComponent
      {
         return this._1075436389buildCostsComponent;
      }
      
      public function set buildCostsComponent(param1:BuildCostsComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1075436389buildCostsComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1075436389buildCostsComponent = param1;
                  if(!_loc3_)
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
            §§goto(addr63);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"buildCostsComponent",_loc2_,param1));
         addr63:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._1255241910harvestProgress = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
            }
         }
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
               if(_loc3_)
               {
               }
            }
            §§goto(addr51);
         }
         this._1449269008headerComponent = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
               }
            }
         }
         addr51:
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
         if(!(_loc3_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr63);
         }
         this._1213523686infoLabel = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
               }
            }
         }
         addr63:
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
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1926588729splitter = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr67:
            return;
         }
         §§goto(addr59);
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
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            §§goto(addr67);
         }
         this._213507019hostComponent = param1;
         if(_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

