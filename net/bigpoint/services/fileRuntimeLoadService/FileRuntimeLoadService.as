package net.bigpoint.services.fileRuntimeLoadService
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.ImageLoader;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.LoaderStatus;
   import com.greensock.loading.SWFLoader;
   import com.greensock.loading.XMLLoader;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   
   public class FileRuntimeLoadService extends EventDispatcher
   {
      private var _wrapperLoader:LoaderMax;
      
      private var _replacePathsDict:Dictionary;
      
      private var _instanceDictionary:Dictionary;
      
      private var _loaderDictionary:Dictionary;
      
      public function FileRuntimeLoadService(param1:IEventDispatcher = null)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            super(param1);
            if(_loc2_ || Boolean(param1))
            {
               this._wrapperLoader = new LoaderMax({"integrateProgress":false});
               if(_loc2_ || Boolean(param1))
               {
                  this._instanceDictionary = new Dictionary();
                  if(_loc3_ && _loc3_)
                  {
                  }
               }
            }
            this._loaderDictionary = new Dictionary();
         }
      }
      
      public function initLoadWithXml(param1:String, param2:Dictionary = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_)
         {
            §§push(this);
            if(!(_loc5_ && _loc3_))
            {
               addr47:
               if(param2 != null)
               {
                  §§push(param2);
               }
               §§pop()._replacePathsDict = §§pop();
            }
            §§goto(addr47);
            §§push(new Dictionary());
         }
         var _loc3_:URLLoader = new URLLoader();
         if(!_loc5_)
         {
            _loc3_.load(new URLRequest(param1));
            if(_loc4_)
            {
            }
            §§goto(addr67);
         }
         _loc3_.addEventListener(Event.COMPLETE,this.onXmlLoaded);
         addr67:
      }
      
      public function initLoad(param1:Dictionary = null) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this);
            if(_loc2_ || _loc3_)
            {
               addr47:
               if(param1 != null)
               {
                  §§push(param1);
               }
               §§pop()._replacePathsDict = §§pop();
               if(_loc2_)
               {
                  this.replaceUrlText();
                  if(_loc2_ || _loc2_)
                  {
                     this._wrapperLoader.load();
                  }
               }
            }
            §§goto(addr47);
            §§push(new Dictionary());
         }
      }
      
      private function onXmlLoaded(param1:Event) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:String = null;
         var _loc2_:XML = new XML((param1.target as URLLoader).data);
         if(_loc7_ || Boolean(_loc3_))
         {
            XMLLoader.parseLoaders(_loc2_,this._wrapperLoader);
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(this._wrapperLoader);
               if(!_loc6_)
               {
                  §§push(LoaderEvent.COMPLETE);
                  if(_loc7_ || Boolean(_loc2_))
                  {
                     §§pop().addEventListener(§§pop(),this.onComplete);
                     if(_loc7_ || Boolean(this))
                     {
                        §§push(this._wrapperLoader);
                        if(_loc6_ && Boolean(_loc2_))
                        {
                        }
                        addr135:
                        §§pop().addEventListener(LoaderEvent.FAIL,this.onFail);
                        addr133:
                     }
                     §§goto(addr138);
                  }
                  §§goto(addr121);
               }
               §§push(LoaderEvent.CHILD_COMPLETE);
               if(_loc7_ || Boolean(param1))
               {
                  §§pop().addEventListener(§§pop(),this.onChildComplete);
                  if(_loc6_ && Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr121);
            }
            §§goto(addr133);
            §§push(this._wrapperLoader);
         }
         §§push(this._wrapperLoader);
         if(_loc7_ || Boolean(_loc2_))
         {
            §§push(LoaderEvent.ERROR);
            if(!(_loc6_ && Boolean(this)))
            {
               addr121:
               §§pop().addEventListener(§§pop(),this.onError);
               if(_loc6_ && Boolean(_loc2_))
               {
               }
               addr138:
               for(_loc3_ in this._replacePathsDict)
               {
                  if(_loc7_ || Boolean(param1))
                  {
                     this._wrapperLoader.replaceURLText(_loc3_,this._replacePathsDict[_loc3_],true);
                  }
               }
               if(_loc7_)
               {
                  this._wrapperLoader.load();
               }
               return;
            }
         }
         §§goto(addr135);
      }
      
      private function onFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoadServiceEvent = new FileRuntimeLoadServiceEvent(FileRuntimeLoadServiceEvent.FAIL);
         if(!_loc3_)
         {
            _loc2_.text = param1.text;
            if(!_loc3_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onError(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeLoadServiceEvent = new FileRuntimeLoadServiceEvent(FileRuntimeLoadServiceEvent.ERROR);
         if(_loc3_)
         {
            _loc2_.text = param1.text;
            if(_loc3_)
            {
            }
            §§goto(addr30);
         }
         dispatchEvent(_loc2_);
         addr30:
      }
      
      private function onChildComplete(param1:LoaderEvent) : void
      {
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeLoadServiceEvent = new FileRuntimeLoadServiceEvent(FileRuntimeLoadServiceEvent.COMPLETE);
         if(_loc3_ || Boolean(param1))
         {
            _loc2_.text = param1.text;
            if(_loc4_ && Boolean(_loc2_))
            {
            }
            §§goto(addr47);
         }
         dispatchEvent(_loc2_);
         addr47:
      }
      
      public function getLoaderForObjectInstance(param1:String, param2:String, param3:Boolean = false, param4:Boolean = false) : FileRuntimeClassLoader
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc5_:FileRuntimeClassLoader = null;
         if(_loc7_)
         {
            §§push(param4);
            if(_loc7_)
            {
               §§push(§§pop());
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc7_)
                  {
                     if(§§pop())
                     {
                        addr89:
                        if(!(_loc6_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc6_)
                           {
                           }
                           addr109:
                           §§push(this.isLoaderAviable(param1));
                           if(_loc7_)
                           {
                              addr114:
                              §§push(!§§pop());
                           }
                        }
                        §§push(§§pop());
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           addr97:
                           §§push(§§pop());
                        }
                        §§goto(addr114);
                     }
                     addr62:
                     if(§§pop())
                     {
                        if(!(_loc6_ && Boolean(this)))
                        {
                           _loc5_ = this._loaderDictionary[param1] as FileRuntimeClassLoader;
                        }
                        §§goto(addr160);
                     }
                     else
                     {
                        §§push(param4);
                        if(_loc7_)
                        {
                           §§goto(addr89);
                        }
                        §§goto(addr97);
                     }
                     §§goto(addr116);
                  }
                  if(§§pop())
                  {
                     if(_loc7_)
                     {
                        addr101:
                        §§pop();
                        if(_loc7_ || Boolean(param2))
                        {
                           §§goto(addr109);
                        }
                        §§goto(addr116);
                     }
                     §§goto(addr114);
                  }
               }
               if(§§pop())
               {
                  addr116:
                  if(_loc7_ || Boolean(this))
                  {
                     this._loaderDictionary[param1] = _loc5_;
                  }
                  §§goto(addr160);
               }
               else
               {
                  _loc5_ = new FileRuntimeClassLoader(param1,param2,param3,this);
               }
               addr160:
               return _loc5_;
            }
            addr54:
            §§push(§§pop());
            if(_loc7_ || Boolean(param1))
            {
               §§goto(addr62);
            }
            §§goto(addr89);
         }
         §§push(this.isLoaderAviable(param1));
         if(!(_loc6_ && Boolean(this)))
         {
            §§goto(addr54);
         }
         §§goto(addr101);
      }
      
      public function getLoaderForImage(param1:String, param2:Boolean = false, param3:Boolean = false) : FileRuntimeImageLoader
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc4_:FileRuntimeImageLoader = null;
         if(_loc5_ || param2)
         {
            §§push(param3);
            if(_loc5_ || param2)
            {
               §§push(§§pop());
               if(!(_loc6_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc5_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           §§pop();
                           if(!_loc6_)
                           {
                              §§push(this.isLoaderAviable(param1));
                              if(_loc6_)
                              {
                              }
                              addr100:
                              §§pop();
                              if(!(_loc6_ && param2))
                              {
                                 §§push(this.isLoaderAviable(param1));
                                 if(_loc6_)
                                 {
                                 }
                                 addr114:
                                 if(!§§pop())
                                 {
                                    _loc4_ = new FileRuntimeImageLoader(param1,param2,this);
                                 }
                                 §§goto(addr152);
                              }
                           }
                           _loc4_ = new FileRuntimeImageLoader(param1,param2,this);
                           _loc4_.addEventListener(FileRuntimeLoaderEvent.COMPLETE,this.onFileComplete,false,100);
                           §§goto(addr115);
                        }
                        §§push(§§pop());
                        if(_loc5_)
                        {
                        }
                     }
                  }
                  addr97:
                  if(§§pop())
                  {
                     if(!_loc6_)
                     {
                        §§goto(addr100);
                     }
                  }
                  §§goto(addr114);
               }
               if(§§pop())
               {
                  if(_loc6_)
                  {
                  }
                  §§goto(addr114);
               }
               else
               {
                  §§push(param3);
                  if(_loc5_ || param3)
                  {
                     §§push(§§pop());
                     if(_loc6_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr97);
                  §§push(§§pop());
               }
               addr115:
               if(_loc5_)
               {
                  this._loaderDictionary[param1] = _loc4_;
               }
               addr152:
               return _loc4_;
            }
            §§goto(addr114);
            §§push(!§§pop());
         }
         _loc4_ = this._loaderDictionary[param1] as FileRuntimeImageLoader;
         §§goto(addr114);
      }
      
      private function onFileComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeClassLoader = param1.target as FileRuntimeClassLoader;
         if(!_loc3_)
         {
            if(_loc2_.uniqueInstance)
            {
               if(_loc4_)
               {
                  this._instanceDictionary[_loc2_.resFileName + "_" + _loc2_.classname] = _loc2_.getInstance();
               }
            }
         }
      }
      
      public function replaceUrlText() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:String = null;
         for(_loc1_ in this._replacePathsDict)
         {
            if(!_loc5_)
            {
               this._wrapperLoader.replaceURLText(_loc1_,this._replacePathsDict[_loc1_],true);
            }
         }
      }
      
      public function isInstanceAviable(param1:String, param2:String) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(this._instanceDictionary.hasOwnProperty(param1 + "_" + param2))
            {
               if(_loc3_)
               {
               }
               §§goto(addr31);
            }
            addr31:
            return §§pop();
            §§push(false);
         }
         §§push(true);
         if(!_loc4_)
         {
            return §§pop();
         }
         §§goto(addr31);
      }
      
      public function isImageInstanceAviable(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._instanceDictionary.hasOwnProperty(param1))
            {
               if(!_loc3_)
               {
                  §§push(true);
                  if(!_loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr27);
            }
         }
         addr27:
         false;
         return §§pop();
      }
      
      public function isLoaderAviable(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(this._instanceDictionary.hasOwnProperty(param1))
            {
               if(_loc3_)
               {
                  §§push(true);
                  if(_loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr28);
            }
         }
         addr28:
         false;
         return §§pop();
      }
      
      public function getUniqueInstance(param1:String, param2:String) : *
      {
         return this._instanceDictionary[param1 + "_" + param2];
      }
      
      public function getUniqueImageInstance(param1:String) : *
      {
         return this._instanceDictionary[param1];
      }
      
      public function getLoader(param1:String) : SWFLoader
      {
         return this._wrapperLoader.getLoader(param1) as SWFLoader;
      }
      
      public function getImageLoader(param1:String) : ImageLoader
      {
         return this._wrapperLoader.getLoader(param1) as ImageLoader;
      }
      
      public function addLoaderByXML(param1:XML) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            if(this._wrapperLoader.status != LoaderStatus.READY)
            {
               throw new Error();
            }
            if(_loc3_)
            {
               XMLLoader.parseLoaders(param1,this._wrapperLoader);
               if(_loc2_ && _loc2_)
               {
               }
               §§goto(addr52);
            }
         }
         addr52:
      }
   }
}

