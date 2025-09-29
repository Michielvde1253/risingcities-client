package net.bigpoint.cityrama.view.departmentBook.ui.skins
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.core.IStateClient2;
   import mx.events.PropertyChangeEvent;
   import mx.states.State;
   import net.bigpoint.cityrama.view.common.components.VScrollThumbButton;
   import net.bigpoint.cityrama.view.common.components.VScrollTrackButton;
   import spark.components.Group;
   import spark.components.VScrollBar;
   import spark.skins.SparkSkin;
   
   public class CustomScrollThumbSkin extends SparkSkin implements IStateClient2
   {
      private var _110342614thumb:VScrollThumbButton;
      
      private var _110621003track:VScrollTrackButton;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _213507019hostComponent:VScrollBar;
      
      public function CustomScrollThumbSkin()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!_loc1_)
            {
               mx_internal::_document = this;
               if(_loc1_)
               {
               }
            }
            §§goto(addr100);
         }
         this.mxmlContent = [this._CustomScrollThumbSkin_Group1_c()];
         if(!_loc1_)
         {
            this.currentState = "up";
            if(_loc2_)
            {
            }
            §§goto(addr100);
         }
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
            "overrides":[]
         }),new State({
            "name":"disabled",
            "overrides":[]
         })];
         addr100:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            super.moduleFactory = param1;
            if(_loc2_)
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(!_loc3_)
            {
               return;
            }
         }
         else
         {
            §§goto(addr40);
         }
         addr40:
         this.__moduleFactoryInitialized = true;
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
      
      private function _CustomScrollThumbSkin_Group1_c() : Group
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Group = new Group();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.mxmlContent = [this._CustomScrollThumbSkin_VScrollTrackButton1_i(),this._CustomScrollThumbSkin_VScrollThumbButton1_i()];
               if(_loc2_ && Boolean(_loc1_))
               {
               }
               §§goto(addr68);
            }
         }
         if(!_loc1_.document)
         {
            if(_loc3_)
            {
               §§goto(addr68);
            }
         }
         addr68:
         _loc1_.document = this;
         return _loc1_;
      }
      
      private function _CustomScrollThumbSkin_VScrollTrackButton1_i() : VScrollTrackButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScrollTrackButton = new VScrollTrackButton();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.percentHeight = 100;
            if(!(_loc3_ && Boolean(this)))
            {
               _loc1_.horizontalCenter = 0;
               if(_loc2_ || Boolean(_loc1_))
               {
                  _loc1_.styleName = "scrollbartrack";
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
               addr76:
               _loc1_.document = this;
               if(!(_loc3_ && _loc3_))
               {
                  addr93:
                  this.track = _loc1_;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               BindingManager.executeBindings(this,"track",this.track);
            }
            _loc1_.id = "track";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr76);
                  }
               }
               §§goto(addr93);
            }
            §§goto(addr76);
         }
         return _loc1_;
      }
      
      private function _CustomScrollThumbSkin_VScrollThumbButton1_i() : VScrollThumbButton
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:VScrollThumbButton = new VScrollThumbButton();
         if(_loc2_)
         {
            _loc1_.horizontalCenter = 0;
            if(_loc2_)
            {
               _loc1_.styleName = "scrollbarthumb";
               if(_loc2_ || _loc3_)
               {
                  _loc1_.id = "thumb";
                  if(!_loc3_)
                  {
                     if(!_loc1_.document)
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr73:
                  BindingManager.executeBindings(this,"thumb",this.thumb);
               }
               §§goto(addr79);
            }
            _loc1_.document = this;
            if(_loc3_)
            {
            }
            §§goto(addr73);
         }
         this.thumb = _loc1_;
         if(_loc2_ || Boolean(_loc1_))
         {
            §§goto(addr73);
         }
         addr79:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get thumb() : VScrollThumbButton
      {
         return this._110342614thumb;
      }
      
      public function set thumb(param1:VScrollThumbButton) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._110342614thumb;
         if(_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ && Boolean(param1))
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"thumb",_loc2_,param1));
                  }
               }
            }
            §§goto(addr73);
         }
         this._110342614thumb = param1;
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr54);
         }
         addr73:
      }
      
      [Bindable(event="propertyChange")]
      public function get track() : VScrollTrackButton
      {
         return this._110621003track;
      }
      
      public function set track(param1:VScrollTrackButton) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._110621003track;
         if(!_loc4_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._110621003track = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               addr59:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"track",_loc2_,param1));
            }
            §§goto(addr67);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!_loc4_)
            {
               §§goto(addr59);
            }
         }
         addr67:
      }
      
      [Bindable(event="propertyChange")]
      public function get hostComponent() : VScrollBar
      {
         return this._213507019hostComponent;
      }
      
      public function set hostComponent(param1:VScrollBar) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._213507019hostComponent;
         if(!_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || Boolean(_loc2_))
               {
                  this._213507019hostComponent = param1;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc4_)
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

