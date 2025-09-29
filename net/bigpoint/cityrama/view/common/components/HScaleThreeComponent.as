package net.bigpoint.cityrama.view.common.components
{
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.PropertyChangeEvent;
   import spark.components.Group;
   import spark.components.HGroup;
   
   public class HScaleThreeComponent extends Group
   {
      private var _1721435540leftImage:BriskImageDynaLib;
      
      private var _400725190middleImage:BriskImageDynaLib;
      
      private var _1408178017rightImage:BriskImageDynaLib;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function HScaleThreeComponent()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc1_ || _loc2_)
            {
            }
            §§goto(addr45);
         }
         mx_internal::_document = this;
         if(!_loc2_)
         {
            this.mxmlContent = [this._HScaleThreeComponent_HGroup1_c()];
         }
         addr45:
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            super.moduleFactory = param1;
            if(_loc3_ || Boolean(this))
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(!_loc2_)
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
         if(!(_loc1_ && Boolean(this)))
         {
            super.initialize();
         }
      }
      
      public function set dynaLibName(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc2_))
         {
            var _loc2_:*;
            this.rightImage.dynaLibName = _loc2_ = param1;
            §§push(this.leftImage);
            §§push(this.middleImage);
            §§push(_loc2_);
            if(_loc3_)
            {
               _loc2_ = §§pop();
               §§push(_loc2_);
            }
            §§pop().dynaLibName = §§pop();
            §§pop().dynaLibName = _loc2_;
         }
      }
      
      public function set dynaBmpSourceNameLeft(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.leftImage.dynaBmpSourceName = param1;
         }
      }
      
      public function set dynaBmpSourceNameMiddle(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.middleImage.dynaBmpSourceName = param1;
         }
      }
      
      public function set dynaBmpSourceNameRight(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this.rightImage.dynaBmpSourceName = param1;
         }
      }
      
      private function _HScaleThreeComponent_HGroup1_c() : HGroup
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:HGroup = new HGroup();
         if(_loc2_)
         {
            _loc1_.top = 0;
            if(!_loc3_)
            {
               _loc1_.left = 0;
               if(_loc3_)
               {
               }
               _loc1_.mxmlContent = [this._HScaleThreeComponent_BriskImageDynaLib1_i(),this._HScaleThreeComponent_BriskImageDynaLib2_i(),this._HScaleThreeComponent_BriskImageDynaLib3_i()];
               §§goto(addr71);
            }
            addr34:
            _loc1_.percentHeight = 100;
            if(!_loc3_)
            {
               _loc1_.gap = 0;
               §§goto(addr39);
            }
            §§goto(addr94);
         }
         _loc1_.percentWidth = 100;
         if(!_loc3_)
         {
            §§goto(addr34);
         }
         addr39:
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            _loc1_.verticalAlign = "middle";
            if(!(_loc3_ && _loc3_))
            {
               _loc1_.horizontalAlign = "center";
               if(_loc3_)
               {
               }
            }
            §§goto(addr71);
         }
         addr71:
         if(!(_loc3_ && _loc3_))
         {
            addr94:
            if(!_loc1_.document)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr102);
         }
         _loc1_.document = this;
         addr102:
         return _loc1_;
      }
      
      private function _HScaleThreeComponent_BriskImageDynaLib1_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(_loc1_))
         {
            _loc1_.id = "leftImage";
            if(_loc3_ || _loc3_)
            {
               if(!_loc1_.document)
               {
                  if(!_loc2_)
                  {
                     _loc1_.document = this;
                     if(_loc3_)
                     {
                     }
                  }
               }
               this.leftImage = _loc1_;
               if(_loc3_ || _loc3_)
               {
                  BindingManager.executeBindings(this,"leftImage",this.leftImage);
               }
            }
         }
         return _loc1_;
      }
      
      private function _HScaleThreeComponent_BriskImageDynaLib2_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.percentWidth = 100;
            if(!_loc2_)
            {
               _loc1_.id = "middleImage";
               if(_loc3_)
               {
               }
               §§goto(addr64);
            }
            addr47:
            _loc1_.document = this;
            if(!(_loc2_ && _loc3_))
            {
               §§goto(addr64);
            }
            §§goto(addr74);
         }
         if(!_loc1_.document)
         {
            if(!_loc2_)
            {
               §§goto(addr47);
            }
            §§goto(addr64);
         }
         addr64:
         this.middleImage = _loc1_;
         if(!(_loc2_ && _loc3_))
         {
            addr74:
            BindingManager.executeBindings(this,"middleImage",this.middleImage);
         }
         return _loc1_;
      }
      
      private function _HScaleThreeComponent_BriskImageDynaLib3_i() : BriskImageDynaLib
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:BriskImageDynaLib = new BriskImageDynaLib();
         if(!(_loc3_ && _loc3_))
         {
            _loc1_.id = "rightImage";
            if(!_loc3_)
            {
               if(!_loc1_.document)
               {
                  if(_loc2_ || Boolean(_loc1_))
                  {
                     _loc1_.document = this;
                     if(_loc3_ && Boolean(_loc1_))
                     {
                     }
                     addr73:
                     BindingManager.executeBindings(this,"rightImage",this.rightImage);
                  }
               }
               this.rightImage = _loc1_;
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
            }
         }
         return _loc1_;
      }
      
      [Bindable(event="propertyChange")]
      public function get leftImage() : BriskImageDynaLib
      {
         return this._1721435540leftImage;
      }
      
      public function set leftImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Object = this._1721435540leftImage;
         if(_loc3_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._1721435540leftImage = param1;
                  if(_loc4_ && Boolean(this))
                  {
                  }
               }
               addr69:
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"leftImage",_loc2_,param1));
            }
            §§goto(addr77);
         }
         if(this.hasEventListener("propertyChange"))
         {
            if(!(_loc4_ && _loc3_))
            {
               §§goto(addr69);
            }
         }
         addr77:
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
         if(_loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc4_ && Boolean(this)))
               {
                  this._400725190middleImage = param1;
                  if(_loc3_ || _loc3_)
                  {
                  }
                  addr64:
                  this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"middleImage",_loc2_,param1));
               }
               if(this.hasEventListener("propertyChange"))
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr64);
                  }
               }
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rightImage() : BriskImageDynaLib
      {
         return this._1408178017rightImage;
      }
      
      public function set rightImage(param1:BriskImageDynaLib) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._1408178017rightImage;
         if(_loc4_ || _loc3_)
         {
            if(_loc2_ !== param1)
            {
               if(_loc3_)
               {
               }
               addr54:
               if(this.hasEventListener("propertyChange"))
               {
                  if(!_loc3_)
                  {
                     this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rightImage",_loc2_,param1));
                  }
               }
            }
            §§goto(addr68);
         }
         this._1408178017rightImage = param1;
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr54);
         }
         addr68:
      }
   }
}

