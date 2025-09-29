package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.collections.ArrayList;
   import mx.core.ClassFactory;
   import mx.core.DeferredInstanceFromFunction;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.architectBook.ui.components.ArchitectNeedItemRenderer;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectNeedsSkin;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class BuildingConstructionStepsComponent extends Group implements IStateClient2
   {
      private var _1579675192_BuildingConstructionStepsComponent_Group2:Group;
      
      private var _1935639916materialHeader:PostitHeaderComponentMultiline;
      
      private var _1167242739materialLabel:LocaLabel;
      
      private var _2115854747materialList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ArrayList;
      
      private var _dataDirty:Boolean;
      
      public function BuildingConstructionStepsComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc1_)
            {
            }
            §§goto(addr169);
         }
         mx_internal::_document = this;
         if(_loc2_ || _loc2_)
         {
            this.mxmlContent = [this._BuildingConstructionStepsComponent_StickyNoteComponent1_c()];
            if(!_loc1_)
            {
               this.currentState = "hasSteps";
               if(_loc2_)
               {
               }
               states = [new State({
                  "name":"hasSteps",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_BuildingConstructionStepsComponent_Group2",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"_BuildingConstructionStepsComponent_Group2",
                     "name":"includeInLayout",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"materialList",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"materialList",
                     "name":"includeInLayout",
                     "value":true
                  })]
               }),new State({
                  "name":"noSteps",
                  "overrides":[new SetProperty().initializeFromObject({
                     "target":"_BuildingConstructionStepsComponent_Group2",
                     "name":"visible",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"_BuildingConstructionStepsComponent_Group2",
                     "name":"includeInLayout",
                     "value":true
                  }),new SetProperty().initializeFromObject({
                     "target":"materialList",
                     "name":"visible",
                     "value":false
                  }),new SetProperty().initializeFromObject({
                     "target":"materialList",
                     "name":"includeInLayout",
                     "value":false
                  })]
               })];
               §§goto(addr58);
            }
         }
         this.addEventListener("creationComplete",this.___BuildingConstructionStepsComponent_Group1_creationComplete);
         if(!_loc1_)
         {
            addr58:
            §§goto(addr169);
         }
         addr169:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || _loc3_)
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
         if(!_loc2_)
         {
            super.initialize();
         }
      }
      
      public function setData(param1:ArrayList) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._data = param1;
            if(_loc3_ || _loc2_)
            {
               this._dataDirty = true;
               if(_loc3_)
               {
               }
            }
            §§goto(addr40);
         }
         invalidateProperties();
         addr40:
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.commitProperties();
            if(_loc2_ || _loc2_)
            {
               if(this._dataDirty)
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     this._dataDirty = false;
                     if(_loc1_)
                     {
                     }
                  }
               }
               §§goto(addr69);
            }
            if(this._data)
            {
               if(_loc1_ && _loc2_)
               {
               }
            }
            §§goto(addr69);
         }
         this.materialList.dataProvider = this._data;
         addr69:
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_ || Boolean(this))
         {
            this.materialLabel.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.noConstructionSteps");
            if(_loc5_ || Boolean(param1))
            {
            }
            §§goto(addr49);
         }
         this.materialHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.required");
         addr49:
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.material.arrowLeft"));
         if(!_loc4_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.material.arrowRight"));
         if(!(_loc4_ && _loc3_))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(_loc5_ || _loc2_)
         {
            this.materialList.setStyle("tooltipLeft",_loc2_);
            if(!(_loc4_ && _loc2_))
            {
               this.materialList.setStyle("tooltipRight",_loc3_);
            }
         }
      }
      
      private function _BuildingConstructionStepsComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.percentHeight = 100;
               if(_loc2_ || Boolean(this))
               {
               }
               §§goto(addr101);
            }
            _loc1_.tapeLeft = true;
            if(_loc2_)
            {
               _loc1_.tapeRight = true;
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            §§goto(addr101);
         }
         _loc1_.bottom = -10;
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._BuildingConstructionStepsComponent_Array3_c);
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr101);
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr101);
            }
         }
         addr101:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_Array3_c() : Array
      {
         return [this._BuildingConstructionStepsComponent_VGroup1_c()];
      }
      
      private function _BuildingConstructionStepsComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VGroup = new VGroup();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.percentWidth = 100;
               if(_loc2_ || _loc2_)
               {
                  _loc1_.percentHeight = 100;
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr69);
         }
         _loc1_.mxmlContent = [this._BuildingConstructionStepsComponent_PostitHeaderComponentMultiline1_i(),this._BuildingConstructionStepsComponent_Group2_i(),this._BuildingConstructionStepsComponent_List1_i()];
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§goto(addr69);
         }
         addr69:
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_PostitHeaderComponentMultiline1_i() : PostitHeaderComponentMultiline
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PostitHeaderComponentMultiline = new PostitHeaderComponentMultiline();
         if(_loc3_ || _loc2_)
         {
            _loc1_.id = "materialHeader";
            if(!(_loc2_ && Boolean(this)))
            {
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
                  addr69:
                  BindingManager.executeBindings(this,"materialHeader",this.materialHeader);
               }
               this.materialHeader = _loc1_;
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr69);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.mxmlContent = [this._BuildingConstructionStepsComponent_HGroup1_c()];
                  if(_loc3_ && _loc3_)
                  {
                  }
                  addr90:
                  BindingManager.executeBindings(this,"_BuildingConstructionStepsComponent_Group2",this._BuildingConstructionStepsComponent_Group2);
                  §§goto(addr96);
               }
               _loc1_.id = "_BuildingConstructionStepsComponent_Group2";
               if(_loc3_)
               {
               }
               addr75:
               _loc1_.document = this;
               if(_loc2_ || _loc2_)
               {
                  §§goto(addr85);
               }
               §§goto(addr90);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc2_)
            {
               §§goto(addr75);
            }
            §§goto(addr90);
         }
         addr85:
         this._BuildingConstructionStepsComponent_Group2 = _loc1_;
         if(_loc3_)
         {
         }
         addr96:
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.top = -5;
            if(!_loc3_)
            {
               _loc1_.verticalAlign = "middle";
               if(_loc2_)
               {
               }
               §§goto(addr46);
            }
         }
         _loc1_.horizontalAlign = "center";
         if(!_loc3_)
         {
            §§goto(addr46);
         }
         addr46:
         _loc1_.percentHeight = 100;
         if(_loc2_ || _loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc2_)
            {
            }
            §§goto(addr82);
         }
         _loc1_.mxmlContent = [this._BuildingConstructionStepsComponent_BriskImageDynaLib1_c(),this._BuildingConstructionStepsComponent_LocaLabel1_i()];
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr82);
         }
         addr82:
         if(!_loc1_.document)
         {
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.dynaBmpSourceName = "noCosts_star";
               if(!_loc3_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
            }
            §§goto(addr61);
         }
         _loc1_.document = this;
         addr61:
         return _loc1_;
      }
      
      private function _BuildingConstructionStepsComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.maxWidth = 150;
            if(_loc2_ || _loc2_)
            {
               _loc1_.maxDisplayedLines = 3;
               if(!_loc3_)
               {
                  _loc1_.styleName = "blueElevenCenter";
                  if(_loc2_ || _loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr83);
            }
            _loc1_.id = "materialLabel";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr83:
               this.materialLabel = _loc1_;
               if(!_loc3_)
               {
                  addr88:
                  BindingManager.executeBindings(this,"materialLabel",this.materialLabel);
               }
               §§goto(addr94);
            }
            addr94:
            return _loc1_;
         }
         _loc1_.document = this;
         if(_loc2_)
         {
            §§goto(addr83);
         }
         §§goto(addr88);
      }
      
      private function _BuildingConstructionStepsComponent_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.itemRenderer = this._BuildingConstructionStepsComponent_ClassFactory1_c();
            if(_loc3_)
            {
            }
            addr86:
            BindingManager.executeBindings(this,"materialList",this.materialList);
            §§goto(addr92);
         }
         _loc1_.setStyle("skinClass",ArchitectNeedsSkin);
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "materialList";
            if(!_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                     addr92:
                     return _loc1_;
                  }
               }
            }
         }
         this.materialList = _loc1_;
         if(_loc3_ || _loc3_)
         {
         }
         §§goto(addr86);
      }
      
      private function _BuildingConstructionStepsComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.generator = ArchitectNeedItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___BuildingConstructionStepsComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _BuildingConstructionStepsComponent_Group2() : Group
      {
         return this._1579675192_BuildingConstructionStepsComponent_Group2;
      }
      
      public function set _BuildingConstructionStepsComponent_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1579675192_BuildingConstructionStepsComponent_Group2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._1579675192_BuildingConstructionStepsComponent_Group2 = param1;
                  if(_loc3_)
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
            §§goto(addr62);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_BuildingConstructionStepsComponent_Group2",_loc2_,param1));
         addr62:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialHeader() : PostitHeaderComponentMultiline
      {
         return this._1935639916materialHeader;
      }
      
      public function set materialHeader(param1:PostitHeaderComponentMultiline) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1935639916materialHeader;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._1935639916materialHeader = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialHeader",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get materialLabel() : LocaLabel
      {
         return this._1167242739materialLabel;
      }
      
      public function set materialLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1167242739materialLabel;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1167242739materialLabel = param1;
                  if(_loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                           this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialLabel",_loc2_,param1));
                        }
                     }
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get materialList() : List
      {
         return this._2115854747materialList;
      }
      
      public function set materialList(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._2115854747materialList;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._2115854747materialList = param1;
                  if(_loc4_)
                  {
                  }
                  addr65:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"materialList",_loc2_,param1));
               }
            }
            §§goto(addr73);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§goto(addr65);
            }
         }
         addr73:
      }
   }
}

