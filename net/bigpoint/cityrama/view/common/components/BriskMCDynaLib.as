package net.bigpoint.cityrama.view.common.components
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.system.ApplicationDomain;
   import mx.core.UIComponent;
   import net.bigpoint.as3toolbox.bitmapclip.BitmapClip;
   import net.bigpoint.cityrama.view.common.events.BriskMCDynaLibEvent;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   
   public class BriskMCDynaLib extends UIComponent
   {
      private var _preloadingDisplayDummy:DisplayObject = null;
      
      private var _displayDummyChanged:Boolean = false;
      
      private var _preloadDoneNotification:String;
      
      private var _movieClip:MovieClip;
      
      private var _bitmapClip:BitmapClip;
      
      private var _bitmapClipFramerate:int = 25;
      
      private var _dynaLibName:String;
      
      private var _dynaMCSourceName:String;
      
      private var _dynaSWFName:String;
      
      private var _dynalibChaged:Boolean;
      
      private var _dynaBMPchanged:Boolean;
      
      private var _createBitmapClip:Boolean;
      
      public function BriskMCDynaLib()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      private function createDummy() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            this._displayDummyChanged = true;
            if(_loc2_ || Boolean(this))
            {
               if(this._preloadingDisplayDummy == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr57:
               addChild(this._preloadingDisplayDummy);
               if(_loc2_ || Boolean(this))
               {
                  invalidateSize();
               }
            }
            this._preloadingDisplayDummy = new ImagePreloaderSmall();
            if(!_loc1_)
            {
               §§goto(addr57);
            }
         }
      }
      
      public function onLoadComplete(param1:Event) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         var _loc3_:Class = ApplicationDomain.currentDomain.getDefinition(this.dynaMCSourceName) as Class;
         if(!_loc4_)
         {
            this._movieClip = new _loc3_();
            if(_loc5_ || Boolean(this))
            {
               this._movieClip.name = "movieClip";
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  if(this._preloadingDisplayDummy)
                  {
                     if(!_loc4_)
                     {
                        if(this._preloadingDisplayDummy.parent)
                        {
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              removeChild(this._preloadingDisplayDummy);
                              if(_loc4_)
                              {
                              }
                           }
                        }
                        this._preloadingDisplayDummy = null;
                        if(_loc4_)
                        {
                        }
                     }
                  }
               }
               §§goto(addr91);
            }
         }
         _loc2_.removeEventListener(this._preloadDoneNotification,this.onLoadComplete);
         addr91:
         do
         {
            if(!this.numChildren)
            {
               if(_loc5_)
               {
                  if(!this._createBitmapClip)
                  {
                     if(!_loc4_)
                     {
                        addChild(this._movieClip);
                        if(_loc4_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr165);
                  }
                  this._bitmapClip = new BitmapClip(this._movieClip,_loc3_.toString(),this._bitmapClipFramerate);
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     break;
                  }
                  §§goto(addr155);
               }
               break;
            }
            removeChildAt(0);
         }
         while(!(_loc4_ && Boolean(param1)));
         
         addChild(this._bitmapClip);
         if(!_loc4_)
         {
            addr155:
            invalidateSize();
            if(!_loc4_)
            {
               dispatchEvent(new BriskMCDynaLibEvent(BriskMCDynaLibEvent.LOAD_COMPLETE));
            }
            §§goto(addr165);
         }
         addr165:
      }
      
      public function forceExternalCreation() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this.commitProperties();
         }
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:FileRuntimeLoadServiceDynamic = null;
         var _loc2_:* = false;
         if(!_loc4_)
         {
            super.commitProperties();
            if(!_loc4_)
            {
               §§push(this._dynaMCSourceName);
               if(!(_loc4_ && _loc2_))
               {
                  §§push(null);
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc3_ || _loc2_)
                     {
                        §§push(§§pop());
                        if(_loc3_)
                        {
                           if(!§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§pop();
                                 addr126:
                                 if(_loc3_)
                                 {
                                    §§push(this._dynaLibName);
                                 }
                                 this._dynalibChaged = false;
                                 if(_loc3_)
                                 {
                                    §§goto(addr131);
                                 }
                              }
                           }
                           addr64:
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 return;
                              }
                              §§goto(addr131);
                           }
                        }
                        addr83:
                        if(!§§pop())
                        {
                           if(_loc3_ || _loc3_)
                           {
                              §§pop();
                              if(_loc3_)
                              {
                                 §§push(this._dynalibChaged);
                                 if(_loc3_ || _loc2_)
                                 {
                                 }
                              }
                              addr242:
                              invalidateSize();
                              §§goto(addr131);
                           }
                           addr103:
                           §§push(§§pop());
                           if(_loc3_ || Boolean(this))
                           {
                           }
                        }
                        if(§§pop())
                        {
                           if(_loc3_)
                           {
                              this._dynaBMPchanged = false;
                              if(_loc3_)
                              {
                                 §§goto(addr126);
                              }
                           }
                           §§goto(addr131);
                        }
                        §§goto(addr227);
                     }
                     §§goto(addr229);
                  }
                  §§goto(addr61);
               }
               addr61:
               §§push(§§pop() == §§pop());
               if(!_loc4_)
               {
                  §§goto(addr64);
               }
               addr229:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
               }
               addr131:
               this._preloadDoneNotification = this.dynaLibName + this.dynaMCSourceName + "_complete";
               if(_loc3_ || Boolean(this))
               {
                  _loc1_ = FileRuntimeLoadServiceDynamic.getInstance();
                  if(_loc3_)
                  {
                     if(this._dynaSWFName != null)
                     {
                        if(!_loc4_)
                        {
                           §§push(_loc1_.checkSWFArrayLoaded([this._dynaSWFName],this._preloadDoneNotification));
                           if(!_loc4_)
                           {
                              §§push(§§pop());
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              addr227:
                              §§push(this._displayDummyChanged);
                              addr223:
                           }
                           _loc2_ = §§pop();
                           if(_loc3_ || _loc2_)
                           {
                           }
                           §§goto(addr223);
                        }
                        addr201:
                        if(_loc2_)
                        {
                           if(_loc3_)
                           {
                              _loc1_.addEventListener(this._preloadDoneNotification,this.onLoadComplete);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        else
                        {
                           this.onLoadComplete(null);
                        }
                        §§goto(addr227);
                     }
                     else
                     {
                        §§push(_loc1_.checkSWFArrayLoaded([this._dynaLibName],this._preloadDoneNotification));
                        if(_loc3_)
                        {
                           §§push(§§pop());
                           if(_loc3_)
                           {
                           }
                           §§goto(addr201);
                        }
                     }
                     _loc2_ = §§pop();
                     if(!_loc4_)
                     {
                        §§goto(addr201);
                     }
                     §§goto(addr227);
                  }
                  this.createDummy();
                  if(_loc4_)
                  {
                  }
                  §§goto(addr227);
               }
               return;
               §§push(null);
            }
            §§push(this._dynaBMPchanged);
            if(!(_loc4_ && Boolean(_loc1_)))
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  §§goto(addr83);
                  §§push(§§pop());
               }
            }
            §§goto(addr103);
         }
         this._displayDummyChanged = false;
         if(_loc3_ || _loc3_)
         {
            §§goto(addr242);
         }
         §§goto(addr131);
      }
      
      private function onError(param1:IOErrorEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._movieClip = null;
         }
      }
      
      public function set preloadingDisplayDummy(param1:DisplayObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            if(param1 != this._preloadingDisplayDummy)
            {
               if(_loc3_ || Boolean(this))
               {
                  this._preloadingDisplayDummy = param1;
                  if(_loc3_)
                  {
                  }
                  addr49:
                  invalidateProperties();
               }
            }
            §§goto(addr51);
         }
         this._displayDummyChanged = true;
         if(!_loc2_)
         {
            §§goto(addr49);
         }
         addr51:
      }
      
      public function get movieClip() : MovieClip
      {
         return this._movieClip;
      }
      
      public function get dynaLibName() : String
      {
         return this._dynaLibName;
      }
      
      public function set dynaLibName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(param1 != this._dynaLibName)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  this._dynalibChaged = true;
                  if(_loc2_)
                  {
                     this._dynaLibName = param1;
                     if(_loc2_ || _loc3_)
                     {
                     }
                  }
               }
            }
            §§goto(addr50);
         }
         invalidateProperties();
         addr50:
      }
      
      public function get dynaMCSourceName() : String
      {
         return this._dynaMCSourceName;
      }
      
      public function set dynaMCSourceName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            if(param1 != this._dynaMCSourceName)
            {
               if(_loc3_)
               {
               }
               addr55:
               this._movieClip = null;
               if(!(_loc3_ && Boolean(this)))
               {
                  addr65:
                  invalidateProperties();
               }
            }
            return;
         }
         this._dynaBMPchanged = true;
         if(_loc2_ || Boolean(this))
         {
            this._dynaMCSourceName = param1;
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         §§goto(addr55);
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            super.measure();
            if(_loc2_)
            {
               if(this._preloadingDisplayDummy)
               {
                  if(_loc2_)
                  {
                     if(this.measuredWidth == 0)
                     {
                        if(_loc2_ || Boolean(this))
                        {
                        }
                     }
                     addr48:
                     if(this.measuredHeight == 0)
                     {
                        if(_loc2_ || _loc2_)
                        {
                           this.measuredHeight = this._preloadingDisplayDummy.height;
                           if(_loc2_)
                           {
                           }
                        }
                        addr88:
                        this.measuredWidth = this._movieClip.width;
                        if(!(_loc1_ && _loc1_))
                        {
                           §§goto(addr107);
                        }
                     }
                     invalidateDisplayList();
                     if(_loc1_)
                     {
                     }
                     §§goto(addr107);
                  }
                  this.measuredHeight = this._movieClip.height;
                  §§goto(addr107);
               }
               §§goto(addr77);
            }
         }
         this.measuredWidth = this._preloadingDisplayDummy.width;
         if(!_loc1_)
         {
            §§goto(addr48);
         }
         addr77:
         if(this._movieClip)
         {
            if(!_loc1_)
            {
               if(this.measuredWidth == 0)
               {
                  if(!_loc1_)
                  {
                     §§goto(addr88);
                  }
               }
            }
            §§goto(addr107);
         }
         addr107:
         if(this.measuredHeight == 0)
         {
            if(_loc1_ && _loc2_)
            {
            }
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            super.updateDisplayList(param1,param2);
            if(_loc4_ || Boolean(param2))
            {
               if(this._preloadingDisplayDummy)
               {
                  if(_loc4_)
                  {
                  }
                  addr139:
                  this._bitmapClip.height = param2;
                  addr140:
                  return;
                  addr136:
                  addr138:
               }
               addr80:
               if(this._movieClip)
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     this._movieClip.width = param1;
                     if(!_loc5_)
                     {
                        this._movieClip.height = param2;
                        if(_loc4_)
                        {
                        }
                        §§goto(addr136);
                     }
                  }
               }
               §§push(this._bitmapClip);
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc5_ && Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr140);
               }
               §§goto(addr138);
            }
            var _loc3_:int;
            this._preloadingDisplayDummy.scaleY = _loc3_ = 1;
            this._preloadingDisplayDummy.scaleX = _loc3_;
            if(!_loc5_)
            {
               this._preloadingDisplayDummy.x = 0.5 * (param1 - this._preloadingDisplayDummy.width);
               if(!_loc5_)
               {
                  this._preloadingDisplayDummy.y = 0.5 * (param2 - this._preloadingDisplayDummy.height);
                  if(_loc4_ || Boolean(_loc3_))
                  {
                  }
               }
            }
            §§goto(addr80);
         }
         §§push(this._bitmapClip);
         if(!(_loc5_ && Boolean(param2)))
         {
            §§push(param1);
            if(_loc4_)
            {
               §§pop().width = §§pop();
               if(_loc5_)
               {
               }
               §§goto(addr140);
            }
         }
         §§goto(addr139);
      }
      
      public function get bitmapClip() : BitmapClip
      {
         return this._bitmapClip;
      }
      
      public function set createBitmapClip(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            this._createBitmapClip = param1;
         }
      }
      
      public function get dynaSWFName() : String
      {
         return this._dynaSWFName;
      }
      
      public function set dynaSWFName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._dynaSWFName = param1;
         }
      }
      
      public function set bitmapClipFramerate(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            if(param1 != this._bitmapClipFramerate)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            §§goto(addr68);
         }
         this._dynalibChaged = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._bitmapClipFramerate = param1;
            if(_loc3_ || _loc3_)
            {
               invalidateProperties();
            }
         }
         addr68:
      }
   }
}

