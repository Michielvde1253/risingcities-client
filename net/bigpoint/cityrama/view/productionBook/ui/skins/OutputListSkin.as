package net.bigpoint.cityrama.view.productionBook.ui.skins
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
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function OutputListSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc1_ && _loc2_)
               {
               }
               §§goto(addr68);
            }
            this.percentWidth = 100;
            if(!(_loc1_ && Boolean(this)))
            {
               this.blendMode = "normal";
               if(!(_loc1_ && Boolean(this)))
               {
                  this.mxmlContent = [this._OutputListSkin_DataGroup1_i()];
                  if(_loc2_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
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
         addr68:
         this.currentState = "normal";
         if(_loc1_)
         {
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     return;
                  }
               }
            }
            this.__moduleFactoryInitialized = true;
         }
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
      
      private function _OutputListSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc1_.percentWidth = 100;
            if(!_loc3_)
            {
               _loc1_.percentHeight = 100;
               if(!_loc3_)
               {
                  _loc1_.focusEnabled = false;
                  if(_loc3_)
                  {
                  }
               }
               _loc1_.layout = this._OutputListSkin_VerticalLayout1_c();
               if(_loc3_)
               {
               }
            }
            _loc1_.id = "dataGroup";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(this))
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.dataGroup = _loc1_;
               if(_loc3_ && Boolean(this))
               {
               }
            }
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
         }
         return _loc1_;
      }
      
      private function _OutputListSkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(_loc2_ || _loc2_)
         {
            _loc1_.useVirtualLayout = false;
            if(_loc2_ || Boolean(this))
            {
               _loc1_.gap = 10;
               if(_loc3_)
               {
               }
            }
            §§goto(addr49);
         }
         _loc1_.clipAndEnableScrolling = false;
         addr49:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get dataGroup() : DataGroup
      {
         return this._385593099dataGroup;
      }
      
      public function set dataGroup(param1:DataGroup) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._385593099dataGroup;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
               }
               addr55:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr63);
         }
         this._385593099dataGroup = param1;
         if(_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc4_)
               {
               }
            }
            addr63:
            return;
         }
         §§goto(addr55);
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : List
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:List) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
               }
               addr49:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     addr60:
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
                  }
               }
            }
            return;
         }
         this._213507019hostComponent = param1;
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr60);
      }
   }
}

