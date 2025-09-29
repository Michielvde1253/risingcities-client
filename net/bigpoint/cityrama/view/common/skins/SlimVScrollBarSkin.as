package net.bigpoint.cityrama.view.common.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.SetProperty;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.VScrollThumbButton;
   import net.bigpoint.cityrama.view.common.components.VScrollTrackButton;
   import spark.components.Group;
   import spark.components.VScrollBar;
   import spark.skins.SparkSkin;
   
   public class SlimVScrollBarSkin extends SparkSkin implements IStateClient2
   {
      private var _6518152_SlimVScrollBarSkin_Group1:Group;
      
      private var _110342614thumb:VScrollThumbButton;
      
      private var _110621003track:VScrollTrackButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:VScrollBar;
      
      public function SlimVScrollBarSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(!_loc1_)
               {
                  this.mxmlContent = [this._SlimVScrollBarSkin_Group1_i()];
                  if(_loc1_)
                  {
                  }
               }
               this.currentState = "up";
               if(_loc2_ || _loc1_)
               {
                  states = [new State({
                     "name":"up",
                     "overrides":[]
                  }),new State({
                     "name":"over",
                     "overrides":[]
                  }),new State({
                     "name":"down",
                     "overrides":[]
                  }),new State({
                     "name":"normal",
                     "overrides":[]
                  }),new State({
                     "name":"inactive",
                     "overrides":[new SetProperty().initializeFromObject({
                        "target":"_SlimVScrollBarSkin_Group1",
                        "name":"width",
                        "value":2
                     }),new SetProperty().initializeFromObject({
                        "target":"_SlimVScrollBarSkin_Group1",
                        "name":"visible",
                        "value":false
                     }),new SetProperty().initializeFromObject({
                        "target":"track",
                        "name":"visible",
                        "value":false
                     })]
                  }),new State({
                     "name":"disabled",
                     "overrides":[]
                  })];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
                  {
                     return;
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
         }
      }
      
      override public function initialize() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super.initialize();
         }
      }
      
      private function _SlimVScrollBarSkin_Group1_i() : Group
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Group = new Group();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc2_)
            {
               _loc1_.mxmlContent = [this._SlimVScrollBarSkin_VScrollTrackButton1_i(),this._SlimVScrollBarSkin_VScrollThumbButton1_i()];
               if(!(_loc3_ && _loc2_))
               {
                  _loc1_.id = "_SlimVScrollBarSkin_Group1";
                  if(_loc3_ && _loc2_)
                  {
                  }
                  addr67:
                  _loc1_.document = this;
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  BindingManager.executeBindings(this,"_SlimVScrollBarSkin_Group1",this._SlimVScrollBarSkin_Group1);
               }
               if(!_loc1_.document)
               {
                  if(_loc2_)
                  {
                     §§goto(addr67);
                  }
               }
            }
            §§goto(addr88);
         }
         this._SlimVScrollBarSkin_Group1 = _loc1_;
         if(!_loc3_)
         {
            §§goto(addr67);
         }
         addr88:
         return _loc1_;
      }
      
      private function _SlimVScrollBarSkin_VScrollTrackButton1_i() : VScrollTrackButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScrollTrackButton = new VScrollTrackButton();
         if(_loc2_ || Boolean(this))
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || _loc3_)
               {
               }
               addr88:
               BindingManager.executeBindings(this,"track",this.track);
            }
            §§goto(addr94);
         }
         _loc1_.styleName = "scrollbartrack";
         if(_loc2_)
         {
            _loc1_.id = "track";
            if(_loc2_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc2_)
                     {
                     }
                  }
               }
            }
            this.track = _loc1_;
            if(_loc2_ || _loc2_)
            {
               §§goto(addr88);
            }
         }
         addr94:
         return _loc1_;
      }
      
      private function _SlimVScrollBarSkin_VScrollThumbButton1_i() : VScrollThumbButton
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VScrollThumbButton = new VScrollThumbButton();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.horizontalCenter = 0;
            if(!_loc2_)
            {
               _loc1_.styleName = "scrollbarSlimThumb";
               if(_loc3_)
               {
               }
               addr59:
               if(!_loc1_.document)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr80);
               }
               §§goto(addr69);
            }
            _loc1_.document = this;
            if(!_loc2_)
            {
               addr69:
               this.thumb = _loc1_;
               if(!_loc2_)
               {
                  BindingManager.executeBindings(this,"thumb",this.thumb);
               }
            }
            §§goto(addr80);
         }
         _loc1_.id = "thumb";
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr59);
         }
         addr80:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get _SlimVScrollBarSkin_Group1() : Group
      {
         return this._6518152_SlimVScrollBarSkin_Group1;
      }
      
      public function set _SlimVScrollBarSkin_Group1(param1:Group) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._6518152_SlimVScrollBarSkin_Group1;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(param1))
               {
               }
            }
            §§goto(addr73);
         }
         this._6518152_SlimVScrollBarSkin_Group1 = param1;
         if(!(_loc3_ && Boolean(this)))
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ && Boolean(_loc2_))
               {
               }
            }
            §§goto(addr73);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"_SlimVScrollBarSkin_Group1",_loc2_,param1));
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get thumb() : VScrollThumbButton
      {
         return this._110342614thumb;
      }
      
      public function set thumb(param1:VScrollThumbButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110342614thumb;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
                  this._110342614thumb = param1;
                  if(_loc4_ && _loc3_)
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"thumb",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get track() : VScrollTrackButton
      {
         return this._110621003track;
      }
      
      public function set track(param1:VScrollTrackButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._110621003track;
         if(_loc4_ || Boolean(this))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._110621003track = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr68);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_)
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"track",_loc2_,param1));
            }
         }
         addr68:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : VScrollBar
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._213507019hostComponent;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._213507019hostComponent = param1;
                  if(!_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_ && Boolean(param1))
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

