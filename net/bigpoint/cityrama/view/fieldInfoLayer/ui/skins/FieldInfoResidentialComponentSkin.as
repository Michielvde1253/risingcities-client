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
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.FieldInfoLayerMasteryComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.ImprovementIconComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.InfoLayerHeaderComponent;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.OutputItemRendered;
   import net.bigpoint.cityrama.view.fieldInfoLayer.ui.components.SecurityStatusComponent;
   import net.bigpoint.cityrama.view.residentialBook.ui.skins.OutputListSkin;
   import spark.components.Group;
   import spark.components.List;
   import spark.components.VGroup;
   import spark.skins.SparkSkin;
   
   public class FieldInfoResidentialComponentSkin extends SparkSkin implements IStateClient2
   {
      private var _1255241910harvestProgress:TimerBarComponent;
      
      private var _1449269008headerComponent:InfoLayerHeaderComponent;
      
      private var _921105436improvementIcons:ImprovementIconComponent;
      
      private var _1830499226masteryComponent:FieldInfoLayerMasteryComponent;
      
      private var _1062744848outcomeList:List;
      
      private var _311765527residentIcon:BriskImageDynaLib;
      
      private var _698432686securityStatus:SecurityStatusComponent;
      
      private var _1926588729splitter:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:FieldInfoComponent;
      
      public function FieldInfoResidentialComponentSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr84);
         }
         mx_internal::_document = this;
         if(!_loc1_)
         {
            this.mxmlContent = [this._FieldInfoResidentialComponentSkin_VGroup1_c(),this._FieldInfoResidentialComponentSkin_VGroup2_c()];
            if(!(_loc1_ && _loc1_))
            {
               this.currentState = "normal";
               if(_loc2_ || _loc2_)
               {
               }
            }
            states = [new State({
               "name":"normal",
               "overrides":[]
            }),new State({
               "name":"disabled",
               "overrides":[]
            })];
         }
         addr84:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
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
      
      private function _FieldInfoResidentialComponentSkin_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.gap = 0;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc2_)
               {
                  _loc1_.mxmlContent = [this._FieldInfoResidentialComponentSkin_BriskImageDynaLib1_c(),this._FieldInfoResidentialComponentSkin_BriskImageDynaLib2_c(),this._FieldInfoResidentialComponentSkin_BriskImageDynaLib3_c()];
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr67);
            }
            §§goto(addr64);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               addr64:
               _loc1_.document = this;
               §§goto(addr67);
            }
         }
         addr67:
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || _loc2_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.dynaBmpSourceName = "infolayer_base_top_icon";
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.width = 227;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.height = 62;
               if(_loc3_)
               {
               }
            }
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || Boolean(this))
            {
               §§goto(addr79);
            }
         }
         addr79:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_BriskImageDynaLib2_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = null;
         _loc1_ = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_middle";
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  _loc1_.width = 227;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
            }
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
            }
            §§goto(addr82);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr82);
            }
         }
         addr82:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_BriskImageDynaLib3_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_ || _loc3_)
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "infolayer_base_bottom";
               if(_loc2_)
               {
                  _loc1_.width = 227;
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         _loc1_.height = 27;
         if(_loc2_)
         {
            §§goto(addr68);
         }
         addr68:
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_VGroup2_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.top = 5;
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         _loc1_.width = 228;
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.gap = 0;
               if(!_loc3_)
               {
                  addr39:
                  _loc1_.verticalAlign = "top";
                  if(!(_loc3_ && _loc3_))
                  {
                     _loc1_.horizontalAlign = "center";
                     if(_loc2_)
                     {
                        addr61:
                        _loc1_.paddingBottom = 27;
                        if(_loc3_)
                        {
                        }
                     }
                     §§goto(addr110);
                  }
                  _loc1_.mxmlContent = [this._FieldInfoResidentialComponentSkin_Group1_c(),this._FieldInfoResidentialComponentSkin_InfoLayerHeaderComponent1_i(),this._FieldInfoResidentialComponentSkin_Group2_c(),this._FieldInfoResidentialComponentSkin_FieldInfoLayerMasteryComponent1_i(),this._FieldInfoResidentialComponentSkin_ImprovementIconComponent1_i(),this._FieldInfoResidentialComponentSkin_List1_i(),this._FieldInfoResidentialComponentSkin_Group3_c(),this._FieldInfoResidentialComponentSkin_BriskImageDynaLib5_i(),this._FieldInfoResidentialComponentSkin_Group4_c(),this._FieldInfoResidentialComponentSkin_TimerBarComponent1_i(),this._FieldInfoResidentialComponentSkin_SecurityStatusComponent1_i()];
                  if(_loc2_)
                  {
                     if(!_loc1_.document)
                     {
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§goto(addr110);
                        }
                     }
                  }
                  §§goto(addr110);
               }
               addr110:
               _loc1_.document = this;
               return _loc1_;
            }
            §§goto(addr39);
         }
         §§goto(addr61);
      }
      
      private function _FieldInfoResidentialComponentSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.width = 44;
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.height = 53;
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.mxmlContent = [this._FieldInfoResidentialComponentSkin_BriskImageDynaLib4_i()];
                  if(_loc3_ && Boolean(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || _loc2_)
            {
               §§goto(addr80);
            }
         }
         addr80:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_BriskImageDynaLib4_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "unknown_residential_class";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.verticalCenter = 0;
                  if(!_loc2_)
                  {
                     _loc1_.horizontalCenter = 0;
                     if(_loc3_)
                     {
                     }
                     addr89:
                     this.residentIcon = _loc1_;
                     if(!_loc2_)
                     {
                        addr94:
                        BindingManager.executeBindings(this,"residentIcon",this.residentIcon);
                     }
                     §§goto(addr100);
                  }
               }
            }
            _loc1_.id = "residentIcon";
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            addr100:
            return _loc1_;
         }
         if(!_loc1_.document)
         {
            if(_loc3_ || _loc3_)
            {
               _loc1_.document = this;
               if(_loc3_)
               {
               }
               §§goto(addr94);
            }
         }
         §§goto(addr89);
      }
      
      private function _FieldInfoResidentialComponentSkin_InfoLayerHeaderComponent1_i() : InfoLayerHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:InfoLayerHeaderComponent = new InfoLayerHeaderComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.id = "headerComponent";
            if(_loc2_ || Boolean(this))
            {
            }
            addr73:
            BindingManager.executeBindings(this,"headerComponent",this.headerComponent);
            §§goto(addr79);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               _loc1_.document = this;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            addr79:
            return _loc1_;
         }
         this.headerComponent = _loc1_;
         if(_loc2_ || _loc2_)
         {
         }
         §§goto(addr73);
      }
      
      private function _FieldInfoResidentialComponentSkin_Group2_c() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.height = 5;
            if(_loc2_)
            {
            }
            §§goto(addr41);
         }
         if(!_loc1_.document)
         {
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               §§goto(addr41);
            }
         }
         addr41:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_FieldInfoLayerMasteryComponent1_i() : FieldInfoLayerMasteryComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:FieldInfoLayerMasteryComponent = new FieldInfoLayerMasteryComponent();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.id = "masteryComponent";
            if(_loc2_ || _loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         this.masteryComponent = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"masteryComponent",this.masteryComponent);
         }
         addr79:
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_ImprovementIconComponent1_i() : ImprovementIconComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ImprovementIconComponent = new ImprovementIconComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.id = "improvementIcons";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr74);
               }
            }
            §§goto(addr58);
         }
         _loc1_.document = this;
         if(_loc2_ || Boolean(this))
         {
            addr58:
            this.improvementIcons = _loc1_;
            if(!(_loc3_ && Boolean(this)))
            {
               BindingManager.executeBindings(this,"improvementIcons",this.improvementIcons);
            }
            §§goto(addr74);
         }
         addr74:
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.itemRenderer = this._FieldInfoResidentialComponentSkin_ClassFactory1_c();
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.width = 197;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.setStyle("skinClass",OutputListSkin);
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.id = "outcomeList";
                     if(_loc3_)
                     {
                     }
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                     §§goto(addr102);
                  }
               }
            }
            §§goto(addr96);
         }
         this.outcomeList = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr96:
            BindingManager.executeBindings(this,"outcomeList",this.outcomeList);
            §§goto(addr102);
         }
         addr102:
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc3_ || _loc2_)
         {
            _loc1_.generator = OutputItemRendered;
         }
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_Group3_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.height = 2;
            if(!(_loc2_ && Boolean(_loc1_)))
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
      
      private function _FieldInfoResidentialComponentSkin_BriskImageDynaLib5_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.dynaLibName = "gui_infield_gui_infolayer";
            if(_loc3_)
            {
               _loc1_.dynaBmpSourceName = "infolayer_divider_new";
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "splitter";
                  if(_loc2_)
                  {
                  }
               }
               addr79:
               BindingManager.executeBindings(this,"splitter",this.splitter);
               §§goto(addr85);
            }
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
               addr85:
               return _loc1_;
            }
            addr74:
            this.splitter = _loc1_;
            if(_loc2_)
            {
            }
            §§goto(addr79);
         }
         _loc1_.document = this;
         if(!(_loc2_ && _loc2_))
         {
            §§goto(addr74);
         }
         §§goto(addr79);
      }
      
      private function _FieldInfoResidentialComponentSkin_Group4_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_)
         {
            _loc1_.height = 4;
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
         }
         return _loc1_;
      }
      
      private function _FieldInfoResidentialComponentSkin_TimerBarComponent1_i() : TimerBarComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:TimerBarComponent = new TimerBarComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.showBoostButton = false;
            if(!_loc3_)
            {
               _loc1_.width = 181;
               if(_loc3_ && _loc2_)
               {
               }
               addr63:
               _loc1_.document = this;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr73:
                  this.harvestProgress = _loc1_;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr84);
               }
            }
            _loc1_.id = "harvestProgress";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr63);
                  }
                  addr84:
                  return _loc1_;
               }
            }
            §§goto(addr73);
         }
         BindingManager.executeBindings(this,"harvestProgress",this.harvestProgress);
         §§goto(addr73);
      }
      
      private function _FieldInfoResidentialComponentSkin_SecurityStatusComponent1_i() : SecurityStatusComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:SecurityStatusComponent = new SecurityStatusComponent();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.includeInLayout = false;
            if(_loc2_)
            {
               _loc1_.visible = false;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.id = "securityStatus";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
               }
               _loc1_.document = this;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr84);
         }
         this.securityStatus = _loc1_;
         if(_loc2_)
         {
            BindingManager.executeBindings(this,"securityStatus",this.securityStatus);
         }
         addr84:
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
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(this))
               {
                  this._1255241910harvestProgress = param1;
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               addr65:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"harvestProgress",_loc2_,param1));
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               §§goto(addr65);
            }
         }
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr43:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"headerComponent",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._1449269008headerComponent = param1;
         if(!_loc4_)
         {
            §§goto(addr43);
         }
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get improvementIcons() : ImprovementIconComponent
      {
         return this._921105436improvementIcons;
      }
      
      public function set improvementIcons(param1:ImprovementIconComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._921105436improvementIcons;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
            }
            §§goto(addr63);
         }
         this._921105436improvementIcons = param1;
         if(!_loc3_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!_loc3_)
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"improvementIcons",_loc2_,param1));
               }
            }
         }
         addr63:
      }
      
      [Bindable(event="propertyChange")]
      public function get masteryComponent() : FieldInfoLayerMasteryComponent
      {
         return this._1830499226masteryComponent;
      }
      
      public function set masteryComponent(param1:FieldInfoLayerMasteryComponent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1830499226masteryComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc3_)
               {
                  this._1830499226masteryComponent = param1;
                  if(_loc3_ && Boolean(this))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"masteryComponent",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get outcomeList() : List
      {
         return this._1062744848outcomeList;
      }
      
      public function set outcomeList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1062744848outcomeList;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(param1)))
               {
                  this._1062744848outcomeList = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(!(_loc4_ && Boolean(_loc2_)))
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"outcomeList",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get residentIcon() : BriskImageDynaLib
      {
         return this._311765527residentIcon;
      }
      
      public function set residentIcon(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._311765527residentIcon;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  this._311765527residentIcon = param1;
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"residentIcon",_loc2_,param1));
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._698432686securityStatus;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._698432686securityStatus = param1;
                  if(_loc4_)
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
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"securityStatus",_loc2_,param1));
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
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._1926588729splitter = param1;
                  if(!_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && _loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"splitter",_loc2_,param1));
            }
         }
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
               if(!(_loc4_ && Boolean(this)))
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(_loc2_))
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

