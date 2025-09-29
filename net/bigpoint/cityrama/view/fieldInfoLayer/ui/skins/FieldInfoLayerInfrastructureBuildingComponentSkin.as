package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.DepartmentProfessionalComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ModifierValueComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerInfrastructureBuildingComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _2057776419departmentProfessionalsComponent:DepartmentProfessionalComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _235160899modifierValueComponent:ModifierValueComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var _405291595splitter2:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerInfrastructureBuildingComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
                  this.mxmlContent = [this._FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup1_c(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup2_c()];
                  if(!_loc1_)
                  {
                     this.currentState = "normal";
                     if(_loc1_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr84);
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
         if(_loc3_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc2_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
               return;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.gap = 0;
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib3_c()];
            if(_loc2_ && Boolean(_loc1_))
            {
            }
            §§goto(addr70);
         }
         addr65:
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               addr70:
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
               addr63:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr71);
            }
            §§goto(addr68);
         }
         _loc1_.width = 227;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 12;
            if(!_loc3_)
            {
               §§goto(addr63);
            }
         }
         addr68:
         _loc1_.document = this;
         addr71:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc3_ || _loc3_)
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
         _loc1_.width = 227;
         if(!_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
            }
            §§goto(addr67);
         }
         addr72:
         _loc1_.document = this;
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc3_)
               {
               }
               §§goto(addr63);
            }
         }
         _loc1_.width = 227;
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr63);
         }
         addr63:
         _loc1_.height = 27;
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || _loc2_)
         {
            _loc1_.top = 12;
            if(_loc2_)
            {
               _loc1_.width = 226;
               if(_loc2_)
               {
               }
               addr76:
               _loc1_.bottom = 27;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr107);
            }
            _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureBuildingComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup3_c()];
            addr86:
            if(_loc3_ && Boolean(_loc1_))
            {
            }
            §§goto(addr107);
         }
         _loc1_.horizontalCenter = 0;
         if(_loc2_ || _loc3_)
         {
            _loc1_.gap = 5;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            addr107:
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  _loc1_.document = this;
               }
            }
            return _loc1_;
         }
         _loc1_.verticalAlign = "top";
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc2_)
            {
            }
            §§goto(addr76);
         }
         §§goto(addr86);
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(_loc1_))
                     {
                     }
                     addr69:
                     BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
                  }
               }
            }
            §§goto(addr75);
         }
         this.headerComponent = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr69);
         }
         addr75:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "top";
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
            }
            _loc1_.width = 226;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr102);
         }
         _loc1_.gap = 2;
         if(_loc3_ || _loc2_)
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureBuildingComponentSkin_LocaLabel1_i(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_Group1_c(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_Group2_c(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup4_c()];
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         addr102:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.width = 207;
            if(_loc2_ || _loc3_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.styleName = "infoLabel";
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "infoLabel";
                     if(_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ || _loc2_)
                           {
                           }
                        }
                        addr83:
                        this.infoLabel = _loc1_;
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               §§goto(addr99);
            }
            §§goto(addr93);
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         addr93:
         BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
         addr99:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 4;
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!_loc3_)
               {
                  _loc1_.id = "splitter";
                  if(!(_loc3_ && _loc2_))
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  _loc1_.document = this;
                  if(_loc2_)
                  {
                  }
               }
               addr73:
               BindingManager.executeBindings(this,"splitter",this.splitter);
            }
            §§goto(addr79);
         }
         this.splitter = _loc1_;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr73);
         }
         addr79:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.height = 4;
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            _loc1_.document = this;
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!_loc2_)
         {
            _loc1_.gap = 4;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureBuildingComponentSkin_DepartmentProfessionalComponent1_i(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib5_i(),this._FieldInfoLayerInfrastructureBuildingComponentSkin_ModifierValueComponent1_i()];
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr60);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               addr60:
               _loc1_.document = this;
               §§goto(addr63);
            }
         }
         addr63:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_DepartmentProfessionalComponent1_i() : DepartmentProfessionalComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DepartmentProfessionalComponent = new DepartmentProfessionalComponent();
         if(_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr78);
         }
         _loc1_.percentHeight = 50;
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "departmentProfessionalsComponent";
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc3_ && _loc3_)
               {
               }
               §§goto(addr78);
            }
         }
         this.departmentProfessionalsComponent = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr78);
         }
         addr78:
         BindingManager.executeBindings(this,"departmentProfessionalsComponent",this.departmentProfessionalsComponent);
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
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
               if(!_loc2_)
               {
                  _loc1_.id = "splitter2";
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
               §§goto(addr80);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr74);
            }
         }
         this.splitter2 = _loc1_;
         if(_loc3_)
         {
            addr74:
            BindingManager.executeBindings(this,"splitter2",this.splitter2);
            §§goto(addr80);
         }
         addr80:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureBuildingComponentSkin_ModifierValueComponent1_i() : ModifierValueComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ModifierValueComponent = new ModifierValueComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc2_)
            {
               _loc1_.id = "modifierValueComponent";
               if(_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc2_ && _loc2_)
                        {
                        }
                     }
                  }
               }
               this.modifierValueComponent = _loc1_;
               if(_loc3_)
               {
               }
               §§goto(addr80);
            }
         }
         BindingManager.executeBindings(this,"modifierValueComponent",this.modifierValueComponent);
         addr80:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentProfessionalsComponent() : DepartmentProfessionalComponent
      {
         return this._2057776419departmentProfessionalsComponent;
      }
      
      public function set departmentProfessionalsComponent(param1:DepartmentProfessionalComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2057776419departmentProfessionalsComponent;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._2057776419departmentProfessionalsComponent = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentProfessionalsComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get headerComponent() : InfoLayerHeaderComponent
      {
         return this._1449269008headerComponent;
      }
      
      public function set headerComponent(param1:InfoLayerHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1449269008headerComponent;
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
            }
            §§goto(addr67);
         }
         this._1449269008headerComponent = param1;
         if(_loc3_ || _loc3_)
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
      public function get infoLabel() : LocaLabel
      {
         return this._1213523686infoLabel;
      }
      
      public function set infoLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1213523686infoLabel;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(_loc2_))
               {
                  this._1213523686infoLabel = param1;
                  if(_loc4_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(this)))
            {
               §§goto(addr64);
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get modifierValueComponent() : ModifierValueComponent
      {
         return this._235160899modifierValueComponent;
      }
      
      public function set modifierValueComponent(param1:ModifierValueComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._235160899modifierValueComponent;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._235160899modifierValueComponent = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modifierValueComponent",_loc2_,param1));
               }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr62);
         }
         this._1926588729splitter = param1;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
               }
            }
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get splitter2() : BriskImageDynaLib
      {
         return this._405291595splitter2;
      }
      
      public function set splitter2(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._405291595splitter2;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter2",_loc2_,param1));
                  }
               }
            }
            §§goto(addr63);
         }
         this._405291595splitter2 = param1;
         if(!_loc3_)
         {
            §§goto(addr49);
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : FieldInfoComponent
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:FieldInfoComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr68:
      }
   }
}

