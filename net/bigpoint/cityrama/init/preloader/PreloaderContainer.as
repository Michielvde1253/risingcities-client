package net.bigpoint.cityrama.init.preloader
{
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.utils.getTimer;
   import mx.events.RSLEvent;
   
   public class PreloaderContainer extends AbstractPreloader
   {
      private var _displayStartCount:uint = 0;
      
      private var _initProgressCount:int = 0;
      
      private var _downloadComplete:Boolean = false;
      
      private var _showingDisplay:Boolean = false;
      
      private var _startTime:int;
      
      private var rslBaseText:String = "Loading app: ";
      
      private var numberRslTotal:Number = 1;
      
      private var numberRslCurrent:Number = 1;
      
      public var preloaderDisplay:PreloaderView;
      
      public function PreloaderContainer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
      
      override protected function initCompleteHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            dispatchEvent(new Event(Event.COMPLETE));
         }
      }
      
      override protected function progressHandler(param1:ProgressEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:Number = NaN;
         if(_loc4_)
         {
            super.progressHandler(param1);
            if(_loc4_ || Boolean(this))
            {
               §§push(this.preloaderDisplay);
               if(!_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                     }
                     addr72:
                     §§push(this.preloaderDisplay);
                  }
                  else
                  {
                     this.show();
                  }
                  §§goto(addr86);
               }
               §§pop().setProgress(_loc2_);
               if(_loc3_ && Boolean(this))
               {
               }
               §§goto(addr86);
            }
            _loc2_ = Math.round(param1.bytesLoaded / param1.bytesTotal * 100);
            if(_loc4_ || _loc3_)
            {
               §§goto(addr72);
            }
            §§goto(addr86);
         }
         addr86:
      }
      
      override protected function rslProgressHandler(param1:RSLEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Number = NaN;
         if(!_loc4_)
         {
            §§push(param1.rslIndex);
            if(_loc3_)
            {
               §§push(§§pop());
               if(_loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc4_ && Boolean(_loc2_))
                     {
                     }
                  }
                  §§goto(addr44);
               }
               §§pop();
               if(_loc3_ || Boolean(this))
               {
                  §§push(param1.rslTotal);
               }
               §§goto(addr143);
            }
            addr44:
            if(§§pop())
            {
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               addr143:
               this.preloaderDisplay.setProgress(_loc2_);
            }
            return;
            §§push(§§pop());
         }
         this.numberRslTotal = param1.rslTotal;
         if(!_loc4_)
         {
            this.numberRslCurrent = param1.rslIndex;
            if(_loc3_ || _loc3_)
            {
               §§push(this);
               §§push("loading RSLs (");
               if(_loc3_ || Boolean(this))
               {
                  §§push(param1.rslIndex);
                  if(!_loc4_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(" of ");
                        if(_loc3_ || Boolean(param1))
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc3_)
                           {
                           }
                        }
                        addr115:
                        §§pop().rslBaseText = §§pop() + §§pop();
                        if(!(_loc4_ && Boolean(this)))
                        {
                           _loc2_ = Math.round(param1.bytesLoaded / param1.bytesTotal * 100);
                           if(_loc4_)
                           {
                           }
                        }
                     }
                     §§push(param1.rslTotal);
                  }
                  §§push(§§pop() + §§pop());
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr115);
               §§push(") ");
            }
            §§goto(addr143);
         }
         §§goto(addr44);
      }
      
      override protected function setDownloadProgress(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            if(!this.preloaderDisplay)
            {
            }
         }
      }
      
      override protected function setInitProgress(param1:Number, param2:Number) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(this.preloaderDisplay);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(this.preloaderDisplay);
                  }
               }
            }
            §§pop().setProgress(Math.round(param1 / param2 * 100));
         }
      }
      
      override protected function initProgressHandler(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:int = getTimer() - this._startTime;
         if(!_loc6_)
         {
            var _loc3_:* = this;
            §§push(_loc3_._initProgressCount);
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(§§pop() + 1);
            }
            var _loc4_:* = §§pop();
            if(_loc5_)
            {
               _loc3_._initProgressCount = _loc4_;
            }
            if(_loc5_ || Boolean(_loc3_))
            {
               §§push(this._initProgressCount);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§goto(addr98);
               }
               addr98:
               §§push(1);
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc6_)
                     {
                        §§push(PreloaderProgressSingleton.instance);
                        if(_loc5_ || Boolean(_loc2_))
                        {
                           addr105:
                           §§push(PreloaderProgressSingleton.STATE_POINTER_SWFLOADING_PROGRESS);
                           if(!(_loc6_ && Boolean(this)))
                           {
                              §§pop().setProgress(§§pop());
                              if(_loc5_ || Boolean(_loc3_))
                              {
                              }
                              addr160:
                              this._displayStartCount = this._initProgressCount;
                              if(_loc5_ || Boolean(param1))
                              {
                                 this.show();
                                 if(_loc5_ || Boolean(param1))
                                 {
                                    addr180:
                                    this.setDownloadProgress(100,100);
                                    if(!_loc6_)
                                    {
                                       addr186:
                                       §§push(this._showingDisplay);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§goto(addr195);
                                       }
                                       addr225:
                                       if(!§§pop())
                                       {
                                          if(!_loc6_)
                                          {
                                             §§goto(addr228);
                                          }
                                       }
                                       §§goto(addr234);
                                    }
                                    §§goto(addr225);
                                    §§push(this._downloadComplete);
                                 }
                              }
                           }
                           §§pop().setProgress(§§pop());
                           if(_loc5_)
                           {
                              §§goto(addr108);
                           }
                           §§goto(addr234);
                        }
                        addr103:
                        §§goto(addr105);
                        §§push(PreloaderProgressSingleton.STATE_POINTER_SWFLOADING_COMPLETE);
                     }
                  }
                  §§push(this._initProgressCount);
               }
               if(§§pop() == §§pop())
               {
                  if(!_loc6_)
                  {
                     §§goto(addr103);
                     §§push(PreloaderProgressSingleton.instance);
                  }
               }
               addr108:
               §§push(this._showingDisplay);
               if(!(_loc6_ && Boolean(param1)))
               {
                  §§push(!§§pop());
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     if(§§pop())
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           §§pop();
                           if(_loc5_)
                           {
                              §§push(showDisplayForInit(_loc2_,this._initProgressCount));
                              if(_loc6_)
                              {
                              }
                           }
                           §§goto(addr180);
                        }
                        §§goto(addr225);
                     }
                     if(§§pop())
                     {
                        if(_loc5_ || Boolean(this))
                        {
                           §§goto(addr160);
                        }
                        §§goto(addr180);
                     }
                     §§goto(addr186);
                  }
               }
               addr195:
               if(§§pop())
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                  }
                  addr228:
                  this.setDownloadProgress(100,100);
                  if(_loc5_)
                  {
                     addr234:
                     this.setInitProgress(this._initProgressCount,initProgressTotal);
                  }
               }
               return;
               §§push(8);
            }
         }
         this.preloaderDisplay.setProgressCount(this._initProgressCount,initProgressTotal);
         if(_loc5_ || Boolean(_loc3_))
         {
            §§goto(addr180);
         }
         §§goto(addr234);
      }
      
      private function show() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc2_)
         {
            §§push(stageWidth == 0);
            if(_loc3_ || _loc2_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(stageHeight == 0);
                     }
                  }
               }
            }
            if(!§§pop())
            {
            }
            §§goto(addr133);
         }
         try
         {
            stageWidth = stage.stageWidth;
            if(_loc3_)
            {
               stageHeight = stage.stageHeight;
               if(_loc4_ && _loc2_)
               {
               }
               §§goto(addr138);
            }
            §§goto(addr127);
         }
         catch(e:Error)
         {
            if(!_loc4_)
            {
               stageWidth = loaderInfo.width;
               if(!_loc4_)
               {
                  stageHeight = loaderInfo.height;
               }
            }
         }
         §§push(stageWidth == 0);
         if(_loc3_ || _loc1_)
         {
            if(§§pop())
            {
               if(_loc4_)
               {
               }
            }
            §§goto(addr127);
         }
         §§pop();
         if(_loc3_ || Boolean(this))
         {
            addr127:
            if(stageHeight == 0)
            {
               if(!_loc4_)
               {
                  return;
               }
            }
            else
            {
               §§goto(addr133);
            }
            §§goto(addr133);
         }
         addr133:
         this._showingDisplay = true;
         if(_loc3_)
         {
            addr138:
            createChildren();
         }
      }
   }
}

