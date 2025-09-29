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
   import net.bigpoint.cityrama.view.architectBook.ui.components.ArchitectImageValueItemRenderer;
   import net.bigpoint.cityrama.view.architectBook.ui.skins.ArchitectImageValueSkin;
   import net.bigpoint.util.LocaUtils;
   import spark.components.Group;
   import spark.components.HGroup;
   import spark.components.List;
   import spark.components.VGroup;
   
   public class BuildingCostComponent extends Group implements IStateClient2
   {
      private var _1515913739_BuildingCostComponent_Group2:Group;
      
      private var _89636871_BuildingCostComponent_HGroup2:HGroup;
      
      private var _450449222costHeader:PostitHeaderComponent;
      
      private var _288049369costLabel:LocaLabel;
      
      private var _424925685costList:List;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _data:ArrayList;
      
      private var _dataDirty:Boolean;
      
      public function BuildingCostComponent()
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
                  this.mxmlContent = [this._BuildingCostComponent_StickyNoteComponent1_c()];
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               §§goto(addr174);
            }
            this.currentState = "hasCosts";
            if(!_loc1_)
            {
               this.addEventListener("creationComplete",this.___BuildingCostComponent_Group1_creationComplete);
               if(_loc2_ || _loc2_)
               {
               }
            }
            §§goto(addr174);
         }
         states = [new State({
            "name":"hasCosts",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_Group2",
               "name":"visible",
               "value":false
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_Group2",
               "name":"includeInLayout",
               "value":false
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_HGroup2",
               "name":"visible",
               "value":true
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_HGroup2",
               "name":"includeInLayout",
               "value":true
            })]
         }),new State({
            "name":"noCosts",
            "overrides":[new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_Group2",
               "name":"visible",
               "value":true
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_Group2",
               "name":"includeInLayout",
               "value":true
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_HGroup2",
               "name":"visible",
               "value":false
            }),new SetProperty().initializeFromObject({
               "target":"_BuildingCostComponent_HGroup2",
               "name":"includeInLayout",
               "value":false
            })]
         })];
         addr174:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(_loc2_ || _loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc3_)
                  {
                     return;
                  }
               }
            }
            §§goto(addr43);
         }
         this.__moduleFactoryInitialized = true;
         addr43:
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
      
      public function setData(param1:ArrayList) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._data = param1;
            if(_loc3_)
            {
               this._dataDirty = true;
               if(_loc3_)
               {
                  invalidateProperties();
               }
            }
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.commitProperties();
            if(!_loc1_)
            {
               if(this._dataDirty)
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
                  addr54:
                  if(this._data)
                  {
                     if(!_loc1_)
                     {
                        this.costList.dataProvider = this._data;
                     }
                  }
               }
            }
            this._dataDirty = false;
            if(_loc2_ || _loc1_)
            {
               §§goto(addr54);
            }
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this.costHeader.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.price");
            if(_loc3_)
            {
            }
            §§goto(addr44);
         }
         this.costLabel.text = LocaUtils.getString("rcl.booklayer.architect","rcl.booklayer.architect.noAdditionalCost");
         addr44:
      }
      
      private function _BuildingCostComponent_StickyNoteComponent1_c() : StickyNoteComponent
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:StickyNoteComponent = new StickyNoteComponent();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc2_)
               {
                  _loc1_.tapeTop = true;
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  addr69:
                  _loc1_.mxmlContentFactory = new DeferredInstanceFromFunction(this._BuildingCostComponent_Array3_c);
                  if(_loc3_)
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
            }
            §§goto(addr85);
         }
         _loc1_.tapeBottom = true;
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr69);
         }
         addr85:
         return _loc1_;
      }
      
      private function _BuildingCostComponent_Array3_c() : Array
      {
         return [this._BuildingCostComponent_VGroup1_c()];
      }
      
      private function _BuildingCostComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(_loc3_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr70);
         }
         _loc1_.percentWidth = 100;
         if(_loc3_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._BuildingCostComponent_PostitHeaderComponent1_i(),this._BuildingCostComponent_Group2_i(),this._BuildingCostComponent_HGroup2_i()];
               if(!(_loc2_ && Boolean(_loc1_)))
               {
                  addr70:
                  if(!_loc1_.document)
                  {
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        addr80:
                        _loc1_.document = this;
                     }
                  }
                  return _loc1_;
               }
            }
         }
         §§goto(addr80);
      }
      
      private function _BuildingCostComponent_PostitHeaderComponent1_i() : PostitHeaderComponent
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:PostitHeaderComponent = new PostitHeaderComponent();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "costHeader";
            if(!(_loc3_ && _loc2_))
            {
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
            }
            this.costHeader = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr74);
         }
         BindingManager.executeBindings(this,"costHeader",this.costHeader);
         addr74:
         return _loc1_;
      }
      
      private function _BuildingCostComponent_Group2_i() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.mxmlContent = [this._BuildingCostComponent_HGroup1_c()];
                  if(_loc3_ || Boolean(this))
                  {
                     _loc1_.id = "_BuildingCostComponent_Group2";
                     if(!_loc2_)
                     {
                        if(!_loc1_.document)
                        {
                           if(_loc2_ && _loc2_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr97);
            }
            _loc1_.document = this;
            if(_loc2_)
            {
            }
            §§goto(addr97);
         }
         this._BuildingCostComponent_Group2 = _loc1_;
         if(_loc3_)
         {
            BindingManager.executeBindings(this,"_BuildingCostComponent_Group2",this._BuildingCostComponent_Group2);
         }
         addr97:
         return _loc1_;
      }
      
      private function _BuildingCostComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_)
         {
            _loc1_.top = -5;
            if(!_loc2_)
            {
               _loc1_.verticalAlign = "middle";
               if(!(_loc2_ && _loc3_))
               {
                  _loc1_.horizontalAlign = "center";
                  if(_loc3_)
                  {
                     _loc1_.mxmlContent = [this._BuildingCostComponent_BriskImageDynaLib1_c(),this._BuildingCostComponent_LocaLabel1_i()];
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr73:
               _loc1_.document = this;
            }
            if(!_loc1_.document)
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      private function _BuildingCostComponent_BriskImageDynaLib1_c() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.dynaLibName = "gui_popups_paperPopup";
            if(_loc2_)
            {
               _loc1_.dynaBmpSourceName = "noCosts_star";
               if(_loc2_)
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
               }
               _loc1_.document = this;
            }
         }
         return _loc1_;
      }
      
      private function _BuildingCostComponent_LocaLabel1_i() : LocaLabel
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LocaLabel = new LocaLabel();
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.maxWidth = 150;
            if(!(_loc2_ && _loc2_))
            {
               _loc1_.maxDisplayedLines = 2;
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr89);
            }
            _loc1_.styleName = "blueElevenCenter";
            if(_loc3_)
            {
            }
            §§goto(addr99);
         }
         _loc1_.id = "costLabel";
         if(_loc3_ || _loc3_)
         {
            if(!_loc1_.document)
            {
               if(_loc3_ || _loc2_)
               {
               }
               §§goto(addr99);
            }
            §§goto(addr89);
         }
         _loc1_.document = this;
         if(!_loc2_)
         {
            §§goto(addr89);
         }
         addr89:
         this.costLabel = _loc1_;
         if(!(_loc2_ && _loc2_))
         {
            addr99:
            BindingManager.executeBindings(this,"costLabel",this.costLabel);
         }
         return _loc1_;
      }
      
      private function _BuildingCostComponent_HGroup2_i() : HGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HGroup = new HGroup();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.mxmlContent = [this._BuildingCostComponent_List1_i()];
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.id = "_BuildingCostComponent_HGroup2";
                  if(_loc3_)
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
               this._BuildingCostComponent_HGroup2 = _loc1_;
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr87);
            }
         }
         BindingManager.executeBindings(this,"_BuildingCostComponent_HGroup2",this._BuildingCostComponent_HGroup2);
         addr87:
         return _loc1_;
      }
      
      private function _BuildingCostComponent_List1_i() : List
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:List = new List();
         if(!_loc2_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_)
            {
               _loc1_.itemRenderer = this._BuildingCostComponent_ClassFactory1_c();
               if(!_loc2_)
               {
                  _loc1_.setStyle("skinClass",ArchitectImageValueSkin);
                  if(_loc3_)
                  {
                     _loc1_.id = "costList";
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     §§goto(addr87);
                  }
                  addr66:
                  _loc1_.document = this;
                  if(_loc2_ && Boolean(this))
                  {
                  }
               }
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                     §§goto(addr66);
                  }
                  §§goto(addr87);
               }
            }
            §§goto(addr81);
         }
         this.costList = _loc1_;
         if(_loc3_)
         {
            addr81:
            BindingManager.executeBindings(this,"costList",this.costList);
            §§goto(addr87);
         }
         addr87:
         return _loc1_;
      }
      
      private function _BuildingCostComponent_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:ClassFactory = new ClassFactory();
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.generator = ArchitectImageValueItemRenderer;
         }
         return _loc1_;
      }
      
      public function ___BuildingCostComponent_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _BuildingCostComponent_Group2() : Group
      {
         return this._1515913739_BuildingCostComponent_Group2;
      }
      
      public function set _BuildingCostComponent_Group2(param1:Group) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1515913739_BuildingCostComponent_Group2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._1515913739_BuildingCostComponent_Group2 = param1;
                  if(_loc3_ || Boolean(this))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_BuildingCostComponent_Group2",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get _BuildingCostComponent_HGroup2() : HGroup
      {
         return this._89636871_BuildingCostComponent_HGroup2;
      }
      
      public function set _BuildingCostComponent_HGroup2(param1:HGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._89636871_BuildingCostComponent_HGroup2;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr42:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_BuildingCostComponent_HGroup2",_loc2_,param1));
            }
            §§goto(addr50);
         }
         this._89636871_BuildingCostComponent_HGroup2 = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr50:
            return;
         }
         §§goto(addr42);
      }
      
      [Bindable(event="propertyChange")]
      public function get costHeader() : PostitHeaderComponent
      {
         return this._450449222costHeader;
      }
      
      public function set costHeader(param1:PostitHeaderComponent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._450449222costHeader;
         if(_loc3_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._450449222costHeader = param1;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costHeader",_loc2_,param1));
         addr77:
      }
      
      [Bindable(event="propertyChange")]
      public function get costLabel() : LocaLabel
      {
         return this._288049369costLabel;
      }
      
      public function set costLabel(param1:LocaLabel) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._288049369costLabel;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._288049369costLabel = param1;
                  if(_loc4_ || Boolean(param1))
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
            §§goto(addr78);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costLabel",_loc2_,param1));
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get costList() : List
      {
         return this._424925685costList;
      }
      
      public function set costList(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._424925685costList;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && _loc3_))
               {
                  this._424925685costList = param1;
                  if(_loc3_ || _loc3_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"costList",_loc2_,param1));
               }
            }
         }
      }
   }
}

