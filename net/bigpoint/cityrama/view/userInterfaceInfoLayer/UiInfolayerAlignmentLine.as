package net.bigpoint.cityrama.view.userInterfaceInfoLayer
{
   import com.greensock.TweenMax;
   import flash.geom.Point;
   import mx.binding.BindingManager;
   import mx.core.IFlexModuleFactory;
   import mx.events.FlexEvent;
   import mx.events.PropertyChangeEvent;
   import mx.graphics.SolidColor;
   import net.bigpoint.cityrama.view.userInterfaceInfoLayer.vo.UserInterfaceInfoLayerAlignLineVo;
   import spark.components.Group;
   import spark.primitives.Rect;
   
   public class UiInfolayerAlignmentLine extends Group
   {
      private var _3496420rect:Rect;
      
      private var __moduleFactoryInitialized:Boolean = false;
      
      private var _lineVo:UserInterfaceInfoLayerAlignLineVo;
      
      public function UiInfolayerAlignmentLine()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._lineVo = new UserInterfaceInfoLayerAlignLineVo();
            if(_loc2_ || _loc1_)
            {
               super();
               if(_loc2_ || Boolean(this))
               {
                  mx_internal::_document = this;
                  if(!_loc1_)
                  {
                     this.mouseEnabled = false;
                     if(_loc2_ || Boolean(this))
                     {
                        this.mouseChildren = false;
                        if(_loc1_ && Boolean(this))
                        {
                        }
                     }
                     this.height = 2;
                     if(_loc2_ || Boolean(this))
                     {
                     }
                  }
               }
               addr106:
               this.addEventListener("creationComplete",this.___UiInfolayerAlignmentLine_Group1_creationComplete);
            }
            this.mxmlContent = [this._UiInfolayerAlignmentLine_Rect1_i()];
            if(_loc2_ || Boolean(this))
            {
               §§goto(addr106);
            }
         }
      }
      
      override public function set moduleFactory(param1:IFlexModuleFactory) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super.moduleFactory = param1;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr40);
         }
         if(this.__moduleFactoryInitialized)
         {
            if(_loc2_)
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
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super.initialize();
         }
      }
      
      public function validatePosition() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._lineVo);
            if(_loc2_ || _loc1_)
            {
               §§pop().from = this.localToGlobal(new Point());
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this._lineVo);
                  if(_loc2_)
                  {
                     §§pop().to = this.localToGlobal(new Point());
                     if(_loc2_ || Boolean(this))
                     {
                        §§push(this._lineVo);
                     }
                  }
               }
            }
            §§pop().to.x = this._lineVo.to.x + width;
         }
      }
      
      override public function move(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super.move(param1,param2);
         }
      }
      
      public function set lineId(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._lineVo.lineId = param1;
         }
      }
      
      private function creationCompleteHandler(param1:FlexEvent) : void
      {
      }
      
      public function set alignment(param1:uint) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._lineVo.alignment = param1;
         }
      }
      
      public function get lineVo() : UserInterfaceInfoLayerAlignLineVo
      {
         return this._lineVo;
      }
      
      public function setProperties(param1:Number, param2:Object, param3:Object, param4:uint, param5:int) : UiInfolayerAlignmentLine
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         if(!_loc6_)
         {
            §§push(this._lineVo);
            if(!_loc6_)
            {
               §§pop().alignment = param4;
               addr37:
               if(_loc7_)
               {
                  §§push(this._lineVo);
               }
               top = param2;
               if(!_loc6_)
               {
                  left = param3;
                  if(_loc7_)
                  {
                  }
                  §§goto(addr50);
               }
            }
            §§pop().lineId = param5;
            if(!_loc6_)
            {
               §§goto(addr37);
            }
         }
         width = param1;
         addr50:
         return this;
      }
      
      public function showDebug() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            TweenMax.to(this.rect,1,{"autoAlpha":1});
            if(_loc2_ || _loc2_)
            {
               TweenMax.to(this.rect,2,{
                  "autoAlpha":0,
                  "delay":1
               });
            }
         }
      }
      
      private function _UiInfolayerAlignmentLine_Rect1_i() : Rect
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Rect = new Rect();
         if(_loc3_ || _loc2_)
         {
            _loc1_.percentHeight = 100;
            if(_loc3_)
            {
               _loc1_.visible = false;
               if(!_loc2_)
               {
                  _loc1_.percentWidth = 100;
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     _loc1_.fill = this._UiInfolayerAlignmentLine_SolidColor1_c();
                     if(!_loc2_)
                     {
                        _loc1_.initialized(this,"rect");
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr87);
                     }
                  }
               }
            }
            this.rect = _loc1_;
            if(_loc3_)
            {
            }
            §§goto(addr87);
         }
         BindingManager.executeBindings(this,"rect",this.rect);
         addr87:
         return _loc1_;
      }
      
      private function _UiInfolayerAlignmentLine_SolidColor1_c() : SolidColor
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:SolidColor = new SolidColor();
         if(!(_loc2_ && Boolean(this)))
         {
            _loc1_.color = 14626559;
         }
         return _loc1_;
      }
      
      public function ___UiInfolayerAlignmentLine_Group1_creationComplete(param1:FlexEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this.creationCompleteHandler(param1);
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get rect() : Rect
      {
         return this._3496420rect;
      }
      
      public function set rect(param1:Rect) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Object = this._3496420rect;
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ !== param1)
            {
               if(!(_loc3_ && _loc3_))
               {
                  this._3496420rect = param1;
                  if(_loc4_)
                  {
                     if(this.hasEventListener("propertyChange"))
                     {
                        if(_loc3_)
                        {
                        }
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"rect",_loc2_,param1));
         addr68:
      }
   }
}

