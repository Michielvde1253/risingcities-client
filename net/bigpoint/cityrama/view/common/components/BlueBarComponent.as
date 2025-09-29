package net.bigpoint.cityrama.view.common.components
{
   import mx.core.IFlexModuleFactory;
   import mx.graphics.GradientEntry;
   import mx.graphics.RadialGradient;
   import spark.components.Group;
   import spark.filters.DropShadowFilter;
   import spark.primitives.Rect;
   
   public class BlueBarComponent extends Group
   {
      private var __moduleFactoryInitialized:Boolean = false;
      
      public function BlueBarComponent()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(_loc2_)
            {
               mx_internal::_document = this;
               if(_loc2_ || _loc1_)
               {
                  this.percentWidth = 100;
                  if(_loc1_)
                  {
                  }
               }
               this.percentHeight = 100;
               if(_loc2_ || _loc2_)
               {
                  this.mxmlContent = [this._BlueBarComponent_Rect1_c()];
               }
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            super.moduleFactory = param1;
            if(!_loc2_)
            {
               if(this.__moduleFactoryInitialized)
               {
                  if(_loc2_ && _loc3_)
                  {
                  }
               }
               else
               {
                  this.__moduleFactoryInitialized = true;
               }
            }
            return;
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
      
      private function _BlueBarComponent_Rect1_c() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.bottomLeftRadiusX = 10;
            if(_loc3_)
            {
            }
            §§goto(addr97);
         }
         _loc1_.bottomLeftRadiusY = 30;
         if(!(_loc2_ && Boolean(_loc1_)))
         {
            _loc1_.bottomRightRadiusX = 10;
            if(_loc3_ || Boolean(this))
            {
               _loc1_.bottomRightRadiusY = 30;
               if(_loc3_ || Boolean(_loc1_))
               {
                  _loc1_.topLeftRadiusX = 10;
                  if(_loc3_)
                  {
                  }
               }
               addr87:
               _loc1_.topRightRadiusY = 30;
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr107);
            }
            _loc1_.topLeftRadiusY = 30;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.topRightRadiusX = 10;
               if(_loc3_)
               {
                  §§goto(addr87);
               }
               §§goto(addr124);
            }
            §§goto(addr107);
         }
         addr97:
         _loc1_.percentHeight = 100;
         if(_loc3_ || _loc2_)
         {
            addr107:
            _loc1_.percentWidth = 100;
            if(!(_loc2_ && _loc2_))
            {
               addr124:
               _loc1_.fill = this._BlueBarComponent_RadialGradient1_c();
               if(_loc3_)
               {
                  _loc1_.filters = [this._BlueBarComponent_DropShadowFilter1_c()];
                  if(_loc3_ || _loc3_)
                  {
                  }
               }
            }
            §§goto(addr146);
         }
         _loc1_.initialized(this,null);
         addr146:
         return _loc1_;
      }
      
      private function _BlueBarComponent_RadialGradient1_c() : RadialGradient
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:RadialGradient = new RadialGradient();
         if(_loc2_)
         {
            _loc1_.entries = [this._BlueBarComponent_GradientEntry1_c()];
         }
         return _loc1_;
      }
      
      private function _BlueBarComponent_GradientEntry1_c() : GradientEntry
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:GradientEntry = new GradientEntry();
         if(_loc3_)
         {
            _loc1_.color = 165328;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.ratio = 0.5;
               if(_loc3_ || _loc3_)
               {
               }
            }
            §§goto(addr50);
         }
         _loc1_.alpha = 0.45;
         addr50:
         return _loc1_;
      }
      
      private function _BlueBarComponent_DropShadowFilter1_c() : DropShadowFilter
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:DropShadowFilter = new DropShadowFilter();
         if(!(_loc3_ && _loc2_))
         {
            _loc1_.distance = 0;
            if(_loc2_)
            {
               _loc1_.blurX = 3;
               if(_loc2_ || _loc3_)
               {
                  _loc1_.blurY = 3;
                  if(_loc2_ || Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr73);
            }
         }
         _loc1_.color = 165328;
         if(_loc2_ || _loc2_)
         {
            §§goto(addr73);
         }
         addr73:
         _loc1_.alpha = 0.45;
         return _loc1_;
      }
   }
}

