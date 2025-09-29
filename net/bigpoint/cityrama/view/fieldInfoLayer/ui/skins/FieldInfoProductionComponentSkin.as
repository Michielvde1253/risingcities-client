package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.TimerBarComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.OutputItemRendered;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.OutputListSkin;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoProductionComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1062744848outcomeList:List;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoProductionComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc1_ && _loc2_))
               {
                  this.mxmlContent = [this._FieldInfoProductionComponentSkin_VGroup1_c(),this._FieldInfoProductionComponentSkin_VGroup2_c()];
                  if(_loc2_ || Boolean(this))
                  {
                     this.currentState = "normal";
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr84);
            }
         }
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr84:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && Boolean(param1))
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
         if(_loc2_ || _loc2_)
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoProductionComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
               }
               addr65:
               _loc1_.document = this;
            }
            §§goto(addr68);
         }
         _loc1_.mxmlContent = [this._FieldInfoProductionComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoProductionComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoProductionComponentSkin_BriskImageDynaLib3_c()];
         if(!(_loc2_ && _loc2_))
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            addr68:
            return _loc1_;
         }
         §§goto(addr65);
      }
      
      private function _FieldInfoProductionComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc3_)
               {
                  _loc1_.width = 227;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr77);
               }
            }
            §§goto(addr69);
         }
         _loc1_.height = 12;
         if(_loc3_)
         {
            addr69:
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
                  addr74:
                  _loc1_.document = this;
               }
            }
            addr77:
            return _loc1_;
         }
         §§goto(addr74);
      }
      
      private function _FieldInfoProductionComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc2_)
               {
                  _loc1_.width = 227;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr74);
               }
            }
            addr71:
            _loc1_.document = this;
            §§goto(addr74);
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
            addr74:
            return _loc1_;
         }
         §§goto(addr71);
      }
      
      private function _FieldInfoProductionComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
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
               if(_loc3_ && Boolean(_loc1_))
               {
               }
               §§goto(addr71);
            }
            _loc1_.width = 227;
            if(_loc2_ || _loc2_)
            {
               _loc1_.height = 27;
               if(_loc3_)
               {
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc3_)
         {
            _loc1_.top = 12;
            if(_loc2_)
            {
               _loc1_.width = 226;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc2_ || _loc2_)
                  {
                     _loc1_.gap = 0;
                     if(_loc2_)
                     {
                        _loc1_.verticalAlign = "top";
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr115);
               }
               _loc1_.mxmlContent = [this._FieldInfoProductionComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoProductionComponentSkin_Group1_c(),this._FieldInfoProductionComponentSkin_List1_i(),this._FieldInfoProductionComponentSkin_Group2_c(),this._FieldInfoProductionComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoProductionComponentSkin_Group3_c(),this._FieldInfoProductionComponentSkin_TimerBarComponent1_i()];
               addr76:
               if(_loc2_)
               {
               }
               §§goto(addr115);
            }
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
               _loc1_.bottom = 27;
               if(_loc3_)
               {
               }
               §§goto(addr115);
            }
            §§goto(addr76);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr115:
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc2_)
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || Boolean(_loc1_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     §§goto(addr74);
                  }
               }
               this.headerComponent = _loc1_;
               if(_loc2_)
               {
               }
               §§goto(addr74);
            }
         }
         BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         addr74:
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 5;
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
      
      private function _FieldInfoProductionComponentSkin_List1_i() : List
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:List = new List();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._FieldInfoProductionComponentSkin_ClassFactory1_c();
            if(_loc2_ || Boolean(this))
            {
               _loc1_.width = 197;
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.setStyle("skinClass",OutputListSkin);
                  if(!_loc3_)
                  {
                     _loc1_.id = "outcomeList";
                     if(_loc2_)
                     {
                     }
                  }
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr85:
                  this.outcomeList = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               addr90:
               BindingManager.executeBindings(this,"outcomeList",this.outcomeList);
            }
            _loc1_.document = this;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr85);
            }
            §§goto(addr90);
         }
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_)
         {
            _loc1_.generator = OutputItemRendered;
         }
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 4;
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!_loc2_)
               {
                  _loc1_.id = "splitter";
                  if(!_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               addr64:
               this.splitter = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"splitter",this.splitter);
               }
            }
            _loc1_.document = this;
            if(_loc3_)
            {
               §§goto(addr64);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoProductionComponentSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.height = 4;
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc3_)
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
      
      private function _FieldInfoProductionComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(_loc3_)
            {
               _loc1_.width = 181;
               if(!_loc2_)
               {
                  _loc1_.id = "harvestProgress";
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  addr64:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr85);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr64);
            }
         }
         addr74:
         this.harvestProgress = _loc1_;
         if(!_loc2_)
         {
            BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
         }
         addr85:
         return _loc1_;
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
         if(!(_loc4_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1255241910harvestProgress = param1;
                  if(_loc4_ && Boolean(param1))
                  {
                  }
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(param1))
            {
               §§goto(addr69);
            }
         }
         addr77:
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
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1449269008headerComponent = param1;
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc3_ && _loc3_))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get outcomeList() : List
      {
         return this._1062744848outcomeList;
      }
      
      public function set outcomeList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1062744848outcomeList;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1062744848outcomeList = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outcomeList",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
            {
               §§goto(addr60);
            }
         }
         addr68:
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
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._1926588729splitter = param1;
                  if(_loc3_ && Boolean(_loc2_))
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc3_)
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
         }
      }
   }
}

