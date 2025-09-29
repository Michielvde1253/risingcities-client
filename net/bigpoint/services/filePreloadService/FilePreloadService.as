package net.bigpoint.services.filePreloadService
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.CSSLoader;
   import com.greensock.loading.ImageLoader;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.LoaderStatus;
   import com.greensock.loading.SWFLoader;
   import com.greensock.loading.XMLLoader;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.LoaderInfo;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.text.StyleSheet;
   import flash.utils.Dictionary;
   import net.bigpoint.util.CityramaLogger;
   
   public class FilePreloadService extends EventDispatcher
   {
      private var _initialLoader:LoaderMax;
      
      private var _dictionary:Dictionary;
      
      private var _replacePathsDict:Dictionary;
      
      public function FilePreloadService()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr54);
         }
         LoaderMax.activate([ImageLoader]);
         if(_loc1_)
         {
            LoaderMax.activate([CSSLoader]);
            if(!(_loc2_ && _loc2_))
            {
               LoaderMax.activate([SWFLoader]);
               if(_loc2_ && Boolean(this))
               {
               }
            }
            §§goto(addr54);
         }
         addr54:
         LoaderMax.activate([XMLLoader]);
         if(_loc1_ || _loc1_)
         {
            this._dictionary = new Dictionary();
            if(_loc1_)
            {
               this._initialLoader = new LoaderMax();
               if(_loc1_ || _loc1_)
               {
               }
            }
            §§goto(addr91);
         }
         this.configureListener();
         addr91:
      }
      
      private function configureListener() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._initialLoader);
            if(_loc1_ || _loc2_)
            {
               §§push(LoaderEvent.COMPLETE);
               if(!_loc2_)
               {
                  §§pop().addEventListener(§§pop(),this.onComplete);
                  if(_loc1_)
                  {
                     §§push(this._initialLoader);
                     if(_loc2_ && _loc2_)
                     {
                     }
                     addr156:
                     §§push(LoaderEvent.CHILD_FAIL);
                     if(_loc1_ || _loc1_)
                     {
                        addr147:
                        §§pop().addEventListener(§§pop(),this.onChildFail);
                        if(_loc1_)
                        {
                           addr152:
                           §§push(this._initialLoader);
                           §§push(LoaderEvent.PROGRESS);
                        }
                     }
                     §§pop().addEventListener(§§pop(),this.onProgress);
                  }
                  §§goto(addr159);
               }
               §§goto(addr46);
            }
            §§push(LoaderEvent.ERROR);
            if(!_loc2_)
            {
               addr46:
               §§pop().addEventListener(§§pop(),this.onError);
               if(!_loc2_)
               {
                  §§push(this._initialLoader);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(LoaderEvent.FAIL);
                     if(!(_loc2_ && _loc1_))
                     {
                        §§pop().addEventListener(§§pop(),this.onFail);
                        if(_loc1_ || Boolean(this))
                        {
                        }
                        §§goto(addr152);
                     }
                  }
                  §§goto(addr156);
               }
               §§goto(addr159);
            }
            §§goto(addr156);
         }
         §§push(this._initialLoader);
         if(!_loc2_)
         {
            §§push(LoaderEvent.CHILD_CANCEL);
            if(!(_loc2_ && _loc2_))
            {
               §§pop().addEventListener(§§pop(),this.onChildCancel);
               if(!_loc2_)
               {
                  §§push(this._initialLoader);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push(LoaderEvent.CHILD_COMPLETE);
                     if(_loc1_)
                     {
                        §§pop().addEventListener(§§pop(),this.onChildComplete);
                        if(_loc1_)
                        {
                        }
                        addr159:
                        return;
                     }
                     §§goto(addr147);
                  }
                  §§goto(addr156);
               }
               §§push(this._initialLoader);
               if(_loc1_ || _loc1_)
               {
                  §§goto(addr156);
               }
            }
            §§goto(addr156);
         }
         §§goto(addr152);
      }
      
      public function initLoadWithXml(param1:String, param2:Dictionary = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(!_loc5_)
         {
            §§push(this);
            if(_loc4_)
            {
               addr35:
               if(param2 != null)
               {
                  §§push(param2);
               }
               §§pop()._replacePathsDict = §§pop();
            }
            §§goto(addr35);
            §§push(new Dictionary());
         }
         var _loc3_:URLLoader = new URLLoader();
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            _loc3_.load(new URLRequest(param1));
            if(_loc5_)
            {
            }
            §§goto(addr67);
         }
         _loc3_.addEventListener(Event.COMPLETE,this.onXmlLoaded);
         addr67:
      }
      
      public function initLoad(param1:Dictionary = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            §§push(this);
            if(!(_loc2_ && _loc3_))
            {
               addr53:
               if(param1 != null)
               {
                  §§push(param1);
               }
               §§pop()._replacePathsDict = §§pop();
               if(_loc3_ || _loc3_)
               {
                  this.replaceUrlText();
                  if(_loc3_)
                  {
                  }
               }
               this._initialLoader.load();
            }
            §§goto(addr53);
            §§push(new Dictionary());
         }
      }
      
      private function onXmlLoaded(param1:Event) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:XML = new XML((param1.target as URLLoader).data);
         if(!(_loc4_ && Boolean(param1)))
         {
            XMLLoader.parseLoaders(_loc2_,this._initialLoader);
            if(_loc4_ && _loc3_)
            {
            }
            §§goto(addr59);
         }
         this.replaceUrlText();
         if(_loc3_)
         {
            §§goto(addr59);
         }
         addr59:
         this._initialLoader.load();
      }
      
      private function replaceUrlText() : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:String = null;
         var _loc3_:* = this._replacePathsDict;
         for(_loc1_ in _loc3_)
         {
            if(!(_loc4_ && _loc3_))
            {
               this._initialLoader.replaceURLText(_loc1_,this._replacePathsDict[_loc1_],true);
            }
         }
      }
      
      private function onChildComplete(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.CHILD_COMPLETE);
         if(_loc3_ || Boolean(param1))
         {
            _loc2_.text = param1.target.toString();
            if(_loc4_)
            {
            }
            §§goto(addr43);
         }
         dispatchEvent(_loc2_);
         addr43:
      }
      
      private function onProgress(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.PROGRESS);
         if(!_loc4_)
         {
            _loc2_.progress = this._initialLoader.progress;
            if(_loc4_)
            {
            }
            §§goto(addr31);
         }
         dispatchEvent(_loc2_);
         addr31:
      }
      
      private function onChildFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.FAIL);
         if(_loc4_)
         {
            _loc2_.text = param1.text;
            if(!(_loc3_ && Boolean(this)))
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onChildCancel(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.CHILD_CANCEL);
         if(_loc4_ || Boolean(_loc2_))
         {
            _loc2_.text = param1.text;
            if(_loc4_ || Boolean(this))
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.FAIL);
         if(_loc4_ || Boolean(param1))
         {
            _loc2_.text = param1.text;
            if(_loc3_)
            {
            }
            §§goto(addr43);
         }
         dispatchEvent(_loc2_);
         addr43:
      }
      
      private function onError(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FilePreloadServiceEvent = new FilePreloadServiceEvent(FilePreloadServiceEvent.ERROR);
         if(_loc3_ || Boolean(_loc2_))
         {
            _loc2_.text = param1.text;
            if(!_loc4_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onComplete(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            dispatchEvent(new FilePreloadServiceEvent(FilePreloadServiceEvent.COMPLETE));
         }
      }
      
      public function get percentLoaded() : Number
      {
         return this._initialLoader.progress;
      }
      
      public function isLoaded(param1:String) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(LoaderMax.getContent(param1).rawContent != null)
            {
               if(_loc3_ || Boolean(this))
               {
                  §§push(true);
                  if(_loc3_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr41);
            }
         }
         addr41:
         false;
         return §§pop();
      }
      
      public function hasObjectDefinition(param1:String, param2:String) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc3_:SWFLoader = null;
         var _loc4_:LoaderInfo = null;
         if(!_loc6_)
         {
            if(this._dictionary.hasOwnProperty(param1 + "_" + param2))
            {
               if(_loc5_ || Boolean(param2))
               {
               }
            }
            _loc3_ = LoaderMax.getLoader(param1) as SWFLoader;
            _loc4_ = _loc3_.rawContent.loaderInfo as LoaderInfo;
            return _loc4_.applicationDomain.hasDefinition(param2);
         }
         return true;
      }
      
      public function getObjectInstance(param1:String, param2:String, param3:Boolean = false) : Object
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc5_:* = undefined;
         var _loc6_:Class = null;
         var _loc7_:SWFLoader = null;
         if(_loc10_)
         {
            §§push(param3);
            if(_loc10_ || Boolean(param2))
            {
               §§push(§§pop());
               if(_loc10_ || param3)
               {
                  §§push(§§pop());
                  if(!_loc9_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc9_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc10_)
                           {
                              §§push(Boolean(this._dictionary.hasOwnProperty(param1 + "_" + param2)));
                              if(_loc9_ && Boolean(param1))
                              {
                              }
                           }
                        }
                        §§goto(addr115);
                     }
                  }
                  addr107:
                  if(§§pop())
                  {
                     if(!(_loc9_ && Boolean(this)))
                     {
                        §§goto(addr115);
                     }
                  }
               }
               if(§§pop())
               {
                  if(_loc9_ && param3)
                  {
                  }
                  §§goto(addr115);
               }
               else
               {
                  §§push(param3);
                  if(_loc10_ || param3)
                  {
                     §§push(§§pop());
                     if(_loc10_ || Boolean(param2))
                     {
                        §§goto(addr107);
                        §§push(§§pop());
                     }
                  }
               }
               §§goto(addr115);
            }
            if(§§pop())
            {
               §§goto(addr115);
            }
            else
            {
               _loc7_ = LoaderMax.getLoader(param1) as SWFLoader;
               if(_loc7_ == null)
               {
                  if(!(_loc9_ && Boolean(param2)))
                  {
                     §§push(CityramaLogger.logger);
                     §§push("unvalid resFileName: ");
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(§§pop() + param1);
                        if(_loc10_)
                        {
                           §§push(§§pop() + ", with arguments: ");
                           if(!_loc9_)
                           {
                              §§push(§§pop() + arguments);
                           }
                        }
                     }
                     §§pop().error(§§pop());
                     if(_loc9_)
                     {
                     }
                  }
                  return null;
               }
               _loc6_ = _loc7_.getClass(param2);
               if(!_loc9_)
               {
                  if(_loc7_ == null)
                  {
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§push(CityramaLogger.logger);
                        §§push("unvalid defName: ");
                        if(!(_loc9_ && param3))
                        {
                           §§push(§§pop() + param2);
                           if(_loc10_ || Boolean(param1))
                           {
                              §§push(§§pop() + ", with arguments: ");
                              if(_loc9_ && Boolean(param2))
                              {
                              }
                              addr265:
                              §§pop().error(§§pop());
                              if(_loc10_ || Boolean(param1))
                              {
                                 return null;
                              }
                           }
                        }
                        §§goto(addr265);
                        §§push(§§pop() + arguments);
                     }
                  }
               }
               _loc5_ = new _loc6_();
            }
            §§goto(addr115);
         }
         _loc5_ = this._dictionary[param1 + "_" + param2];
         addr115:
         §§pop();
         if(!(_loc9_ && Boolean(param2)))
         {
            §§push(!this._dictionary.hasOwnProperty(param1 + "_" + param2));
         }
         _loc6_ = (_loc7_ = LoaderMax.getLoader(param1) as SWFLoader).getClass(param2);
         return this._dictionary[param1 + "_" + param2] = new _loc6_();
      }
      
      public function getXML(param1:String) : Object
      {
         return LoaderMax.getContent(param1);
      }
      
      public function getCss(param1:String) : StyleSheet
      {
         return LoaderMax.getContent(param1) as StyleSheet;
      }
      
      public function getImage(param1:String, param2:Boolean = false) : DisplayObject
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            if(param2)
            {
               if(_loc4_)
               {
                  return new Bitmap(LoaderMax.getLoader(param1).rawContent.bitmapData);
               }
            }
         }
         return LoaderMax.getContent(param1) as DisplayObject;
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         return LoaderMax.getContent(param1) as MovieClip;
      }
      
      public function getContentAsArray(param1:String) : Array
      {
         return LoaderMax.getContent(param1);
      }
      
      public function addLoaderByXML(param1:XML) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(this._initialLoader.status == LoaderStatus.READY)
            {
               if(!_loc3_)
               {
                  XMLLoader.parseLoaders(param1,this._initialLoader);
                  if(_loc3_ && _loc2_)
                  {
                  }
               }
            }
            else
            {
               CityramaLogger.logger.error("Loader is still not ready");
            }
         }
      }
   }
}

