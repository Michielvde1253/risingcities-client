package net.bigpoint.field3d.controlls.mousecontrol
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import net.bigpoint.field3d.interfaces.IFieldScroll;
   
   public class MouseClickFieldControl extends EventDispatcher
   {
      public static const ON_FIELD_CLICK:String = "ON_FIELD_CLICK";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || MouseClickFieldControl)
      {
         ON_FIELD_CLICK = "ON_FIELD_CLICK";
         if(_loc1_)
         {
         }
         §§goto(addr43);
      }
      
      public static const ON_FIELD_DRAG_START:String = "ON_FIELD_DRAG_START";
      
      if(_loc2_ || _loc1_)
      {
         §§goto(addr43);
      }
      addr43:
      
      public static const ON_FIELD_DRAG_END:String = "ON_FIELD_DRAG_END";
      
      private var _field:IFieldScroll;
      
      private var _mouseContainer:DisplayObject;
      
      private var _active:Boolean = false;
      
      private var _mouseUpContainer:DisplayObject;
      
      private var _isDragging:Boolean = false;
      
      private var _captureStart:Point;
      
      public function MouseClickFieldControl(param1:DisplayObject, param2:DisplayObject)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super();
            if(!_loc3_)
            {
               this._mouseContainer = param1;
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._mouseUpContainer = param2;
                  if(_loc4_ || Boolean(this))
                  {
                  }
               }
            }
            §§goto(addr50);
         }
         this.active = true;
         addr50:
      }
      
      private function onMouseDownHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._active)
            {
               if(!(_loc2_ && Boolean(param1)))
               {
                  this._mouseContainer.addEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                  if(_loc2_)
                  {
                  }
               }
               this._mouseUpContainer.addEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
            }
         }
      }
      
      private function onMouseMoveHandler(param1:MouseEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(!this._isDragging)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr31);
         }
         this._isDragging = true;
         if(_loc3_)
         {
            dispatchEvent(new Event(ON_FIELD_DRAG_START));
         }
         addr31:
      }
      
      private function onMouseUpHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(!this._isDragging)
            {
               if(_loc3_)
               {
               }
               addr50:
               this._isDragging = false;
               if(!_loc2_)
               {
                  this._mouseContainer.removeEventListener(MouseEvent.MOUSE_MOVE,this.onMouseMoveHandler);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr71);
               }
               addr35:
            }
            else
            {
               this.dispatchEvent(new Event(ON_FIELD_DRAG_END));
               if(!_loc2_)
               {
                  §§goto(addr50);
               }
            }
            this._mouseUpContainer.removeEventListener(MouseEvent.MOUSE_UP,this.onMouseUpHandler);
            §§goto(addr71);
         }
         this.dispatchEvent(new Event(ON_FIELD_CLICK));
         if(!_loc2_)
         {
            §§goto(addr35);
         }
         addr71:
      }
      
      public function destroy() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this.active = false;
         }
      }
      
      public function get active() : Boolean
      {
         return this._active;
      }
      
      public function set active(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            addr115:
            §§push(this._active);
            if(!(_loc3_ && _loc2_))
            {
               §§push(!§§pop());
               if(_loc2_)
               {
                  addr95:
                  §§push(§§pop());
                  if(_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                           §§pop();
                           if(!_loc3_)
                           {
                              §§push(param1);
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                           addr144:
                           this._active = param1;
                           addr147:
                           return;
                           addr81:
                        }
                        §§push(§§pop());
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc2_ || param1)
                        {
                           this._mouseContainer.addEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
                           if(_loc2_ || param1)
                           {
                              §§goto(addr81);
                           }
                           else
                           {
                              addr130:
                              this._mouseContainer.removeEventListener(MouseEvent.MOUSE_DOWN,this.onMouseDownHandler);
                              if(_loc2_ || _loc3_)
                              {
                              }
                           }
                           §§goto(addr147);
                        }
                        §§goto(addr144);
                     }
                     else
                     {
                        §§push(this._active);
                        if(!(_loc3_ && _loc2_))
                        {
                           §§push(§§pop());
                           if(_loc2_)
                           {
                           }
                        }
                     }
                     addr114:
                     §§push(!§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§pop();
                        if(_loc2_)
                        {
                        }
                        §§goto(addr144);
                     }
                  }
               }
               §§goto(addr95);
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§goto(addr130);
               }
            }
            §§goto(addr144);
         }
         §§push(param1);
         if(_loc2_ || Boolean(this))
         {
            §§goto(addr114);
         }
         §§goto(addr115);
      }
   }
}

