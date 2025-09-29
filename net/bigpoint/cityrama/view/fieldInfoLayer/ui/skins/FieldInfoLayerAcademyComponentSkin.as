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
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ModifierValueComponent;
   import spark.components.Group;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoLayerAcademyComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _953824287infoAcademicLabel:LocaLabel;
      
      private var _1213523686infoLabel:LocaLabel;
      
      private var _235160899modifierValueComponent:ModifierValueComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoLayerAcademyComponentSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
            if(!(_loc2_ && _loc2_))
            {
               mx_internal::_document = this;
               if(_loc2_)
               {
               }
               addr71:
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[]
               })];
               §§goto(addr88);
            }
         }
         this.mxmlContent = [this._FieldInfoLayerAcademyComponentSkin_VGroup1_c(),this._FieldInfoLayerAcademyComponentSkin_VGroup2_c()];
         if(!_loc2_)
         {
            this.currentState = "normal";
            if(_loc1_ || _loc1_)
            {
            }
            addr88:
            return;
         }
         §§goto(addr71);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_)
            {
            }
            §§goto(addr48);
         }
         _loc1_.percentHeight = 100;
         if(_loc2_ || Boolean(_loc1_))
         {
            addr48:
            _loc1_.mxmlContent = [this._FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib3_c()];
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     addr64:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr64);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_top";
               if(_loc2_)
               {
                  _loc1_.width = 227;
                  if(_loc2_)
                  {
                  }
               }
               addr68:
               _loc1_.document = this;
            }
            _loc1_.height = 12;
            if(_loc2_ || Boolean(this))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     §§goto(addr68);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(!_loc2_)
               {
                  _loc1_.width = 227;
                  if(_loc2_ && _loc3_)
                  {
                  }
                  addr77:
                  _loc1_.document = this;
               }
            }
            §§goto(addr80);
         }
         _loc1_.percentHeight = 100;
         if(_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            addr80:
            return _loc1_;
         }
         §§goto(addr77);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!_loc2_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.width = 227;
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.height = 27;
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr77);
                  }
               }
            }
            if(!_loc1_.document)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr77);
         }
         _loc1_.document = this;
         addr77:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.top = 12;
            if(_loc2_ || _loc2_)
            {
               _loc1_.width = 226;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.horizontalCenter = 0;
                  if(_loc3_)
                  {
                  }
                  addr66:
                  _loc1_.horizontalAlign = "center";
                  if(_loc2_)
                  {
                  }
                  _loc1_.mxmlContent = [this._FieldInfoLayerAcademyComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoLayerAcademyComponentSkin_VGroup3_c()];
                  §§goto(addr81);
               }
               _loc1_.bottom = 27;
               if(!(_loc3_ && _loc2_))
               {
                  addr81:
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     addr102:
                     if(!_loc1_.document)
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                     §§goto(addr115);
                  }
                  _loc1_.document = this;
                  §§goto(addr115);
               }
               addr115:
               return _loc1_;
            }
         }
         _loc1_.gap = 5;
         if(_loc2_)
         {
            _loc1_.verticalAlign = "top";
            if(!_loc3_)
            {
               §§goto(addr66);
            }
            §§goto(addr102);
         }
         §§goto(addr66);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(_loc3_)
         {
            _loc1_.id = "headerComponent";
            if(!(_loc2_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_ || _loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr80);
               }
            }
         }
         this.headerComponent = _loc1_;
         if(_loc3_ || _loc3_)
         {
            BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
         }
         addr80:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_VGroup3_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.verticalAlign = "top";
            if(_loc2_)
            {
            }
            _loc1_.mxmlContent = [this._FieldInfoLayerAcademyComponentSkin_Group1_c(),this._FieldInfoLayerAcademyComponentSkin_LocaLabel1_i(),this._FieldInfoLayerAcademyComponentSkin_Group2_c(),this._FieldInfoLayerAcademyComponentSkin_LocaLabel2_i(),this._FieldInfoLayerAcademyComponentSkin_Group3_c(),this._FieldInfoLayerAcademyComponentSkin_TimerBarComponent1_i(),this._FieldInfoLayerAcademyComponentSkin_Group4_c(),this._FieldInfoLayerAcademyComponentSkin_VGroup4_c()];
            §§goto(addr67);
         }
         _loc1_.horizontalAlign = "center";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.width = 226;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr100);
         }
         _loc1_.gap = 2;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            addr67:
            if(!_loc2_)
            {
               addr95:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     addr100:
                     _loc1_.document = this;
                  }
               }
            }
            return _loc1_;
         }
         §§goto(addr95);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!_loc2_)
         {
            _loc1_.height = 4;
            if(!(_loc2_ && _loc3_))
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
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!_loc3_)
         {
            _loc1_.width = 207;
            if(_loc2_)
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_)
               {
                  _loc1_.styleName = "infoLabel";
                  if(!_loc3_)
                  {
                     _loc1_.id = "infoLabel";
                     if(_loc2_ || Boolean(_loc1_))
                     {
                     }
                  }
                  addr83:
                  BindingManager.executeBindings(this,"infoLabel",this.infoLabel);
               }
               §§goto(addr89);
            }
            if(!_loc1_.document)
            {
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr89);
            }
            §§goto(addr73);
         }
         _loc1_.document = this;
         if(!_loc3_)
         {
            addr73:
            this.infoLabel = _loc1_;
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr83);
            }
            addr89:
            return _loc1_;
         }
         §§goto(addr83);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 4;
            if(!(_loc3_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr44);
         }
         _loc1_.document = this;
         addr44:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_LocaLabel2_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(_loc2_)
         {
            _loc1_.width = 207;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.maxDisplayedLines = 1;
               if(_loc3_ && _loc2_)
               {
               }
               addr51:
               _loc1_.id = "infoAcademicLabel";
               if(!(_loc3_ && _loc2_))
               {
                  if(!_loc1_.document)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        _loc1_.document = this;
                        if(_loc3_ && _loc2_)
                        {
                        }
                        §§goto(addr99);
                     }
                  }
               }
            }
            _loc1_.styleName = "infoLayerStatus";
            if(_loc2_)
            {
               §§goto(addr51);
            }
            §§goto(addr99);
         }
         this.infoAcademicLabel = _loc1_;
         if(!_loc3_)
         {
            BindingManager.executeBindings(this,"infoAcademicLabel",this.infoAcademicLabel);
         }
         addr99:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.height = 4;
            if(_loc3_)
            {
            }
            §§goto(addr50);
         }
         if(!_loc1_.document)
         {
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         addr50:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(_loc3_)
         {
            _loc1_.showBoostButton = false;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 181;
               if(_loc2_)
               {
               }
               addr79:
               BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
               §§goto(addr85);
            }
            _loc1_.id = "harvestProgress";
            if(_loc2_ && _loc2_)
            {
            }
            addr85:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_)
               {
               }
               §§goto(addr79);
            }
         }
         this.harvestProgress = _loc1_;
         if(_loc3_ || _loc2_)
         {
         }
         §§goto(addr79);
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.height = 4;
            if(_loc2_ || _loc2_)
            {
            }
            §§goto(addr46);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr46);
            }
         }
         addr46:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_VGroup4_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.gap = 4;
            if(!_loc3_)
            {
               _loc1_.mxmlContent = [this._FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib4_i(),this._FieldInfoLayerAcademyComponentSkin_ModifierValueComponent1_i()];
               if(!(_loc3_ && Boolean(this)))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || _loc2_)
                     {
                     }
                  }
               }
            }
            §§goto(addr65);
         }
         _loc1_.document = this;
         addr65:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.id = "splitter";
                  if(_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                        §§goto(addr85);
                     }
                  }
                  _loc1_.document = this;
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr85);
               }
            }
            §§goto(addr79);
         }
         this.splitter = _loc1_;
         if(_loc3_ || _loc2_)
         {
            addr79:
            BindingManager.executeBindings(this,"splitter",this.splitter);
            §§goto(addr85);
         }
         addr85:
         return _loc1_;
      }
      
      private function _FieldInfoLayerAcademyComponentSkin_ModifierValueComponent1_i() : ModifierValueComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ModifierValueComponent = new ModifierValueComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
            }
            §§goto(addr68);
         }
         _loc1_.id = "modifierValueComponent";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr73);
               }
            }
            §§goto(addr68);
         }
         addr68:
         this.modifierValueComponent = _loc1_;
         if(_loc2_)
         {
            addr73:
            BindingManager.executeBindings(this,"modifierValueComponent",this.modifierValueComponent);
         }
         return _loc1_;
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
         if(_loc4_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._1255241910harvestProgress = param1;
                  if(_loc4_ || Boolean(param1))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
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
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1449269008headerComponent = param1;
                  if(_loc4_ || _loc3_)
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
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get infoAcademicLabel() : LocaLabel
      {
         return this._953824287infoAcademicLabel;
      }
      
      public function set infoAcademicLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._953824287infoAcademicLabel;
         if(_loc3_ || Boolean(_loc2_))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._953824287infoAcademicLabel = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoAcademicLabel",_loc2_,param1));
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr64);
            }
         }
         addr72:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1213523686infoLabel = param1;
                  if(_loc4_)
                  {
                  }
               }
            }
            §§goto(addr62);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"infoLabel",_loc2_,param1));
            }
         }
         addr62:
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
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._235160899modifierValueComponent = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"modifierValueComponent",_loc2_,param1));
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1926588729splitter;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr68);
         }
         this._1926588729splitter = param1;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
         addr68:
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._213507019hostComponent = param1;
         if(_loc4_ || _loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
   }
}

