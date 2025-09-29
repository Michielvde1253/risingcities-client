package net.bigpoint.cityrama.view.residentialBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   
   public class OutputListSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var _379635904vLayout:VerticalLayout;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function OutputListSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            super();
            if(_loc1_ || _loc1_)
            {
               mx_internal::_document = this;
               if(!(_loc2_ && _loc1_))
               {
                  this.percentWidth = 100;
                  if(_loc1_)
                  {
                  }
               }
               addr60:
               this.mxmlContent = [this._OutputListSkin_DataGroup1_i()];
               if(_loc1_ || _loc1_)
               {
               }
               §§goto(addr114);
            }
            this.currentState = "normal";
            if(!(_loc2_ && _loc2_))
            {
               states = [new State({
                  "name":"normal",
                  "overrides":[]
               }),new State({
                  "name":"disabled",
                  "overrides":[new SetProperty().initializeFromObject({
                     "name":"alpha",
                     "value":0.5
                  })]
               })];
               addr82:
            }
            addr114:
            return;
         }
         this.blendMode = "normal";
         if(!_loc2_)
         {
            §§goto(addr60);
         }
         §§goto(addr82);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_ || Boolean(param1))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     return;
                  }
               }
               this.__moduleFactoryInitialized = true;
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function _OutputListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(_loc3_ || _loc3_)
            {
               _loc1_.percentHeight = 100;
               if(_loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_)
                  {
                     _loc1_.layout = this._OutputListSkin_VerticalLayout1_i();
                     if(_loc2_)
                     {
                     }
                     addr68:
                     _loc1_.document = this;
                     if(_loc3_ || Boolean(this))
                     {
                     }
                     BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
                  }
               }
               _loc1_.id = "dataGroup";
               if(!(_loc2_ && _loc3_))
               {
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                        §§goto(addr68);
                     }
                  }
               }
               §§goto(addr68);
            }
            §§goto(addr101);
         }
         this.dataGroup = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr68);
         }
         addr101:
         return _loc1_;
      }
      
      private function _OutputListSkin_VerticalLayout1_i() : VerticalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc2_)
         {
            _loc1_.useVirtualLayout = false;
            if(_loc3_)
            {
               _loc1_.gap = 2;
               if(_loc2_)
               {
               }
               §§goto(addr75);
            }
            _loc1_.requestedMinRowCount = 1;
            if(_loc3_)
            {
               _loc1_.clipAndEnableScrolling = false;
               if(_loc2_ && _loc2_)
               {
               }
            }
            §§goto(addr75);
         }
         this.vLayout = _loc1_;
         if(!(_loc2_ && Boolean(this)))
         {
            BindingManager.executeBindings(this,"vLayout",this.vLayout);
         }
         addr75:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._385593099dataGroup;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(!_loc4_)
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
                  addr59:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc4_)
                  {
                     §§goto(addr59);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get vLayout() : VerticalLayout
      {
         return this._379635904vLayout;
      }
      
      public function set vLayout(param1:VerticalLayout) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._379635904vLayout;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         this._379635904vLayout = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(!(_loc3_ && _loc3_))
               {
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"vLayout",_loc2_,param1));
               }
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || _loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ && Boolean(_loc2_))
                  {
                  }
               }
            }
            §§goto(addr77);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr77:
      }
   }
}

