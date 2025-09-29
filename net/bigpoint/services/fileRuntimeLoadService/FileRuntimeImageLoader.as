package net.bigpoint.services.fileRuntimeLoadService
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.CSSLoader;
   import com.greensock.loading.ImageLoader;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.LoaderStatus;
   import com.greensock.loading.SWFLoader;
   import com.greensock.loading.XMLLoader;
   import flash.events.EventDispatcher;
   import mx.logging.LogEventLevel;
   import net.bigpoint.util.CityramaLogger;
   
   public class FileRuntimeImageLoader extends EventDispatcher
   {
      public var uniqueInstance:Boolean;
      
      public var service:FileRuntimeLoadService;
      
      private var _instance:*;
      
      private var _imageLoader:ImageLoader;
      
      private var _hasInit:Boolean = false;
      
      private var _hasComplete:Boolean = false;
      
      private var resFileName:String;
      
      public function FileRuntimeImageLoader(param1:String, param2:Boolean, param3:FileRuntimeLoadService)
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            super();
            if(!_loc5_)
            {
               this.resFileName = param1;
               if(_loc4_ || param2)
               {
                  this.uniqueInstance = param2;
                  if(_loc4_ || Boolean(param3))
                  {
                  }
               }
               §§goto(addr105);
            }
            §§goto(addr61);
         }
         this.service = param3;
         if(_loc4_ || Boolean(this))
         {
            addr61:
            LoaderMax.activate([ImageLoader]);
            if(_loc4_ || param2)
            {
               LoaderMax.activate([CSSLoader]);
               addr72:
               if(!(_loc5_ && Boolean(this)))
               {
                  LoaderMax.activate([SWFLoader]);
                  if(_loc4_ || param2)
                  {
                  }
               }
               LoaderMax.activate([XMLLoader]);
            }
            addr105:
            return;
         }
         §§goto(addr72);
      }
      
      public function load() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:FileRuntimeLoaderEvent = null;
         var _loc2_:FileRuntimeLoaderEvent = null;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            this._imageLoader = this.service.getImageLoader(this.resFileName);
            if(_loc4_ || Boolean(this))
            {
               §§push(this._imageLoader);
               if(_loc4_ || Boolean(_loc1_))
               {
                  if(§§pop() == null)
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        _loc1_ = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.ERROR);
                        if(_loc4_)
                        {
                           §§push(_loc1_);
                           §§push("Der SWF-Loader mit dem Namen ");
                           if(!_loc3_)
                           {
                              §§push(§§pop() + this.resFileName);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(§§pop() + " wurde nicht gefunden.");
                              }
                           }
                           §§pop().text = §§pop();
                           if(_loc4_ || Boolean(this))
                           {
                              dispatchEvent(_loc1_);
                           }
                        }
                     }
                     else
                     {
                        addr287:
                     }
                  }
                  else
                  {
                     §§push(this._imageLoader);
                     if(!(_loc3_ && Boolean(_loc2_)))
                     {
                        if(§§pop().status == LoaderStatus.COMPLETED)
                        {
                           if(!_loc3_)
                           {
                              _loc2_ = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
                              if(_loc4_)
                              {
                                 this.generateInstance();
                                 if(_loc4_)
                                 {
                                    _loc2_.instance = this._instance;
                                    if(_loc4_ || _loc3_)
                                    {
                                    }
                                    addr136:
                                 }
                              }
                              dispatchEvent(_loc2_);
                              §§goto(addr136);
                           }
                           else
                           {
                              addr170:
                              §§push(this._imageLoader);
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 §§push(LoaderEvent.COMPLETE);
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    §§pop().addEventListener(§§pop(),this.onComplete);
                                    if(_loc4_ || _loc3_)
                                    {
                                       §§push(this._imageLoader);
                                       if(!_loc3_)
                                       {
                                          addr202:
                                          §§push(LoaderEvent.CANCEL);
                                          if(_loc4_)
                                          {
                                             §§pop().addEventListener(§§pop(),this.onCancel);
                                             if(_loc4_ || Boolean(this))
                                             {
                                                §§push(this._imageLoader);
                                                if(_loc4_ || Boolean(this))
                                                {
                                                   §§push(LoaderEvent.FAIL);
                                                   if(_loc4_ || Boolean(_loc2_))
                                                   {
                                                      §§pop().addEventListener(§§pop(),this.onFail);
                                                      if(_loc4_)
                                                      {
                                                         §§push(this._imageLoader);
                                                         if(_loc4_)
                                                         {
                                                            §§push(LoaderEvent.ERROR);
                                                            if(!(_loc3_ && _loc3_))
                                                            {
                                                               §§pop().addEventListener(§§pop(),this.onError);
                                                               if(_loc4_ || _loc3_)
                                                               {
                                                                  §§push(this._imageLoader);
                                                                  if(!(_loc3_ && Boolean(_loc1_)))
                                                                  {
                                                                     §§push(LoaderEvent.PROGRESS);
                                                                     if(!_loc4_)
                                                                     {
                                                                        addr339:
                                                                        §§pop().addEventListener(§§pop(),this.onComplete);
                                                                        if(_loc3_)
                                                                        {
                                                                        }
                                                                     }
                                                                  }
                                                                  addr371:
                                                                  §§push(LoaderEvent.FAIL);
                                                                  if(_loc3_ && _loc3_)
                                                                  {
                                                                  }
                                                               }
                                                               addr367:
                                                               §§push(this._imageLoader);
                                                               if(_loc4_)
                                                               {
                                                                  §§goto(addr371);
                                                               }
                                                            }
                                                            else
                                                            {
                                                               addr316:
                                                               §§pop().addEventListener(§§pop(),this.onInit);
                                                               if(_loc4_ || _loc3_)
                                                               {
                                                                  addr326:
                                                                  §§push(this._imageLoader);
                                                                  if(_loc4_)
                                                                  {
                                                                  }
                                                                  §§goto(addr371);
                                                               }
                                                            }
                                                            addr385:
                                                            §§push(this._imageLoader);
                                                            if(_loc4_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                         }
                                                         addr438:
                                                         §§pop().load();
                                                      }
                                                   }
                                                   §§pop().addEventListener(§§pop(),this.onProgress);
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr287);
                                                   }
                                                }
                                                else
                                                {
                                                   addr312:
                                                   §§push(LoaderEvent.INIT);
                                                   if(_loc4_)
                                                   {
                                                      §§goto(addr316);
                                                   }
                                                }
                                                addr431:
                                                §§pop().addEventListener(§§pop(),this.onProgress);
                                                if(_loc3_)
                                                {
                                                }
                                             }
                                          }
                                          §§pop().addEventListener(§§pop(),this.onFail);
                                          if(!_loc3_)
                                          {
                                             §§goto(addr385);
                                          }
                                       }
                                    }
                                 }
                                 addr403:
                                 §§pop().addEventListener(§§pop(),this.onError);
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§push(this._imageLoader);
                                    if(_loc4_ || _loc3_)
                                    {
                                    }
                                    §§goto(addr438);
                                 }
                              }
                              §§push(LoaderEvent.ERROR);
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 §§goto(addr403);
                              }
                              §§goto(addr431);
                           }
                        }
                        else
                        {
                           §§push(this._imageLoader);
                           if(!_loc3_)
                           {
                              if(§§pop().status == LoaderStatus.LOADING)
                              {
                                 if(!(_loc3_ && Boolean(_loc1_)))
                                 {
                                    §§push(this._imageLoader);
                                    if(_loc3_ && Boolean(_loc1_))
                                    {
                                    }
                                    §§goto(addr202);
                                 }
                                 §§goto(addr385);
                              }
                              else
                              {
                                 §§push(this._imageLoader);
                                 if(!(_loc3_ && _loc3_))
                                 {
                                    if(§§pop().status == LoaderStatus.READY)
                                    {
                                       if(!_loc3_)
                                       {
                                          §§push(this._imageLoader);
                                          if(_loc4_ || Boolean(this))
                                          {
                                             §§goto(addr312);
                                          }
                                       }
                                       §§goto(addr326);
                                    }
                                 }
                              }
                              §§goto(addr438);
                           }
                        }
                        §§push(LoaderEvent.COMPLETE);
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr339);
                        }
                        addr362:
                        §§pop().addEventListener(§§pop(),this.onCancel);
                        if(_loc4_)
                        {
                           §§goto(addr367);
                        }
                        §§goto(addr385);
                     }
                     §§goto(addr431);
                     §§push(LoaderEvent.PROGRESS);
                  }
                  return;
               }
               §§push(LoaderEvent.INIT);
               if(_loc4_)
               {
                  §§pop().addEventListener(§§pop(),this.onInit);
                  if(_loc4_)
                  {
                     §§goto(addr170);
                  }
                  §§goto(addr367);
               }
               §§goto(addr403);
            }
            §§push(this._imageLoader);
            if(_loc4_ || Boolean(_loc1_))
            {
               §§push(LoaderEvent.CANCEL);
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  §§goto(addr362);
               }
               §§goto(addr403);
            }
            §§goto(addr170);
         }
         §§goto(addr438);
         §§push(this._imageLoader);
      }
      
      private function onProgress(param1:LoaderEvent) : void
      {
      }
      
      private function onError(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
         if(!(_loc3_ && Boolean(param1)))
         {
            _loc2_.text = param1.text;
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§push(CityramaLogger.logger);
               §§push(LogEventLevel.WARN);
               §§push("FileRuntimeImageLoader:onError(), loader for Object ");
               if(!_loc3_)
               {
                  §§push(§§pop() + param1.text);
               }
               §§pop().log(§§pop(),§§pop());
               if(_loc3_)
               {
               }
            }
            §§goto(addr68);
         }
         dispatchEvent(_loc2_);
         addr68:
      }
      
      private function onFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.FAIL);
         if(_loc4_ || Boolean(this))
         {
            §§push(CityramaLogger.logger);
            §§push(LogEventLevel.WARN);
            §§push("FileRuntimeImageLoader:onComplete(), loader for Object ");
            if(_loc4_)
            {
               §§push(§§pop() + param1.text);
            }
            §§pop().log(§§pop(),§§pop());
            if(_loc4_)
            {
               _loc2_.text = param1.text;
               if(_loc4_)
               {
                  dispatchEvent(_loc2_);
               }
            }
         }
      }
      
      private function onCancel(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.CANCEL);
         if(_loc4_)
         {
            _loc2_.text = param1.text;
            if(_loc4_)
            {
            }
            §§goto(addr68);
         }
         §§push(CityramaLogger.logger);
         §§push(LogEventLevel.WARN);
         §§push("FileRuntimeImageLoader:onCancel(), loader for Object ");
         if(_loc4_ || Boolean(this))
         {
            §§push(§§pop() + param1.text);
         }
         §§pop().log(§§pop(),§§pop());
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            dispatchEvent(_loc2_);
         }
         addr68:
      }
      
      private function onFullComplete(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
         if(!(_loc3_ && Boolean(param1)))
         {
            this.generateInstance();
            if(_loc4_ || Boolean(_loc2_))
            {
            }
            §§goto(addr70);
         }
         _loc2_.instance = this._instance;
         if(!(_loc3_ && Boolean(_loc2_)))
         {
            _loc2_.text = this.resFileName;
            if(!_loc3_)
            {
               dispatchEvent(_loc2_);
            }
         }
         addr70:
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._hasComplete = true;
            if(!_loc2_)
            {
               §§push(this._hasComplete);
               if(_loc3_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                     §§goto(addr69);
                  }
                  addr68:
                  addr69:
                  if(§§pop())
                  {
                     if(_loc2_ && _loc2_)
                     {
                     }
                  }
                  return;
                  §§push(§§pop());
               }
               §§pop();
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr69);
            }
            this.onFullComplete(param1);
            §§goto(addr69);
         }
         §§push(this._hasInit);
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr68);
         }
         §§goto(addr69);
      }
      
      private function onInit(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._hasInit = true;
            if(_loc2_ || Boolean(this))
            {
               §§push(this._hasComplete);
               if(_loc2_)
               {
                  §§push(§§pop());
                  if(_loc2_ || _loc3_)
                  {
                  }
                  addr78:
                  if(§§pop())
                  {
                     if(_loc2_ || _loc3_)
                     {
                        this.onFullComplete(param1);
                     }
                  }
               }
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§pop();
                     if(_loc2_ || Boolean(param1))
                     {
                     }
                  }
               }
               §§goto(addr78);
            }
            §§push(this._hasInit);
            if(_loc3_)
            {
            }
            §§goto(addr78);
         }
      }
      
      private function generateInstance() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this.uniqueInstance);
            if(_loc2_ || Boolean(this))
            {
               §§push(§§pop());
               if(_loc1_ && _loc1_)
               {
               }
               addr82:
               if(§§pop())
               {
                  if(!_loc1_)
                  {
                     this._instance = this.service.getUniqueImageInstance(this.resFileName);
                     if(!(_loc1_ && _loc2_))
                     {
                        addr99:
                     }
                  }
               }
               else
               {
                  this._instance = this._imageLoader.content;
               }
            }
            if(§§pop())
            {
               if(_loc2_ || _loc1_)
               {
                  §§pop();
                  if(!(_loc1_ && Boolean(this)))
                  {
                     §§push(this.service.isImageInstanceAviable(this.resFileName));
                     if(!(_loc1_ && _loc2_))
                     {
                        §§push(§§pop());
                     }
                  }
                  §§goto(addr99);
               }
            }
            §§goto(addr82);
         }
      }
      
      public function getInstance() : *
      {
         return this._instance;
      }
      
      public function dispose() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§push(this._imageLoader);
            if(_loc2_)
            {
               if(§§pop() != null)
               {
                  if(!_loc1_)
                  {
                     §§push(this._imageLoader);
                     if(_loc2_ || Boolean(this))
                     {
                        addr100:
                        §§push(LoaderEvent.COMPLETE);
                        if(_loc2_ || _loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.onComplete);
                           if(_loc2_ || _loc1_)
                           {
                           }
                           addr118:
                           §§push(this._imageLoader);
                        }
                        §§pop().removeEventListener(§§pop(),this.onFail);
                        if(_loc2_)
                        {
                           §§push(this._imageLoader);
                           if(_loc1_)
                           {
                           }
                        }
                        §§goto(addr153);
                     }
                     §§push(LoaderEvent.ERROR);
                     if(_loc2_)
                     {
                        addr113:
                        §§pop().removeEventListener(§§pop(),this.onError);
                        if(!_loc1_)
                        {
                           §§goto(addr118);
                        }
                        §§goto(addr153);
                     }
                     §§pop().removeEventListener(§§pop(),this.onProgress);
                     addr122:
                     if(_loc2_)
                     {
                     }
                     §§goto(addr153);
                  }
                  addr134:
                  this._imageLoader = null;
                  if(_loc2_)
                  {
                  }
                  §§goto(addr150);
               }
               if(this._instance != null)
               {
                  if(!(_loc1_ && Boolean(this)))
                  {
                     addr150:
                     this._instance = null;
                     §§goto(addr153);
                  }
               }
               addr153:
               return;
            }
            addr120:
            §§goto(addr122);
            §§push(LoaderEvent.PROGRESS);
         }
         §§push(this._imageLoader);
         if(_loc2_)
         {
            §§push(LoaderEvent.CANCEL);
            if(_loc2_ || _loc1_)
            {
               §§pop().removeEventListener(§§pop(),this.onCancel);
               if(!(_loc1_ && _loc2_))
               {
                  §§push(this._imageLoader);
                  if(_loc2_)
                  {
                     §§push(LoaderEvent.FAIL);
                     if(!(_loc1_ && Boolean(this)))
                     {
                        §§goto(addr100);
                     }
                     §§goto(addr113);
                  }
               }
               §§goto(addr134);
            }
            §§goto(addr122);
         }
         §§goto(addr120);
      }
   }
}

