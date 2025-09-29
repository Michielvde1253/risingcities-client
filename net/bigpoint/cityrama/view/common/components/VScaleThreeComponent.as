package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.VGroup;
   
   public class VScaleThreeComponent extends Group
   {
      private var _629489168bottomImage:BriskImageDynaLib;
      
      private var _400725190middleImage:BriskImageDynaLib;
      
      private var _986544890topImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function VScaleThreeComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
            if(!_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr45);
         }
         this.mxmlContent = [this._VScaleThreeComponent_VGroup1_c()];
         addr45:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            super.moduleFactory = param1;
            if(_loc3_ || _loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc3_ || _loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            super.initialize();
         }
      }
      
      public function set dynaLibName(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            var _loc2_:*;
            this.bottomImage.dynaLibName = _loc2_ = param1;
            §§push(this.topImage);
            §§push(this.middleImage);
            §§push(_loc2_);
            if(_loc3_ || Boolean(_loc2_))
            {
               _loc2_ = §§pop();
               §§push(_loc2_);
            }
            §§pop().dynaLibName = §§pop();
            §§pop().dynaLibName = _loc2_;
         }
      }
      
      public function set dynaBmpSourceNameTop(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.topImage.dynaBmpSourceName = param1;
         }
      }
      
      public function set dynaBmpSourceNameMiddle(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this.middleImage.dynaBmpSourceName = param1;
         }
      }
      
      public function set dynaBmpSourceNameBottom(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this.bottomImage.dynaBmpSourceName = param1;
         }
      }
      
      private function _VScaleThreeComponent_VGroup1_c() : VGroup
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:VGroup = new VGroup();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.top = 0;
            if(_loc3_)
            {
               _loc1_.left = 0;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.percentWidth = 100;
                  if(!_loc2_)
                  {
                     _loc1_.percentHeight = 100;
                     if(_loc3_)
                     {
                     }
                  }
                  addr95:
                  if(!_loc1_.document)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr103);
               }
               _loc1_.horizontalAlign = "center";
               addr72:
               if(!_loc2_)
               {
                  _loc1_.mxmlContent = [this._VScaleThreeComponent_BriskImageDynaLib1_i(),this._VScaleThreeComponent_BriskImageDynaLib2_i(),this._VScaleThreeComponent_BriskImageDynaLib3_i()];
                  if(_loc2_)
                  {
                  }
                  addr103:
                  return _loc1_;
               }
               §§goto(addr95);
            }
            _loc1_.document = this;
            §§goto(addr95);
         }
         _loc1_.gap = 0;
         if(!(_loc2_ && _loc2_))
         {
            _loc1_.verticalAlign = "middle";
            if(_loc2_)
            {
            }
            §§goto(addr95);
         }
         §§goto(addr72);
      }
      
      private function _VScaleThreeComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.id = "topImage";
            if(_loc2_)
            {
            }
            addr64:
            BindingManager.executeBindings(this,"topImage",this.topImage);
            §§goto(addr70);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               _loc1_.document = this;
               if(_loc2_ && _loc2_)
               {
               }
               addr70:
               return _loc1_;
            }
            §§goto(addr64);
         }
         this.topImage = _loc1_;
         if(_loc3_)
         {
         }
         §§goto(addr64);
      }
      
      private function _VScaleThreeComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.id = "middleImage";
               if(_loc2_)
               {
               }
               §§goto(addr63);
            }
            §§goto(addr53);
         }
         if(!_loc1_.document)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               addr53:
               _loc1_.document = this;
               if(!_loc3_)
               {
                  addr58:
                  this.middleImage = _loc1_;
                  if(_loc2_)
                  {
                     §§goto(addr63);
                  }
               }
               §§goto(addr63);
            }
            addr63:
            BindingManager.executeBindings(this,"middleImage",this.middleImage);
            return _loc1_;
         }
         §§goto(addr58);
      }
      
      private function _VScaleThreeComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc2_)
         {
            _loc1_.id = "bottomImage";
            if(!(_loc3_ && _loc3_))
            {
               if(!_loc1_.document)
               {
                  if(!_loc3_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr69);
               }
            }
            this.bottomImage = _loc1_;
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr69);
         }
         BindingManager.executeBindings(this,"bottomImage",this.bottomImage);
         addr69:
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get bottomImage() : BriskImageDynaLib
      {
         return this._629489168bottomImage;
      }
      
      public function set bottomImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._629489168bottomImage;
         if(!(_loc3_ && Boolean(param1)))
         {
            if(_loc2_ !== param1)
            {
               if(_loc4_ || _loc3_)
               {
                  this._629489168bottomImage = param1;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
               }
               addr70:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"bottomImage",_loc2_,param1));
            }
            §§goto(addr78);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr70);
            }
         }
         addr78:
      }
      
      [Bindable(event="propertyChange")]
      public function get middleImage() : BriskImageDynaLib
      {
         return this._400725190middleImage;
      }
      
      public function set middleImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._400725190middleImage;
         if(!(_loc4_ && _loc3_))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  this._400725190middleImage = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr72);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(_loc3_ || Boolean(this))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleImage",_loc2_,param1));
            }
         }
         addr72:
      }
      
      [Bindable(event="propertyChange")]
      public function get topImage() : BriskImageDynaLib
      {
         return this._986544890topImage;
      }
      
      public function set topImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._986544890topImage;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(param1))
               {
               }
               addr64:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"topImage",_loc2_,param1));
            }
            §§goto(addr72);
         }
         this._986544890topImage = param1;
         if(!_loc4_)
         {
            if(this.hasEventListener("propertyChange"))
            {
               if(_loc3_ || _loc3_)
               {
                  §§goto(addr64);
               }
            }
         }
         addr72:
      }
   }
}

