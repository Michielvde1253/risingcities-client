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
   
   public class FileRuntimeClassLoader extends EventDispatcher
   {
      public var resFileName:String;
      
      public var classname:String;
      
      public var uniqueInstance:Boolean;
      
      public var service:FileRuntimeLoadService;
      
      private var _instance:*;
      
      private var _swfLoader:SWFLoader;
      
      private var _hasInit:Boolean = false;
      
      private var _hasComplete:Boolean = false;
      
      public function FileRuntimeClassLoader(param1:String, param2:String, param3:Boolean, param4:FileRuntimeLoadService)
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         if(!(_loc6_ && Boolean(param1)))
         {
            super();
            if(_loc5_ || Boolean(param2))
            {
               this.resFileName = param1;
               if(_loc5_ || Boolean(param1))
               {
                  this.classname = param2;
                  if(_loc5_ || Boolean(param2))
                  {
                  }
                  addr61:
                  this.service = param4;
                  if(_loc5_)
                  {
                     LoaderMax.activate([ImageLoader]);
                     if(_loc5_)
                     {
                        addr79:
                        LoaderMax.activate([CSSLoader]);
                        if(_loc5_)
                        {
                        }
                        §§goto(addr100);
                     }
                     LoaderMax.activate([SWFLoader]);
                     if(_loc5_ || Boolean(param1))
                     {
                     }
                     addr100:
                     return;
                  }
               }
            }
            this.uniqueInstance = param3;
            if(!_loc6_)
            {
               §§goto(addr61);
            }
            §§goto(addr79);
         }
         LoaderMax.activate([XMLLoader]);
         §§goto(addr79);
      }
      
      public function load() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:FileRuntimeLoaderEvent = null;
         var _loc2_:FileRuntimeLoaderEvent = null;
         if(!_loc3_)
         {
            this._swfLoader = this.service.getLoader(this.resFileName);
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§push(this._swfLoader);
               if(!(_loc3_ && Boolean(this)))
               {
                  if(§§pop() == null)
                  {
                     if(!_loc3_)
                     {
                        _loc1_ = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.ERROR);
                        if(!(_loc3_ && _loc3_))
                        {
                           §§push(_loc1_);
                           §§push("Der SWF-Loader mit dem Namen ");
                           if(_loc4_)
                           {
                              §§push(§§pop() + this.resFileName);
                              if(!(_loc3_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() + " wurde nicht gefunden.");
                              }
                           }
                           §§pop().text = §§pop();
                           if(_loc3_)
                           {
                           }
                           addr84:
                        }
                        dispatchEvent(_loc1_);
                        §§goto(addr84);
                     }
                     §§goto(addr434);
                  }
                  else
                  {
                     §§push(this._swfLoader);
                     if(!_loc3_)
                     {
                        if(§§pop().status == LoaderStatus.COMPLETED)
                        {
                           if(!(_loc3_ && Boolean(this)))
                           {
                              _loc2_ = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
                              if(_loc4_ || Boolean(_loc1_))
                              {
                                 this.generateInstance();
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    _loc2_.instance = this._instance;
                                    if(!_loc3_)
                                    {
                                       dispatchEvent(_loc2_);
                                    }
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(this._swfLoader);
                           if(!(_loc3_ && _loc3_))
                           {
                              if(§§pop().status == LoaderStatus.LOADING)
                              {
                                 if(_loc3_ && Boolean(_loc1_))
                                 {
                                 }
                                 addr206:
                                 §§push(this._swfLoader);
                                 if(_loc4_ || Boolean(_loc2_))
                                 {
                                    §§push(LoaderEvent.FAIL);
                                    if(!(_loc3_ && Boolean(this)))
                                    {
                                       §§pop().addEventListener(§§pop(),this.onFail);
                                       if(_loc4_ || Boolean(this))
                                       {
                                          addr241:
                                          §§push(this._swfLoader);
                                          if(!_loc3_)
                                          {
                                             addr245:
                                             §§push(LoaderEvent.ERROR);
                                             if(!_loc3_)
                                             {
                                                addr249:
                                                §§pop().addEventListener(§§pop(),this.onError);
                                                if(!(_loc3_ && Boolean(this)))
                                                {
                                                   §§push(this._swfLoader);
                                                   if(_loc3_ && Boolean(_loc2_))
                                                   {
                                                      addr335:
                                                      §§push(LoaderEvent.COMPLETE);
                                                      if(_loc4_)
                                                      {
                                                         addr339:
                                                         §§pop().addEventListener(§§pop(),this.onComplete);
                                                         if(!_loc3_)
                                                         {
                                                            §§push(this._swfLoader);
                                                            if(_loc4_)
                                                            {
                                                            }
                                                            addr426:
                                                            §§pop().addEventListener(LoaderEvent.PROGRESS,this.onProgress);
                                                            addr424:
                                                            if(_loc3_)
                                                            {
                                                            }
                                                         }
                                                         addr380:
                                                         §§push(this._swfLoader);
                                                         if(_loc3_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                         §§goto(addr424);
                                                      }
                                                   }
                                                   addr398:
                                                   §§pop().addEventListener(§§pop(),this.onError);
                                                   if(_loc3_ && Boolean(this))
                                                   {
                                                   }
                                                }
                                                addr282:
                                             }
                                          }
                                          §§push(LoaderEvent.ERROR);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             §§goto(addr398);
                                          }
                                          §§goto(addr426);
                                       }
                                       addr367:
                                       §§push(this._swfLoader);
                                       if(_loc4_)
                                       {
                                          §§push(LoaderEvent.FAIL);
                                          if(_loc4_)
                                          {
                                             addr375:
                                             §§pop().addEventListener(§§pop(),this.onFail);
                                             if(!_loc3_)
                                             {
                                                §§goto(addr380);
                                             }
                                          }
                                          §§goto(addr398);
                                       }
                                       §§goto(addr426);
                                    }
                                    addr357:
                                    §§pop().addEventListener(§§pop(),this.onCancel);
                                    if(!(_loc3_ && _loc3_))
                                    {
                                       §§goto(addr367);
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(this._swfLoader);
                                 if(!(_loc3_ && Boolean(this)))
                                 {
                                    if(§§pop().status == LoaderStatus.READY)
                                    {
                                       if(_loc4_)
                                       {
                                          addr298:
                                          §§push(this._swfLoader);
                                          if(!(_loc3_ && _loc3_))
                                          {
                                             addr307:
                                             §§push(LoaderEvent.INIT);
                                             if(!(_loc3_ && Boolean(this)))
                                             {
                                                §§pop().addEventListener(§§pop(),this.onInit);
                                                if(_loc4_ || Boolean(_loc1_))
                                                {
                                                   §§push(this._swfLoader);
                                                   if(_loc3_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                   addr433:
                                                   §§pop().load();
                                                }
                                             }
                                             §§goto(addr375);
                                          }
                                          §§goto(addr335);
                                       }
                                    }
                                 }
                              }
                              §§push(LoaderEvent.CANCEL);
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr357);
                              }
                              §§goto(addr398);
                           }
                           §§push(LoaderEvent.PROGRESS);
                           if(_loc4_ || Boolean(this))
                           {
                              §§pop().addEventListener(§§pop(),this.onProgress);
                              if(!_loc3_)
                              {
                                 §§goto(addr282);
                              }
                           }
                           else
                           {
                              §§goto(addr339);
                           }
                        }
                        addr434:
                        return;
                     }
                     addr179:
                     §§push(LoaderEvent.COMPLETE);
                     if(!_loc3_)
                     {
                        §§pop().addEventListener(§§pop(),this.onComplete);
                        if(!(_loc3_ && Boolean(_loc1_)))
                        {
                           §§push(this._swfLoader);
                           if(_loc3_)
                           {
                           }
                           §§goto(addr245);
                        }
                        §§goto(addr367);
                     }
                     §§goto(addr375);
                  }
                  §§goto(addr433);
               }
               §§push(LoaderEvent.CANCEL);
               if(!_loc3_)
               {
                  §§pop().addEventListener(§§pop(),this.onCancel);
                  if(!_loc3_)
                  {
                     §§goto(addr206);
                  }
                  else
                  {
                     §§goto(addr298);
                  }
               }
               §§goto(addr398);
            }
            §§goto(addr433);
            §§push(this._swfLoader);
         }
         §§push(this._swfLoader);
         if(_loc4_)
         {
            §§push(LoaderEvent.INIT);
            if(!_loc3_)
            {
               §§pop().addEventListener(§§pop(),this.onInit);
               if(_loc4_ || Boolean(this))
               {
                  §§push(this._swfLoader);
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§goto(addr179);
                  }
                  §§goto(addr426);
               }
               §§goto(addr241);
            }
            §§goto(addr249);
         }
         §§goto(addr307);
      }
      
      private function onProgress(param1:LoaderEvent) : void
      {
      }
      
      private function onError(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
         if(_loc4_)
         {
            _loc2_.text = param1.text;
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr63);
         }
         §§push(CityramaLogger.logger);
         §§push(LogEventLevel.FATAL);
         §§push("FileRuntimeClassLoader:onError(), loader for Object ");
         if(!_loc3_)
         {
            §§push(§§pop() + param1.text);
         }
         §§pop().log(§§pop(),§§pop());
         if(!_loc3_)
         {
            dispatchEvent(_loc2_);
         }
         addr63:
      }
      
      private function onFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.FAIL);
         if(!_loc4_)
         {
            _loc2_.text = param1.text;
            if(_loc3_)
            {
               §§push(CityramaLogger.logger);
               §§push(LogEventLevel.FATAL);
               §§push("FileRuntimeClassLoader:onFail(), loader for Object ");
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(§§pop() + param1.text);
               }
               §§pop().log(§§pop(),§§pop());
               if(_loc4_ && Boolean(param1))
               {
               }
            }
            dispatchEvent(_loc2_);
         }
      }
      
      private function onCancel(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && _loc3_))
         {
            §§push(CityramaLogger.logger);
            §§push(LogEventLevel.FATAL);
            §§push("FileRuntimeClassLoader:onCancel(), loader for Object ");
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(§§pop() + param1.text);
            }
            §§pop().log(§§pop(),§§pop());
         }
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.CANCEL);
         if(_loc3_ || Boolean(this))
         {
            _loc2_.text = param1.text;
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr77);
         }
         dispatchEvent(_loc2_);
         addr77:
      }
      
      private function onFullComplete(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoaderEvent = new FileRuntimeLoaderEvent(FileRuntimeLoaderEvent.COMPLETE);
         if(!(_loc3_ && Boolean(param1)))
         {
            this.generateInstance();
            if(!_loc3_)
            {
               _loc2_.instance = this._instance;
               if(_loc4_)
               {
                  _loc2_.text = this.resFileName;
                  if(_loc4_ || Boolean(_loc2_))
                  {
                  }
               }
               §§goto(addr65);
            }
         }
         dispatchEvent(_loc2_);
         addr65:
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._hasComplete = true;
            if(_loc3_)
            {
               §§push(this._hasComplete);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!_loc2_)
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(this._hasInit);
                              if(_loc3_)
                              {
                              }
                           }
                        }
                        §§push(§§pop());
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc2_ && Boolean(param1))
                  {
                  }
               }
            }
            this.onFullComplete(param1);
         }
      }
      
      private function onInit(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._hasInit = true;
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(this._hasComplete);
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(!(_loc2_ && Boolean(this)))
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  addr69:
                  if(§§pop())
                  {
                     if(!(_loc2_ && Boolean(param1)))
                     {
                        this.onFullComplete(param1);
                     }
                  }
               }
               §§pop();
               if(_loc3_)
               {
                  §§push(this._hasInit);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop());
                  }
                  §§goto(addr69);
               }
            }
         }
      }
      
      private function generateInstance() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Class = null;
         if(_loc3_)
         {
            §§push(this.uniqueInstance);
            if(_loc3_ || _loc2_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(§§pop())
                  {
                     if(_loc2_ && Boolean(_loc1_))
                     {
                     }
                  }
                  §§goto(addr75);
               }
               addr74:
               addr75:
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  addr94:
               }
               else
               {
                  _loc1_ = this._swfLoader.getClass(this.classname);
                  if(!(_loc2_ && _loc3_))
                  {
                     this._instance = new _loc1_();
                  }
               }
               return;
               §§push(§§pop());
            }
            §§pop();
            if(!(_loc2_ && _loc2_))
            {
               §§push(this.service.isInstanceAviable(this.resFileName,this.classname));
               if(!(_loc2_ && Boolean(this)))
               {
                  §§goto(addr74);
               }
               §§goto(addr75);
            }
         }
         this._instance = this.service.getUniqueInstance(this.resFileName,this.classname);
         §§goto(addr94);
      }
      
      public function getInstance() : *
      {
         return this._instance;
      }
      
      public function dispose() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._swfLoader);
            if(_loc1_)
            {
               if(§§pop() != null)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(this._swfLoader);
                     if(_loc1_)
                     {
                        §§push(LoaderEvent.COMPLETE);
                        if(!_loc2_)
                        {
                           §§pop().removeEventListener(§§pop(),this.onComplete);
                           if(_loc1_)
                           {
                              §§push(this._swfLoader);
                              if(!(_loc2_ && Boolean(this)))
                              {
                                 §§push(LoaderEvent.CANCEL);
                                 if(_loc1_)
                                 {
                                    §§pop().removeEventListener(§§pop(),this.onCancel);
                                    if(_loc1_ || _loc1_)
                                    {
                                    }
                                 }
                              }
                           }
                        }
                        addr84:
                        §§pop().removeEventListener(§§pop(),this.onFail);
                        if(_loc1_)
                        {
                           §§push(this._swfLoader);
                           if(_loc1_)
                           {
                           }
                        }
                     }
                     §§goto(addr93);
                  }
                  §§push(this._swfLoader);
                  if(_loc1_)
                  {
                     §§push(LoaderEvent.FAIL);
                     if(_loc1_)
                     {
                        §§goto(addr84);
                     }
                     §§goto(addr97);
                  }
                  §§goto(addr93);
               }
               if(this._instance != null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr93:
               §§goto(addr113);
            }
            addr113:
            §§push(LoaderEvent.ERROR);
            if(!_loc2_)
            {
               addr97:
               §§pop().removeEventListener(§§pop(),this.onError);
               if(_loc1_)
               {
                  §§push(this._swfLoader);
               }
            }
            §§pop().removeEventListener(§§pop(),this.onProgress);
            if(_loc1_)
            {
               this._swfLoader = null;
               if(_loc2_)
               {
               }
            }
            return;
            §§push(LoaderEvent.PROGRESS);
         }
         this._instance = null;
         §§goto(addr93);
      }
   }
}

