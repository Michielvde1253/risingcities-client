package net.bigpoint.cityrama.view.storageBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.ClassFactory;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.DataGroup;
   import spark.components.List;
   import spark.layouts.VerticalLayout;
   import spark.skins.SparkSkin;
   import spark.skins.spark.DefaultItemRenderer;
   
   public class SideMenuCategorySkin extends SparkSkin implements IStateClient2
   {
      private var _385593099dataGroup:DataGroup;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:List;
      
      public function SideMenuCategorySkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc1_ || _loc1_)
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
            addr65:
            this.mxmlContent = [this._SideMenuCategorySkin_DataGroup1_i()];
            if(!_loc2_)
            {
               addr72:
               this.currentState = "normal";
               if(_loc2_)
               {
               }
               §§goto(addr109);
            }
            §§goto(addr77);
         }
         this.minWidth = 112;
         if(!_loc2_)
         {
            this.blendMode = "normal";
            if(_loc1_ || _loc2_)
            {
               §§goto(addr65);
            }
            §§goto(addr72);
         }
         §§goto(addr109);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            super.moduleFactory = param1;
            if(!_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_)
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
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.initialize();
         }
      }
      
      private function _SideMenuCategorySkin_DataGroup1_i() : DataGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DataGroup = new DataGroup();
         if(!_loc3_)
         {
            _loc1_.itemRenderer = this._SideMenuCategorySkin_ClassFactory1_c();
            if(!(_loc3_ && Boolean(_loc1_)))
            {
               _loc1_.layout = this._SideMenuCategorySkin_VerticalLayout1_c();
               if(_loc2_)
               {
               }
               §§goto(addr86);
            }
            addr80:
            BindingManager.executeBindings(this,"dataGroup",this.dataGroup);
            §§goto(addr86);
         }
         _loc1_.id = "dataGroup";
         if(!_loc3_)
         {
            if(!_loc1_.document)
            {
               if(!_loc3_)
               {
                  _loc1_.document = this;
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr86);
               }
            }
            this.dataGroup = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            addr86:
            return _loc1_;
         }
         §§goto(addr80);
      }
      
      private function _SideMenuCategorySkin_ClassFactory1_c() : ClassFactory
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:ClassFactory = new ClassFactory();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.generator = DefaultItemRenderer;
         }
         return _loc1_;
      }
      
      private function _SideMenuCategorySkin_VerticalLayout1_c() : VerticalLayout
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VerticalLayout = new VerticalLayout();
         if(!_loc3_)
         {
            _loc1_.gap = 0;
            if(_loc2_ || _loc2_)
            {
               _loc1_.horizontalAlign = "contentJustify";
               if(_loc2_ || Boolean(_loc1_))
               {
               }
            }
            _loc1_.requestedMinRowCount = 6;
         }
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
               if(_loc4_ || Boolean(param1))
               {
                  this._385593099dataGroup = param1;
                  if(_loc3_)
                  {
                  }
               }
               addr60:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"dataGroup",_loc2_,param1));
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc3_ && _loc3_))
            {
               §§goto(addr60);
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
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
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

