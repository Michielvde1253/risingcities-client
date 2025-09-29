package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.BriskImageDynaLib;
   import net.bigpoint.cityrama.view.common.components.LocaLabel;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.DepartmentListItemRenderer;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ModifierValueComponent;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerInfrastructureDecorationComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _262377712departmentList:List;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _235160899modifierValueComponent:ModifierValueComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerInfrastructureDecorationComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(_loc1_ || Boolean(this))
            {
            }
            §§goto(addr71);
         }
         mx_internal::_document = this;
         if(_loc1_)
         {
            this.mxmlContent = [this._FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup1_c(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup2_c()];
            if(!(_loc2_ && Boolean(this)))
            {
               this.currentState = "normal";
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr71);
         }
         addr71:
         states = [new State({
            "name":"normal",
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!(_loc2_ && _loc3_))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || Boolean(this))
                  {
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
            return;
         }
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
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.gap = 0;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib3_c()];
                  if(_loc2_)
                  {
                  }
                  §§goto(addr65);
               }
            }
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               §§goto(addr65);
            }
         }
         addr65:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr41);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_top";
         if(_loc2_)
         {
            §§goto(addr41);
         }
         addr41:
         _loc1_.width = 227;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.height = 12;
            if(_loc2_ || Boolean(this))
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
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc2_ && _loc3_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(_loc3_)
               {
                  _loc1_.width = 227;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc2_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               §§goto(addr85);
            }
         }
         _loc1_.document = this;
         addr85:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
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
               if(!(_loc2_ && Boolean(this)))
               {
                  _loc1_.width = 227;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.height = 27;
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc3_ || _loc2_)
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
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 12;
            if(_loc3_ && _loc2_)
            {
            }
            addr71:
            _loc1_.bottom = 27;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureDecorationComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup3_c()];
               if(_loc2_)
               {
               }
               §§goto(addr102);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  §§goto(addr102);
               }
            }
            §§goto(addr102);
         }
         _loc1_.width = 226;
         if(!_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.gap = 0;
               if(!_loc3_)
               {
                  _loc1_.verticalAlign = "top";
                  if(_loc2_)
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr102);
               }
            }
            §§goto(addr71);
         }
         addr102:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(!_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || Boolean(this))
            {
            }
            addr58:
            this.headerComponent = _loc1_;
            if(!_loc3_)
            {
               addr63:
               BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
            }
            §§goto(addr69);
         }
         if(!_loc1_.document)
         {
            if(!_loc3_)
            {
               _loc1_.document = this;
               if(_loc2_ || _loc3_)
               {
               }
               addr69:
               return _loc1_;
            }
            §§goto(addr63);
         }
         §§goto(addr58);
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.verticalAlign = "top";
            if(_loc3_)
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
                  _loc1_.width = 226;
                  if(!_loc2_)
                  {
                     _loc1_.gap = 7;
                     if(_loc3_ || _loc2_)
                     {
                        _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureDecorationComponentSkin_HGroup1_c(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_ModifierValueComponent1_i()];
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr88);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr88);
         }
         _loc1_.document = this;
         addr88:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || _loc3_)
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc3_)
               {
                  _loc1_.percentWidth = 90;
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr86);
            }
            addr83:
            _loc1_.document = this;
            §§goto(addr86);
         }
         _loc1_.gap = 5;
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.mxmlContent = [this._FieldInfoLayerInfrastructureDecorationComponentSkin_LocaLabel1_i(),this._FieldInfoLayerInfrastructureDecorationComponentSkin_List1_i()];
            if(_loc3_)
            {
            }
            §§goto(addr86);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               §§goto(addr83);
            }
         }
         addr86:
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.maxWidth = 110;
            if(!_loc2_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.styleName = "infoLabelRight";
                  if(_loc2_ && _loc2_)
                  {
                  }
                  addr84:
                  this.infoLabel = _loc1_;
                  if(!(_loc2_ && _loc2_))
                  {
                     addr94:
                     BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
                  }
               }
               _loc1_.id = "infoLabel";
               if(!(_loc2_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        _loc1_.document = this;
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  §§goto(addr84);
               }
               §§goto(addr94);
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.width = 94;
            if(_loc3_)
            {
               _loc1_.minHeight = 36;
               if(_loc2_ && _loc3_)
               {
               }
               addr79:
               _loc1_.document = this;
               if(_loc3_ || Boolean(this))
               {
                  addr96:
                  this.departmentList = _loc1_;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  §§goto(addr112);
               }
               §§goto(addr106);
            }
            _loc1_.itemRenderer = this._FieldInfoLayerInfrastructureDecorationComponentSkin_ClassFactory1_c();
            if(!_loc2_)
            {
               _loc1_.visible = true;
               if(_loc3_)
               {
                  _loc1_.setStyle("skinClass",DepartmentListSkin);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.id = "departmentList";
                     if(_loc3_)
                     {
                     }
                     addr106:
                     BindingManager.executeBindings(this,"departmentList",this.departmentList);
                     §§goto(addr112);
                  }
               }
            }
            addr112:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc2_ && _loc2_)
            {
            }
            §§goto(addr79);
         }
         §§goto(addr96);
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.generator = DepartmentListItemRenderer;
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc2_ || Boolean(this))
               {
               }
               addr63:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr73:
                  this.splitter = _loc1_;
                  if(_loc3_)
                  {
                  }
               }
               BindingManager.executeBindings(this,"splitter",this.splitter);
            }
            return _loc1_;
         }
         _loc1_.id = "splitter";
         if(_loc2_)
         {
            if(!_loc1_.document)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§goto(addr63);
               }
            }
         }
         §§goto(addr73);
      }
      
      private function _FieldInfoLayerInfrastructureDecorationComponentSkin_ModifierValueComponent1_i() : ModifierValueComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ModifierValueComponent = new ModifierValueComponent();
         if(!_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || _loc2_)
            {
               _loc1_.id = "modifierValueComponent";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               addr63:
               BindingManager.executeBindings(this,"modifierValueComponent",this.modifierValueComponent);
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            addr69:
            return _loc1_;
         }
         this.modifierValueComponent = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr63);
      }
      
      [Bindable(event="propertyChange")]
      public function get departmentList() : List
      {
         return this._262377712departmentList;
      }
      
      public function set departmentList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._262377712departmentList;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._262377712departmentList = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ || Boolean(param1))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"departmentList",_loc2_,param1));
                        }
                     }
                  }
               }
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1449269008headerComponent = param1;
         if(_loc4_)
         {
            §§goto(addr54);
         }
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
               if(!(_loc4_ && Boolean(this)))
               {
                  this._1213523686infoLabel = param1;
                  if(_loc3_)
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
               }
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(_loc2_))
            {
               §§goto(addr59);
            }
         }
         addr67:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && _loc3_)
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modifierValueComponent",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._235160899modifierValueComponent = param1;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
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
               if(_loc3_)
               {
                  this._1926588729splitter = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_)
            {
               §§goto(addr54);
            }
         }
         addr62:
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
         if(_loc3_ || Boolean(param1))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_)
                  {
                  }
                  addr54:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr54);
            }
         }
         addr62:
      }
   }
}

