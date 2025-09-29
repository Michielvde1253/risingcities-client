package net.bigpoint.cityrama.view.common.components
{
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import mx.core.UIComponent;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.cityrama.view.common.events.BriskImageDynaLibEvent;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadServiceDynamic;
   
   public class BriskImageDynaLib extends UIComponent
   {
      private var _preloadingDisplayDummy:DisplayObject = null;
      
      private var _displayDummyChanged:Boolean = false;
      
      private var _preloadDoneNotification:String;
      
      private var _bitmapSource:Bitmap;
      
      private var _maintainAspectRation:Boolean = false;
      
      private var _smoothing:Boolean = false;
      
      private var _dynaLibName:String;
      
      private var _dynaBmpSourceName:String;
      
      private var _dynaLibChanged:Boolean;
      
      private var _dynaBmpChanged:Boolean;
      
      private var _aspectRatioIsDirty:Boolean = true;
      
      private var _bitmapSourceIsDirty:Boolean = false;
      
      private var _dynaSwfFilename:String;
      
      private var _hasListenerForInit:Boolean;
      
      private var _traceableBMPid:String;
      
      public function BriskImageDynaLib()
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
         if(_loc2_ || _loc1_)
         {
            if(this._preloadingDisplayDummy == null)
            {
               if(_loc2_)
               {
                  this._preloadingDisplayDummy = new ImagePreloaderSmall();
                  if(_loc1_ && _loc1_)
                  {
                  }
                  §§goto(addr89);
               }
            }
         }
         this._preloadingDisplayDummy.x = width / 2 - this._preloadingDisplayDummy.width / 2;
         if(!(_loc1_ && Boolean(this)))
         {
            this._preloadingDisplayDummy.y = height / 2 - this._preloadingDisplayDummy.height / 2;
            if(!_loc1_)
            {
               addChild(this._preloadingDisplayDummy);
            }
         }
         addr89:
      }
      
      public function onLoadComplete(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(param1 == null);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_)
                  {
                     §§pop();
                     addr56:
                     if(_loc3_ || _loc3_)
                     {
                        §§push(param1.type == this._preloadDoneNotification);
                     }
                     this._smoothing = OptionsGlobalVariables.getInstance().highQuality;
                     if(_loc3_ || _loc3_)
                     {
                        this._bitmapSource = _loc2_.getBitmap(this._dynaLibName,this._dynaBmpSourceName,this._smoothing);
                        if(!_loc4_)
                        {
                           if(this._preloadingDisplayDummy)
                           {
                              if(_loc4_ && Boolean(_loc2_))
                              {
                              }
                              addr108:
                              removeChild(this._preloadingDisplayDummy);
                              if(_loc3_ || Boolean(this))
                              {
                              }
                           }
                           addr125:
                           do
                           {
                              if(this.numChildren)
                              {
                                 continue;
                              }
                              if(!(_loc4_ && Boolean(_loc2_)))
                              {
                                 addChild(this._bitmapSource);
                                 if(_loc3_ || _loc3_)
                                 {
                                 }
                                 addr183:
                                 dispatchEvent(new BriskImageDynaLibEvent(BriskImageDynaLibEvent.LOAD_COMPLETE));
                                 if(_loc3_ || _loc3_)
                                 {
                                    addr196:
                                 }
                                 break;
                              }
                              this._bitmapSourceIsDirty = true;
                              if(_loc3_)
                              {
                                 invalidateSize();
                                 if(_loc3_)
                                 {
                                    invalidateDisplayList();
                                    if(_loc4_ && _loc3_)
                                    {
                                    }
                                    break;
                                 }
                                 §§goto(addr183);
                              }
                              §§goto(addr196);
                           }
                           while(removeChildAt(0), _loc3_ || _loc3_);
                           
                           §§goto(addr203);
                        }
                        addr90:
                        if(this._preloadingDisplayDummy.parent)
                        {
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr108);
                           }
                        }
                     }
                  }
               }
            }
            if(§§pop())
            {
               if(!_loc4_)
               {
                  if(this._dynaBmpSourceName == this._traceableBMPid)
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr56);
               }
               §§goto(addr90);
            }
            else
            {
               _loc2_.removeEventListener(param1.type,this.onLoadComplete);
            }
            addr203:
            return;
         }
         _loc2_.removeEventListener(this._preloadDoneNotification,this.onLoadComplete);
         §§goto(addr125);
      }
      
      override protected function commitProperties() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:* = false;
         if(_loc4_ || _loc2_)
         {
            super.commitProperties();
         }
         var _loc1_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!_loc3_)
         {
            §§push(_loc1_.isReady);
            if(_loc4_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     §§push(this._dynaBmpChanged);
                     if(!_loc3_)
                     {
                        §§push(§§pop());
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(_loc4_ || Boolean(this))
                           {
                              if(!§§pop())
                              {
                                 if(_loc4_ || _loc2_)
                                 {
                                    §§pop();
                                    if(!_loc3_)
                                    {
                                       §§push(this._dynaLibChanged);
                                       if(!_loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc4_)
                                          {
                                          }
                                          addr143:
                                          addr144:
                                          if(§§pop())
                                          {
                                             if(_loc4_ || _loc2_)
                                             {
                                                §§pop();
                                                if(_loc4_)
                                                {
                                                   §§push(this._dynaLibName);
                                                   if(_loc4_ || _loc2_)
                                                   {
                                                      §§push(Boolean(§§pop().length));
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      addr236:
                                                      _loc2_ = §§pop();
                                                      if(_loc4_)
                                                      {
                                                         addr241:
                                                         if(this._dynaSwfFilename != null)
                                                         {
                                                            if(_loc4_ || Boolean(_loc1_))
                                                            {
                                                            }
                                                            addr312:
                                                            _loc1_.addEventListener(this._preloadDoneNotification,this.onLoadComplete);
                                                            if(_loc4_ || Boolean(_loc1_))
                                                            {
                                                               addr325:
                                                               this.createDummy();
                                                               if(!_loc3_)
                                                               {
                                                                  addr329:
                                                                  this._displayDummyChanged = true;
                                                                  if(_loc3_)
                                                                  {
                                                                  }
                                                               }
                                                               addr371:
                                                               invalidateDisplayList();
                                                            }
                                                            addr340:
                                                            §§goto(addr371);
                                                         }
                                                         else
                                                         {
                                                            §§push(_loc1_.checkSWFArrayLoaded([this._dynaLibName],this._preloadDoneNotification));
                                                            if(_loc4_)
                                                            {
                                                               addr290:
                                                               §§push(§§pop());
                                                               if(_loc4_ || _loc3_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         _loc2_ = §§pop();
                                                         if(!_loc3_)
                                                         {
                                                            addr301:
                                                            §§push(_loc2_);
                                                            if(_loc3_)
                                                            {
                                                            }
                                                            §§goto(addr371);
                                                         }
                                                         §§goto(addr340);
                                                      }
                                                      addr280:
                                                      §§goto(addr301);
                                                   }
                                                   addr192:
                                                   addr194:
                                                   if(§§pop() == this._traceableBMPid)
                                                   {
                                                      if(_loc4_ || _loc3_)
                                                      {
                                                      }
                                                      §§goto(addr280);
                                                   }
                                                   this._dynaBmpChanged = false;
                                                   if(_loc4_ || Boolean(this))
                                                   {
                                                   }
                                                }
                                                §§push(_loc1_.checkSWFArrayLoaded([this._dynaSwfFilename],this._preloadDoneNotification));
                                                if(_loc3_ && _loc2_)
                                                {
                                                }
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc4_ || Boolean(_loc1_))
                                             {
                                                §§push(this._dynaBmpSourceName);
                                                if(!(_loc3_ && Boolean(this)))
                                                {
                                                   §§goto(addr192);
                                                }
                                                §§goto(addr241);
                                             }
                                          }
                                          §§goto(addr340);
                                       }
                                       addr126:
                                       §§pop();
                                       if(!_loc3_)
                                       {
                                          §§push(this._dynaBmpSourceName);
                                          if(_loc4_ || _loc2_)
                                          {
                                             §§push(§§pop().length);
                                             if(_loc4_)
                                             {
                                                §§goto(addr143);
                                             }
                                             §§goto(addr290);
                                          }
                                          §§goto(addr192);
                                       }
                                       §§goto(addr312);
                                    }
                                    this._dynaLibChanged = false;
                                    if(!_loc3_)
                                    {
                                       this._preloadDoneNotification = this._dynaLibName + this._dynaBmpSourceName + "_complete";
                                       if(!(_loc3_ && _loc2_))
                                       {
                                          addr233:
                                          §§push(false);
                                          if(_loc4_)
                                          {
                                             §§goto(addr236);
                                          }
                                       }
                                       §§goto(addr371);
                                    }
                                    §§goto(addr329);
                                 }
                              }
                              if(§§pop())
                              {
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    §§push(this._dynaBmpSourceName);
                                    if(_loc4_)
                                    {
                                       §§push(§§pop());
                                       if(_loc4_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                             }
                                             §§goto(addr192);
                                          }
                                          addr106:
                                          §§push(§§pop());
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§push(§§pop());
                                             if(_loc3_ && Boolean(_loc1_))
                                             {
                                             }
                                             §§goto(addr144);
                                          }
                                          §§goto(addr236);
                                       }
                                       §§goto(addr194);
                                    }
                                    §§pop();
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§push(this._dynaLibName);
                                       if(_loc4_)
                                       {
                                          §§goto(addr106);
                                       }
                                       §§goto(addr241);
                                    }
                                    §§goto(addr192);
                                 }
                                 §§goto(addr233);
                              }
                              §§goto(addr312);
                           }
                           if(§§pop())
                           {
                              if(!_loc3_)
                              {
                                 §§goto(addr126);
                              }
                           }
                           §§goto(addr143);
                        }
                        if(§§pop())
                        {
                           if(_loc4_ || _loc2_)
                           {
                              §§goto(addr312);
                           }
                        }
                        else
                        {
                           this.onLoadComplete(null);
                           if(_loc4_)
                           {
                              §§goto(addr312);
                           }
                        }
                     }
                  }
                  addr353:
                  _loc1_.addEventListener(Event.INIT,this.handleFRLSInit);
                  if(!_loc3_)
                  {
                     this._hasListenerForInit = true;
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr371);
                     }
                  }
               }
               else
               {
                  §§push(this._hasListenerForInit);
               }
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                     §§goto(addr353);
                  }
               }
               §§goto(addr371);
            }
            §§push(§§pop());
            if(_loc4_ || Boolean(_loc1_))
            {
               _loc2_ = §§pop();
               if(_loc4_ || Boolean(this))
               {
                  §§goto(addr236);
               }
               §§goto(addr325);
            }
            else
            {
               §§goto(addr241);
            }
         }
      }
      
      private function handleFRLSInit(param1:Event) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoadServiceDynamic = FileRuntimeLoadServiceDynamic.getInstance();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.removeEventListener(Event.INIT,this.handleFRLSInit);
            if(!_loc3_)
            {
               this._dynaBmpChanged = true;
               if(_loc4_ || Boolean(param1))
               {
               }
               §§goto(addr69);
            }
            this._dynaLibChanged = true;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr69);
         }
         invalidateProperties();
         addr69:
      }
      
      public function set preloadingDisplayDummy(param1:DisplayObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1 != this._preloadingDisplayDummy)
            {
               if(_loc3_)
               {
               }
               addr39:
               this._displayDummyChanged = true;
               if(_loc3_)
               {
                  addr44:
                  invalidateProperties();
               }
            }
            return;
         }
         this._preloadingDisplayDummy = param1;
         if(_loc3_ || _loc2_)
         {
            §§goto(addr39);
         }
         §§goto(addr44);
      }
      
      public function set briskDynaVo(param1:BriskDynaVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.dynaSWFFileName = param1.dynaSwfName;
            if(_loc2_ || Boolean(param1))
            {
               this.dynaLibName = param1.dynaLibName;
               if(_loc3_)
               {
               }
               §§goto(addr43);
            }
         }
         this.dynaBmpSourceName = param1.dynaBmpName;
         addr43:
      }
      
      public function set dynaSWFFileName(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._dynaSwfFilename = param1;
         }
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
               if(_loc2_ || Boolean(param1))
               {
                  this._dynaLibChanged = true;
                  if(!_loc3_)
                  {
                     this._dynaLibName = param1;
                     if(_loc3_ && _loc2_)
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
      
      public function get dynaBmpSourceName() : String
      {
         return this._dynaBmpSourceName;
      }
      
      public function set dynaBmpSourceName(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1 != this._dynaBmpSourceName)
            {
               if(!(_loc2_ && _loc2_))
               {
                  this._dynaBmpChanged = true;
                  if(_loc3_ || Boolean(param1))
                  {
                  }
               }
               this._dynaBmpSourceName = param1;
               if(_loc2_ && Boolean(param1))
               {
               }
            }
            §§goto(addr63);
         }
         invalidateProperties();
         addr63:
      }
      
      public function get maintainAspectRation() : Boolean
      {
         return this._maintainAspectRation;
      }
      
      public function set maintainAspectRation(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            if(this._maintainAspectRation != param1)
            {
               if(_loc3_ || param1)
               {
                  this._maintainAspectRation = param1;
                  if(_loc3_ || _loc2_)
                  {
                     this._aspectRatioIsDirty = true;
                     if(_loc2_ && param1)
                     {
                     }
                  }
               }
            }
            §§goto(addr68);
         }
         invalidateDisplayList();
         addr68:
      }
      
      public function get smoothing() : Boolean
      {
         return this._smoothing;
      }
      
      public function set smoothing(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._smoothing = param1;
         }
      }
      
      public function get traceableBMPid() : String
      {
         return this._traceableBMPid;
      }
      
      public function set traceableBMPid(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._traceableBMPid = param1;
         }
      }
      
      override protected function measure() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.measure();
            if(!_loc1_)
            {
               if(this._bitmapSource)
               {
                  if(_loc2_ || _loc1_)
                  {
                     if(this.measuredWidth == 0)
                     {
                        if(_loc2_)
                        {
                           this.measuredWidth = this._bitmapSource.width;
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr73:
                        this.measuredHeight = this._bitmapSource.height;
                     }
                  }
               }
            }
            if(this.measuredHeight == 0)
            {
               if(!(_loc1_ && Boolean(this)))
               {
                  §§goto(addr73);
               }
            }
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param2))
         {
            super.updateDisplayList(param1,param2);
            if(_loc3_ || Boolean(param2))
            {
               if(this._bitmapSource)
               {
                  if(_loc3_)
                  {
                     if(this._maintainAspectRation)
                     {
                        if(!(_loc4_ && _loc3_))
                        {
                           this._bitmapSource.width = param1;
                           if(_loc3_ || Boolean(param2))
                           {
                           }
                           addr152:
                           dispatchEvent(new BriskImageDynaLibEvent(BriskImageDynaLibEvent.SIZE_CHANGED,false,true));
                        }
                     }
                     else
                     {
                        this._bitmapSource.width = param1;
                        if(_loc3_ || _loc3_)
                        {
                           addr141:
                           this._bitmapSource.height = param2;
                           if(!(_loc4_ && _loc3_))
                           {
                              §§goto(addr152);
                           }
                        }
                     }
                  }
                  addr98:
                  this._bitmapSource.x = 0.5 * (param1 - this._bitmapSource.width);
                  if(!_loc4_)
                  {
                     addr110:
                     this._bitmapSource.y = 0.5 * (param2 - this._bitmapSource.height);
                     if(!_loc4_)
                     {
                        §§goto(addr152);
                     }
                  }
               }
               §§goto(addr160);
            }
            this._bitmapSource.scaleY = this._bitmapSource.scaleX;
            if(_loc4_ && _loc3_)
            {
            }
            addr84:
            this._bitmapSource.height = param2;
            if(!_loc4_)
            {
               this._bitmapSource.scaleX = this._bitmapSource.scaleY;
               if(_loc3_)
               {
                  §§goto(addr98);
               }
               §§goto(addr110);
            }
            §§goto(addr152);
         }
         if(this._bitmapSource.height > param2)
         {
            if(_loc3_)
            {
               §§goto(addr84);
            }
            else
            {
               §§goto(addr141);
            }
         }
         §§goto(addr98);
      }
   }
}

