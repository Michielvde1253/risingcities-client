package net.bigpoint.cityrama.view.fieldInfoLayer.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.HorizontalLayout;
   import spark.skins.SparkSkin;
   
   public class SecurityStatusCheckSkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function SecurityStatusCheckSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc1_)
            {
               mx_internal::_document = this;
               if(_loc2_ && Boolean(this))
               {
               }
               this.blendMode = "normal";
               addr43:
               if(!(_loc2_ && _loc2_))
               {
                  this.mxmlContent = [this._SecurityStatusCheckSkin_DataGroup1_i()];
                  if(_loc2_)
                  {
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
                  addr109:
                  return;
                  addr77:
               }
               this.currentState = "normal";
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr77);
               }
               §§goto(addr109);
            }
         }
         this.percentWidth = 100;
         if(_loc1_)
         {
            §§goto(addr43);
         }
         §§goto(addr109);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               this.__moduleFactoryInitialized = true;
               return;
            }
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
      
      private function _SecurityStatusCheckSkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:DataGroup = new DataGroup();
         if(_loc3_)
         {
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.percentHeight = 100;
               if(_loc3_ || Boolean(this))
               {
                  _loc1_.focusEnabled = false;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr78);
               }
               _loc1_.layout = this._SecurityStatusCheckSkin_HorizontalLayout1_c();
               if(_loc2_)
               {
               }
               addr68:
               if(!_loc1_.document)
               {
                  if(!(_loc2_ && _loc3_))
                  {
                     §§goto(addr78);
                  }
               }
            }
            this.dataGroup = _loc1_;
            if(_loc3_ || Boolean(_loc1_))
            {
               addr105:
               BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            }
            addr78:
            _loc1_.document = this;
            if(_loc3_ || Boolean(_loc1_))
            {
            }
            return _loc1_;
         }
         _loc1_.id = "dataGroup";
         if(!(_loc2_ && Boolean(this)))
         {
            §§goto(addr68);
         }
         §§goto(addr105);
      }
      
      private function _SecurityStatusCheckSkin_HorizontalLayout1_c() : HorizontalLayout
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:HorizontalLayout = new HorizontalLayout();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.useVirtualLayout = false;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr74);
         }
         _loc1_.verticalAlign = "middle";
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.horizontalAlign = "center";
            if(_loc3_ || Boolean(this))
            {
               _loc1_.gap = 0;
               if(_loc3_)
               {
                  §§goto(addr74);
               }
               addr74:
               _loc1_.requestedMaxColumnCount = 3;
               if(!_loc2_)
               {
                  addr79:
                  _loc1_.clipAndEnableScrolling = false;
               }
               return _loc1_;
            }
         }
         §§goto(addr79);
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr48:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
                  }
               }
            }
            §§goto(addr62);
         }
         this._385593099dataGroup = param1;
         if(_loc3_)
         {
            §§goto(addr48);
         }
         addr62:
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
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(_loc2_))
                  {
                  }
               }
               addr54:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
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

