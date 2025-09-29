package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.GradientEntry;
   import mx.graphics.LinearGradient;
   import mx.graphics.LinearGradientStroke;
   import mx.states.SetProperty;
   import mx.states.State;
   import spark.components.Group;
   import spark.components.SkinnableContainer;
   import spark.components.supportClasses.Skin;
   import spark.layouts.VerticalLayout;
   import spark.primitives.Rect;
   
   public class DebugBoxSkin extends Skin implements IStateClient2
   {
      private var _809612678contentGroup:Group;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:SkinnableContainer;
      
      public function DebugBoxSkin()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!(_loc2_ && _loc1_))
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc2_)
               {
               }
               addr59:
               this.currentState = "normal";
               if(_loc1_ || Boolean(this))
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
                  addr69:
               }
            }
            return;
         }
         this.mxmlContent = [this._DebugBoxSkin_Rect1_c(),this._DebugBoxSkin_Group1_i()];
         if(_loc1_ || Boolean(this))
         {
            §§goto(addr59);
         }
         §§goto(addr69);
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && _loc2_)
            {
            }
            §§goto(addr37);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               addr37:
               return;
            }
         }
         this.__moduleFactoryInitialized = true;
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
      
      private function _DebugBoxSkin_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.x = 0;
            if(_loc3_)
            {
               _loc1_.y = 0;
               if(!_loc2_)
               {
                  _loc1_.radiusX = 4;
                  if(!_loc2_)
                  {
                     _loc1_.radiusY = 4;
                     if(!(_loc2_ && Boolean(_loc1_)))
                     {
                        _loc1_.percentHeight = 100;
                        if(_loc3_ || Boolean(_loc1_))
                        {
                        }
                        §§goto(addr106);
                     }
                     §§goto(addr95);
                  }
               }
            }
            §§goto(addr77);
         }
         _loc1_.percentWidth = 100;
         if(!(_loc2_ && Boolean(this)))
         {
            addr77:
            _loc1_.stroke = this._DebugBoxSkin_LinearGradientStroke1_c();
            if(_loc3_ || Boolean(_loc1_))
            {
               addr95:
               _loc1_.fill = this._DebugBoxSkin_LinearGradient1_c();
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr106);
         }
         addr106:
         _loc1_.initialized(this,null);
         return _loc1_;
      }
      
      private function _DebugBoxSkin_LinearGradientStroke1_c() : LinearGradientStroke
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:LinearGradientStroke = new LinearGradientStroke();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.weight = 1;
         }
         return _loc1_;
      }
      
      private function _DebugBoxSkin_LinearGradient1_c() : LinearGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:LinearGradient = new LinearGradient();
         if(_loc2_ || Boolean(_loc1_))
         {
            _loc1_.entries = [this._DebugBoxSkin_GradientEntry1_c(),this._DebugBoxSkin_GradientEntry2_c(),this._DebugBoxSkin_GradientEntry3_c()];
         }
         return _loc1_;
      }
      
      private function _DebugBoxSkin_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.alpha = 0.9;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.color = 10066329;
            }
         }
         return _loc1_;
      }
      
      private function _DebugBoxSkin_GradientEntry2_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.alpha = 0.9;
            if(!_loc2_)
            {
               _loc1_.color = 11184810;
            }
         }
         return _loc1_;
      }
      
      private function _DebugBoxSkin_GradientEntry3_c() : GradientEntry
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc2_ || _loc3_)
         {
            _loc1_.alpha = 0.9;
            if(_loc3_)
            {
            }
            §§goto(addr39);
         }
         _loc1_.color = 12303291;
         addr39:
         return _loc1_;
      }
      
      private function _DebugBoxSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(!_loc3_)
         {
            _loc1_.left = 5;
            if(!(_loc3_ && _loc2_))
            {
               _loc1_.right = 5;
               if(!_loc3_)
               {
                  _loc1_.top = 5;
                  if(_loc2_ || Boolean(this))
                  {
                  }
                  addr56:
                  _loc1_.layout = this._DebugBoxSkin_VerticalLayout1_c();
                  if(_loc2_)
                  {
                  }
                  addr67:
                  if(!_loc1_.document)
                  {
                     if(_loc2_ || Boolean(this))
                     {
                        _loc1_.document = this;
                        if(_loc2_ || Boolean(this))
                        {
                        }
                        §§goto(addr105);
                     }
                     §§goto(addr99);
                  }
               }
               this.contentGroup = _loc1_;
               if(!_loc3_)
               {
                  addr99:
                  BindingManager.executeBindings(this,"contentGroup",this.contentGroup);
               }
               §§goto(addr105);
            }
            _loc1_.id = "contentGroup";
            if(_loc2_)
            {
               §§goto(addr67);
            }
            §§goto(addr99);
         }
         _loc1_.bottom = 5;
         if(!_loc3_)
         {
            §§goto(addr56);
         }
         addr105:
         return _loc1_;
      }
      
      private function _DebugBoxSkin_VerticalLayout1_c() : VerticalLayout
      {
         return new VerticalLayout();
      }
      
      [Bindable(event="propertyChange")]
      public function get contentGroup() : Group
      {
         return this._809612678contentGroup;
      }
      
      public function set contentGroup(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._809612678contentGroup;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  this._809612678contentGroup = param1;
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
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"contentGroup",_loc2_,param1));
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : SkinnableContainer
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:SkinnableContainer) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._213507019hostComponent = param1;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr67);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"hostComponent",_loc2_,param1));
         addr67:
      }
   }
}

