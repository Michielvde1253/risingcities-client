package net.bigpoint.cityrama.view.common.components
{
   import mx.core.IVisualElement;
   import spark.layouts.supportClasses.LayoutBase;
   
   public class WheelLayout extends LayoutBase
   {
      private var _scrollPosition:Number = 0;
      
      private var _elementWidth:Number = 100;
      
      public function WheelLayout()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
         }
      }
      
      public function set elementWidth(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._elementWidth = param1;
         }
      }
      
      public function get scrollPosition() : Number
      {
         return this._scrollPosition;
      }
      
      public function set scrollPosition(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            §§push(param1);
            if(_loc3_ || _loc2_)
            {
               §§push(1);
               if(!(_loc2_ && _loc2_))
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc3_)
                     {
                        §§push(param1);
                        if(_loc2_ && Boolean(param1))
                        {
                        }
                        addr102:
                        param1 = §§pop();
                        §§goto(addr123);
                     }
                     addr72:
                     §§goto(addr112);
                  }
                  else
                  {
                     §§push(param1);
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(0);
                     }
                  }
                  addr114:
                  if(§§pop() != param1)
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§goto(addr123);
                     }
                  }
                  §§goto(addr123);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                  }
                  §§goto(addr123);
               }
               §§goto(addr112);
            }
            §§push(§§pop() - Math.floor(param1));
            if(!_loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && _loc2_))
               {
                  param1 = §§pop();
                  if(!_loc2_)
                  {
                     §§goto(addr72);
                  }
                  addr123:
                  if(_loc3_)
                  {
                     addr112:
                     §§push(this._scrollPosition);
                  }
                  this._scrollPosition = param1;
                  if(!(_loc2_ && _loc2_))
                  {
                     target.invalidateDisplayList();
                  }
                  return;
               }
               addr99:
               §§push(§§pop());
               if(!_loc2_)
               {
                  §§goto(addr102);
               }
            }
            §§goto(addr114);
         }
         §§push(Math.ceil(Math.abs(param1)) - param1);
         if(!_loc2_)
         {
            §§goto(addr99);
         }
         §§goto(addr114);
      }
      
      override public function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc4_:IVisualElement = null;
         if(!(_loc6_ && Boolean(this)))
         {
            super.updateDisplayList(param1,param2);
         }
         var _loc3_:int = int(target.numElements);
         var _loc5_:int = 0;
         while(_loc5_ < target.numElements)
         {
            _loc4_ = target.getElementAt(_loc5_) as IVisualElement;
            _loc4_.x = param1 * 0.5 + (_loc5_ - 0.5) * this._elementWidth - this._scrollPosition * this._elementWidth * _loc3_;
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               if(_loc4_.x > param1)
               {
                  if(!(_loc7_ || Boolean(param2)))
                  {
                     continue;
                  }
                  _loc4_.x -= this._elementWidth * _loc3_;
                  if(_loc7_)
                  {
                  }
               }
               if(_loc4_.x + this._elementWidth < 0)
               {
                  if(_loc6_)
                  {
                     continue;
                  }
               }
               addr126:
               _loc5_++;
               continue;
            }
            _loc4_.x += this._elementWidth * _loc3_;
            if(_loc6_)
            {
               continue;
            }
            §§goto(addr126);
         }
      }
   }
}

