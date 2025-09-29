package net.bigpoint.itemRenderer
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Rectangle;
   import net.bigpoint.itemRenderer.interfaces.IClip;
   
   public class RendererList extends Bitmap
   {
      private var clipList:Array;
      
      private var isRendering:Boolean = false;
      
      private var rectangle:Rectangle;
      
      public function RendererList(param1:int, param2:int, param3:Boolean = true)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(_loc5_)
         {
            this.clipList = new Array();
            if(_loc5_)
            {
               super();
               if(!(_loc4_ && Boolean(param1)))
               {
                  bitmapData = new BitmapData(param1,param2,param3,0);
                  if(_loc5_ || Boolean(this))
                  {
                  }
               }
               §§goto(addr64);
            }
         }
         this.rectangle = bitmapData.rect;
         addr64:
      }
      
      public function render() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IClip = null;
         if(!_loc4_)
         {
            if(this.hasClipsChanged())
            {
               if(_loc5_)
               {
                  bitmapData.lock();
                  if(_loc5_ || Boolean(this))
                  {
                  }
               }
               addr45:
               var _loc2_:int = 0;
               for each(_loc1_ in this.clipList)
               {
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     _loc1_.renderClip(bitmapData);
                  }
               }
               if(_loc5_ || Boolean(this))
               {
                  bitmapData.unlock();
               }
            }
            return;
         }
         bitmapData.fillRect(this.rectangle,0);
         §§goto(addr45);
      }
      
      public function resize(param1:int, param2:int) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:BitmapData = null;
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(this.bitmapData.width == param1);
            if(_loc5_)
            {
               §§goto(addr107);
            }
            §§pop();
            if(_loc4_)
            {
            }
            §§goto(addr64);
         }
         §§push(this.bitmapData.height == param2);
         if(!_loc4_)
         {
            §§goto(addr55);
         }
         addr107:
         §§push(!§§pop());
         if(_loc5_)
         {
            if(!§§pop())
            {
               if(_loc4_)
               {
               }
               addr55:
               §§push(!§§pop());
               if(_loc5_ || Boolean(param2))
               {
               }
            }
            if(§§pop())
            {
               addr64:
               _loc3_ = new BitmapData(param1,param2,this.bitmapData.transparent,0);
               if(_loc5_ || Boolean(this))
               {
                  this.bitmapData = _loc3_;
                  if(_loc5_ || Boolean(param2))
                  {
                     this.rectangle = bitmapData.rect;
                     if(_loc5_)
                     {
                     }
                  }
                  return true;
               }
            }
            §§push(false);
         }
         return §§pop();
      }
      
      public function addClip(param1:IClip) : IClip
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            §§push(this.clipList);
            if(_loc3_)
            {
               if(§§pop().indexOf(param1) == -1)
               {
                  if(_loc3_)
                  {
                     §§push(this.clipList);
                  }
               }
            }
            §§pop().push(param1);
         }
         return param1;
      }
      
      public function hasClip(param1:IClip) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         §§push(this.clipList.indexOf(param1) == -1);
         if(!_loc2_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function removeClip(param1:IClip) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:int = int(this.clipList.indexOf(param1));
         if(!(_loc3_ && Boolean(this)))
         {
            if(_loc2_ == -1)
            {
               if(_loc3_)
               {
               }
               §§goto(addr51);
            }
            this.clipList.splice(_loc2_,1);
            addr51:
            return §§pop();
            §§push(true);
         }
         §§push(false);
         if(_loc4_)
         {
            return §§pop();
         }
         §§goto(addr51);
      }
      
      public function removeAllClips() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:IClip = null;
         for each(_loc1_ in this.clipList)
         {
            if(!_loc4_)
            {
               this.removeClip(_loc1_);
            }
         }
      }
      
      private function hasClipsChanged() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:IClip = null;
         var _loc2_:int = 0;
         var _loc3_:* = this.clipList;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(_loc1_.hasChanged);
                  if(_loc4_)
                  {
                     §§push(§§pop());
                     if(!(_loc5_ && _loc3_))
                     {
                        if(!§§pop())
                        {
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              §§pop();
                              if(!_loc5_)
                              {
                                 §§push(_loc1_.forceNewRender);
                                 if(_loc4_)
                                 {
                                 }
                              }
                              break;
                           }
                           §§goto(addr90);
                        }
                        addr81:
                        if(§§pop())
                        {
                           if(!(_loc5_ && _loc3_))
                           {
                              break;
                           }
                        }
                        continue;
                     }
                  }
                  §§push(§§pop());
                  if(!_loc5_)
                  {
                     §§goto(addr81);
                  }
                  §§goto(addr90);
               }
               break;
            }
            return false;
         }
         addr90:
         true;
         return §§pop();
      }
      
      public function startRendering() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            if(!this.isRendering)
            {
               if(!(_loc1_ && _loc2_))
               {
                  addEventListener(Event.ENTER_FRAME,this.onEnter);
                  if(_loc1_)
                  {
                  }
               }
               §§goto(addr44);
            }
         }
         this.isRendering = true;
         addr44:
      }
      
      public function stopRendering() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            removeEventListener(Event.ENTER_FRAME,this.onEnter);
            if(_loc2_)
            {
            }
            §§goto(addr39);
         }
         this.isRendering = false;
         addr39:
      }
      
      private function onEnter(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this.render();
         }
      }
   }
}

