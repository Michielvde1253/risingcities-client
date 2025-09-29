package net.bigpoint.services.fileRuntimeLoadService
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.LoaderMax;
   import com.greensock.loading.SWFLoader;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.optionsMenu.OptionsGlobalVariables;
   import org.bytearray.explorer.SWFExplo;
   import org.bytearray.explorer.events.SWFExplorerEvent;
   
   public class FileRuntimeLoadServiceDynamic extends EventDispatcher
   {
      private static var instance:FileRuntimeLoadServiceDynamic;
      
      private var _loadedSWFNames:Vector.<String>;
      
      private var _requestedSWFNames:Vector.<String>;
      
      private var _optionSmoothing:Boolean;
      
      private var _queueMax:LoaderMax;
      
      private var _loaderIsIdle:Boolean;
      
      private var _knownUnloadedFiles:Dictionary;
      
      private var _isReady:Boolean = false;
      
      private var _availableDefinitions:Vector.<String>;
      
      private var _libAvailableDefinitions:Dictionary;
      
      private var _requestedLibPerNotificationID:Dictionary;
      
      private var _swfNamesInProgress:Vector.<String>;
      
      private var _pathFromFlashVars:String;
      
      private var _bmpDataMovieCache:Dictionary;
      
      private var _dynamicApplication:Dictionary;
      
      public function FileRuntimeLoadServiceDynamic(param1:IEventDispatcher = null)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            super(param1);
            if(_loc3_ || _loc2_)
            {
               this._queueMax = new LoaderMax({
                  "onComplete":this.finalCompleteHandler,
                  "name":"DynamicMaxLoader",
                  "domain":"own",
                  "context":new LoaderContext(false,ApplicationDomain.currentDomain)
               });
               if(!_loc2_)
               {
                  this._queueMax.maxConnections = 2;
                  if(!(_loc2_ && Boolean(this)))
                  {
                     this._loaderIsIdle = true;
                     if(_loc3_)
                     {
                        this._knownUnloadedFiles = new Dictionary();
                        if(_loc3_)
                        {
                           this._loadedSWFNames = new Vector.<String>();
                           if(!_loc2_)
                           {
                              this._requestedSWFNames = new Vector.<String>();
                              if(_loc2_ && Boolean(this))
                              {
                              }
                           }
                        }
                        addr120:
                        this._requestedLibPerNotificationID = new Dictionary();
                        if(_loc2_ && Boolean(this))
                        {
                        }
                     }
                  }
                  addr109:
                  this._libAvailableDefinitions = new Dictionary();
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr120);
                  }
               }
               this._availableDefinitions = new Vector.<String>();
               if(!_loc2_)
               {
                  §§goto(addr109);
               }
               addr151:
               this._bmpDataMovieCache = new Dictionary();
               if(_loc3_)
               {
                  this._optionSmoothing = OptionsGlobalVariables.getInstance().highQuality;
               }
            }
            §§goto(addr162);
         }
         this._swfNamesInProgress = new Vector.<String>();
         if(!(_loc2_ && _loc3_))
         {
            §§goto(addr151);
         }
         addr162:
      }
      
      public static function getInstance() : FileRuntimeLoadServiceDynamic
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(instance);
            if(!(_loc1_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc2_)
                  {
                     instance = new FileRuntimeLoadServiceDynamic();
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         instance;
         return §§pop();
      }
      
      public function init(param1:Dictionary, param2:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            this._pathFromFlashVars = param2;
            if(!(_loc4_ && Boolean(this)))
            {
               this._knownUnloadedFiles = param1;
               if(_loc3_)
               {
               }
            }
            this.isReady = true;
         }
      }
      
      public function getFileAsMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = ApplicationDomain.currentDomain.getDefinition(param1) as Class;
         return new _loc2_();
      }
      
      public function getBitmap(param1:String, param2:String, param3:Boolean = false, param4:Boolean = false) : Bitmap
      {
         var loaderName:String;
         var itemName:String;
         var smoothing:Boolean;
         var force:Boolean;
         var mc:MovieClip;
         var found:Boolean;
         var rawDSP:DisplayObject;
         var bData:BitmapData;
         var bmp:Bitmap;
         var label:FrameLabel;
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         §§push(§§newactivation());
         if(!(_loc9_ && Boolean(param1)))
         {
            §§push(null);
            if(_loc8_)
            {
               §§pop().§§slot[5] = §§pop();
               if(_loc8_ || Boolean(this))
               {
                  §§push(§§newactivation());
                  if(!_loc9_)
                  {
                     §§push(null);
                     if(!_loc9_)
                     {
                        §§pop().§§slot[7] = §§pop();
                        if(_loc8_)
                        {
                           addr140:
                           addr141:
                           §§push(§§newactivation());
                           if(_loc8_ || param3)
                           {
                              §§push(null);
                           }
                           §§pop().§§slot[6] = false;
                           try
                           {
                              §§goto(addr142);
                           }
                           catch(e:Error)
                           {
                           }
                           §§push(§§newactivation());
                           if(!_loc9_)
                           {
                              §§push(§§pop().§§slot[5] == null);
                              if(_loc8_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc8_ || Boolean(param1))
                                    {
                                    }
                                 }
                                 §§goto(addr287);
                              }
                              §§goto(addr272);
                           }
                           §§goto(addr372);
                        }
                     }
                  }
                  addr99:
                  §§push(param3);
                  if(!_loc9_)
                  {
                     §§pop().§§slot[3] = §§pop();
                     if(_loc8_)
                     {
                        §§push(§§newactivation());
                        if(_loc8_)
                        {
                           addr108:
                           §§push(param4);
                           if(_loc8_)
                           {
                              §§pop().§§slot[4] = §§pop();
                              if(_loc8_ || Boolean(param1))
                              {
                                 this.notReadyCheck();
                                 if(_loc8_)
                                 {
                                 }
                              }
                           }
                        }
                        §§goto(addr126);
                     }
                     addr139:
                     §§goto(addr140);
                     §§push(§§newactivation());
                  }
                  §§goto(addr141);
               }
               §§push(§§newactivation());
               if(!_loc9_)
               {
                  addr126:
                  §§pop().§§slot[5] = this.getCachedBmpMC(loaderName);
                  if(_loc8_ || Boolean(this))
                  {
                  }
                  §§goto(addr142);
               }
               §§goto(addr140);
            }
            §§pop().§§slot[10] = §§pop();
            if(_loc8_ || Boolean(this))
            {
               §§push(§§newactivation());
               if(_loc9_ && Boolean(this))
               {
               }
               §§goto(addr99);
            }
            §§goto(addr142);
         }
         §§push(param1);
         if(!_loc9_)
         {
            §§pop().§§slot[1] = §§pop();
            if(!(_loc9_ && param3))
            {
               §§push(§§newactivation());
               if(_loc8_)
               {
                  §§push(param2);
               }
               §§goto(addr126);
            }
            addr142:
            var _loc6_:int = 0;
            if(_loc8_ || Boolean(this))
            {
               var _loc7_:* = mc.currentLabels;
               if(!(_loc9_ && param3))
               {
                  while(§§hasnext(_loc7_,_loc6_))
                  {
                     §§push(§§newactivation());
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§pop().§§slot[10] = §§nextvalue(_loc6_,_loc7_);
                        if(_loc9_ && Boolean(param1))
                        {
                        }
                        addr220:
                        break;
                     }
                     §§pop().§§slot[5].gotoAndStop(label.frame);
                     §§goto(addr220);
                  }
                  addr221:
               }
               while(true)
               {
                  §§push(§§newactivation());
                  if(!_loc9_)
                  {
                     if(§§pop().§§slot[10].name == itemName)
                     {
                        if(!(_loc9_ && Boolean(param1)))
                        {
                           §§push(§§newactivation());
                           if(!_loc9_)
                           {
                              §§pop().§§slot[6] = true;
                              if(_loc8_)
                              {
                                 §§push(§§newactivation());
                                 break;
                              }
                           }
                           break;
                        }
                     }
                     else
                     {
                        §§goto(addr221);
                     }
                     §§goto(addr220);
                  }
                  break;
               }
               §§goto(addr215);
            }
            if(!_loc9_)
            {
               §§push(§§newactivation());
               if(!(_loc9_ && param3))
               {
                  §§push(§§pop().§§slot[6]);
                  if(_loc8_)
                  {
                     if(!§§pop())
                     {
                        if(_loc9_)
                        {
                        }
                        §§goto(addr406);
                     }
                  }
                  addr272:
                  §§pop();
                  if(!(_loc9_ && Boolean(param2)))
                  {
                     §§push(§§newactivation());
                     if(_loc8_)
                     {
                        addr287:
                        if(§§pop().§§slot[5].numChildren < 1)
                        {
                           if(_loc8_ || param3)
                           {
                              throw new RamaCityError(this + " Error mc invalid");
                           }
                        }
                        else
                        {
                           §§push(§§newactivation());
                           if(_loc9_ && Boolean(param2))
                           {
                           }
                        }
                        §§goto(addr406);
                     }
                     §§pop().§§slot[7] = mc.getChildAt(0) as DisplayObject;
                     if(_loc8_ || param3)
                     {
                        §§push(§§newactivation());
                        if(_loc9_ && Boolean(param1))
                        {
                        }
                        §§goto(addr372);
                     }
                  }
                  §§goto(addr406);
               }
               §§pop().§§slot[8] = new BitmapData(rawDSP.width,rawDSP.height,true,0);
               if(!_loc9_)
               {
                  §§goto(addr406);
               }
            }
            §§push(§§newactivation());
            if(_loc8_)
            {
               §§pop().§§slot[9] = new Bitmap(bData);
               §§goto(addr372);
            }
            addr406:
            §§push(§§newactivation());
            if(_loc8_)
            {
               §§push(this._optionSmoothing);
               if(!(_loc9_ && Boolean(param1)))
               {
                  §§push(§§pop());
               }
               §§pop().§§slot[3] = §§pop();
               if(!_loc9_)
               {
                  §§push(§§newactivation());
                  if(!(_loc9_ && Boolean(this)))
                  {
                     §§pop().§§slot[8].draw(rawDSP,null,null,null,null,smoothing);
                     addr372:
                     if(_loc9_ && param3)
                     {
                     }
                     §§push(§§newactivation());
                  }
               }
            }
            return §§pop().§§slot[9];
         }
         §§pop().§§slot[2] = §§pop();
         if(_loc8_ || Boolean(param1))
         {
            §§push(§§newactivation());
            if(!_loc9_)
            {
               §§goto(addr99);
            }
            §§goto(addr108);
         }
         §§goto(addr139);
      }
      
      public function getBitmapData(param1:String, param2:String) : BitmapData
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc6_:FrameLabel = null;
         var _loc7_:DisplayObject = null;
         var _loc8_:BitmapData = null;
         if(_loc11_ || Boolean(param2))
         {
            this.notReadyCheck();
            if(_loc11_ || Boolean(param2))
            {
            }
            addr43:
            §§push(true);
            if(_loc12_ && Boolean(param2))
            {
            }
            addr61:
            var _loc3_:Boolean = §§pop();
            if(_loc11_)
            {
               if(!_loc3_)
               {
                  if(_loc11_)
                  {
                     return null;
                  }
               }
            }
            var _loc4_:Class = ApplicationDomain.currentDomain.getDefinition(param1) as Class;
            var _loc5_:MovieClip = new _loc4_();
            for each(_loc6_ in _loc5_.currentLabels)
            {
               if(_loc6_.name == param2)
               {
                  if(_loc11_)
                  {
                     _loc5_.gotoAndStop(_loc6_.frame);
                  }
                  break;
               }
            }
            _loc7_ = _loc5_.getChildAt(0) as DisplayObject;
            _loc8_ = new BitmapData(_loc7_.width,_loc7_.height,true,0);
            _loc8_.draw(_loc7_);
            return _loc8_;
            addr60:
         }
         if(this._libAvailableDefinitions.hasOwnProperty(param1))
         {
            §§goto(addr43);
         }
         else
         {
            §§push(false);
            if(!(_loc12_ && Boolean(this)))
            {
               §§goto(addr60);
            }
         }
         §§goto(addr61);
      }
      
      public function getFileAsBitmap(param1:String, param2:String, param3:Bitmap) : void
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc5_:Class = null;
         var _loc6_:MovieClip = null;
         var _loc7_:FrameLabel = null;
         var _loc8_:DisplayObject = null;
         var _loc9_:BitmapData = null;
         var _loc10_:Bitmap = null;
         if(_loc13_ || Boolean(param1))
         {
            this.notReadyCheck();
            if(!_loc14_)
            {
               §§goto(addr65);
            }
         }
         §§push(true);
         if(!(_loc14_ && Boolean(this)))
         {
            §§goto(addr64);
         }
         addr65:
         if(!this._libAvailableDefinitions.hasOwnProperty(param1))
         {
            §§push(false);
            if(_loc13_ || Boolean(this))
            {
               addr64:
               §§push(§§pop());
            }
         }
         var _loc4_:* = §§pop();
         if(_loc4_)
         {
            _loc5_ = ApplicationDomain.currentDomain.getDefinition(param1) as Class;
            _loc6_ = new _loc5_();
            for each(_loc7_ in _loc6_.currentLabels)
            {
               if(_loc7_.name == param2)
               {
                  if(!_loc14_)
                  {
                     _loc6_.gotoAndStop(_loc7_.frame);
                  }
                  break;
               }
            }
            _loc8_ = _loc6_.getChildAt(0) as DisplayObject;
            _loc9_ = new BitmapData(_loc8_.width,_loc8_.height,true,0);
            _loc9_.lock();
            if(_loc13_)
            {
               _loc9_.draw(_loc8_);
               if(!(_loc14_ && Boolean(param1)))
               {
                  _loc9_.unlock();
               }
            }
            param3 = _loc10_ = new Bitmap(_loc9_);
         }
         else
         {
            this._requestedSWFNames.push(param1);
         }
      }
      
      private function initHandler(param1:LoaderEvent) : void
      {
         var event:LoaderEvent;
         var test:Class;
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(§§newactivation());
         if(_loc4_ || Boolean(this))
         {
            §§pop().§§slot[2] = null;
            if(_loc4_)
            {
               §§push(§§newactivation());
            }
            try
            {
               test = ApplicationDomain.currentDomain.getDefinition(event.currentTarget.name) as Class;
               addr40:
            }
            catch(e:Error)
            {
            }
            return;
         }
         §§pop().§§slot[1] = param1;
         §§goto(addr40);
      }
      
      private function completeHandler(param1:LoaderEvent) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ByteArray = param1.currentTarget.rawContent.loaderInfo.bytes;
         var _loc3_:String = param1.currentTarget.name;
         var _loc4_:SWFExplo = new SWFExplo();
         _loc4_.addEventListener(SWFExplorerEvent.COMPLETE,this.addDefinitions);
         if(!_loc5_)
         {
            _loc4_.parse(_loc2_,"classes",_loc3_);
            if(_loc5_ && Boolean(this))
            {
            }
            §§goto(addr68);
         }
         this._loadedSWFNames.push(_loc3_);
         addr68:
      }
      
      private function addSWFtoLoad(param1:String, param2:String, param3:Boolean = false) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:SWFLoader = null;
         if(_loc6_ || Boolean(this))
         {
            this.notReadyCheck();
            if(_loc6_)
            {
            }
            §§goto(addr133);
         }
         if(param3)
         {
            if(!_loc5_)
            {
               §§push(this._queueMax);
               if(_loc6_ || Boolean(this))
               {
                  §§pop().prepend(new SWFLoader(this._pathFromFlashVars + param2,{
                     "name":param1,
                     "container":this,
                     "onError":this.onSWFError,
                     "onIOError":this.onSWFIOError,
                     "onComplete":this.completeHandler,
                     "domain":"own",
                     "context":new LoaderContext(false,ApplicationDomain.currentDomain)
                  }));
                  if(_loc6_ || Boolean(this))
                  {
                  }
                  §§goto(addr138);
               }
               addr130:
               §§pop().load();
               if(!_loc5_)
               {
                  §§goto(addr133);
               }
               §§goto(addr138);
            }
            addr133:
            this._loaderIsIdle = false;
            if(_loc6_)
            {
               addr138:
               this._swfNamesInProgress.push(param1);
            }
            return;
         }
         _loc4_ = new SWFLoader(this._pathFromFlashVars + param2,{
            "name":param1,
            "container":this,
            "onError":this.onSWFError,
            "onIOError":this.onSWFIOError,
            "onComplete":this.completeHandler,
            "domain":"own",
            "context":new LoaderContext(false,ApplicationDomain.currentDomain)
         });
         if(!_loc5_)
         {
            this._queueMax.append(_loc4_);
         }
         §§goto(addr130);
         §§push(this._queueMax);
      }
      
      public function checkSWFArrayLoaded(param1:Array, param2:String = null) : Boolean
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc6_:String = null;
         var _loc3_:Array = [];
         var _loc4_:* = false;
         var _loc5_:Boolean = true;
         for each(_loc6_ in param1)
         {
            if(!_loc9_)
            {
               if(this._libAvailableDefinitions[_loc6_] != null)
               {
                  if(_loc9_)
                  {
                     continue;
                  }
               }
               else
               {
                  §§push(false);
                  if(_loc10_ || Boolean(param2))
                  {
                     addr70:
                     §§push(§§pop());
                     if(_loc10_ || Boolean(param2))
                     {
                     }
                     addr80:
                     if(!§§pop())
                     {
                        if(_loc10_ || Boolean(param1))
                        {
                           _loc3_.push(_loc6_);
                        }
                     }
                     continue;
                  }
               }
               §§goto(addr80);
               _loc4_ = §§pop();
               §§push(_loc4_);
            }
            §§push(true);
            if(_loc10_ || Boolean(param1))
            {
            }
            §§goto(addr70);
         }
         if(!_loc9_)
         {
            if(_loc3_.length <= 0)
            {
               if(_loc10_ || Boolean(param1))
               {
                  §§push(false);
                  if(_loc10_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr135);
            }
            else if(param2)
            {
               if(!_loc9_)
               {
                  this.requestLibsCompleteNotification(param2,_loc3_);
                  if(_loc10_)
                  {
                  }
               }
               this.queueMissingLibs(_loc3_);
            }
         }
         addr135:
         _loc5_;
         return §§pop();
      }
      
      private function requestLibsCompleteNotification(param1:String, param2:Array) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param2))
         {
            if(this._requestedLibPerNotificationID.hasOwnProperty(param1))
            {
               if(_loc4_ || Boolean(param2))
               {
                  return;
               }
            }
            else
            {
               this._requestedLibPerNotificationID[param1] = param2;
            }
         }
      }
      
      private function finalCompleteHandler(param1:LoaderEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._loaderIsIdle = true;
         }
      }
      
      private function onFail(param1:LoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeLoadServiceEvent = new FileRuntimeLoadServiceEvent(FileRuntimeLoadServiceEvent.FAIL);
         if(_loc4_)
         {
            _loc2_.text = param1.text;
            if(!_loc3_)
            {
               dispatchEvent(_loc2_);
            }
         }
      }
      
      private function onSWFError(param1:LoaderEvent) : void
      {
      }
      
      private function onSWFIOError(param1:LoaderEvent) : void
      {
      }
      
      private function notReadyCheck() : void
      {
      }
      
      private function addDefinitions(param1:SWFExplorerEvent) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:String = null;
         var _loc2_:Array = new Array();
         for each(_loc3_ in param1.definitions)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               this._availableDefinitions.push(_loc3_);
               if(!_loc6_)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         if(_loc7_ || Boolean(param1))
         {
            this._libAvailableDefinitions[param1.libName] = _loc2_;
            if(!(_loc6_ && Boolean(param1)))
            {
               param1.pSWFExploInstance.removeEventListener(SWFExplorerEvent.COMPLETE,this.addDefinitions);
               if(!_loc6_)
               {
                  param1.pSWFExploInstance = null;
                  if(_loc6_)
                  {
                  }
               }
               §§goto(addr110);
            }
         }
         dispatchEvent(new Event(param1.libName));
         if(_loc7_)
         {
            §§goto(addr110);
         }
         addr110:
         this.checkRequestedLibrariesForDispatch();
      }
      
      public function classAllReadyLoaded(param1:String) : Boolean
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:int = 0;
         while(_loc2_ < this._availableDefinitions.length)
         {
            if(param1 == this._availableDefinitions[_loc2_])
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§push(true);
                  if(!_loc4_)
                  {
                     return §§pop();
                  }
                  addr52:
                  return §§pop();
               }
            }
            else
            {
               _loc2_++;
               if(_loc4_)
               {
                  break;
               }
            }
         }
         §§goto(addr52);
         §§push(false);
      }
      
      public function libAllReadyLoaded(param1:String) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(this._libAvailableDefinitions[param1] == null)
            {
               §§push(false);
               if(!(_loc3_ && _loc3_))
               {
                  addr46:
                  §§push(§§pop());
               }
            }
            return §§pop();
         }
         §§push(true);
         if(_loc3_ && Boolean(this))
         {
         }
         §§goto(addr46);
      }
      
      private function checkRequestedLibrariesForDispatch() : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(_loc9_ || _loc1_)
         {
            if(this.isEmptyDictionary(this._requestedLibPerNotificationID))
            {
               if(_loc9_)
               {
               }
            }
            var _loc1_:Array = [];
            var _loc2_:* = false;
            for(_loc3_ in this._requestedLibPerNotificationID)
            {
               if(_loc9_ || Boolean(_loc1_))
               {
                  §§push(true);
                  if(!_loc10_)
                  {
                     _loc2_ = §§pop();
                     if(!_loc10_)
                     {
                        var _loc7_:int = 0;
                        if(_loc9_)
                        {
                           var _loc8_:* = this._requestedLibPerNotificationID[_loc3_];
                           if(_loc9_)
                           {
                              for each(_loc4_ in _loc8_)
                              {
                                 if(_loc9_)
                                 {
                                 }
                              }
                              addr103:
                           }
                           while(true)
                           {
                              if(!this._libAvailableDefinitions.hasOwnProperty(_loc4_))
                              {
                                 if(_loc9_)
                                 {
                                    _loc2_ = false;
                                 }
                                 break;
                              }
                              §§goto(addr103);
                           }
                           §§goto(addr102);
                        }
                        if(_loc10_ && Boolean(_loc3_))
                        {
                        }
                        addr123:
                        dispatchEvent(new Event(_loc3_));
                        if(!(_loc9_ || Boolean(_loc3_)))
                        {
                           continue;
                        }
                     }
                     addr142:
                     _loc1_.push(_loc3_);
                     continue;
                  }
                  addr115:
                  if(!§§pop())
                  {
                     continue;
                  }
                  if(!(_loc10_ && Boolean(_loc1_)))
                  {
                     §§goto(addr123);
                  }
                  §§goto(addr142);
               }
               §§goto(addr115);
               §§push(_loc2_);
            }
            if(!(_loc10_ && _loc2_))
            {
               this.deleteKeysOfDict(this._requestedLibPerNotificationID,_loc1_);
            }
            return;
         }
      }
      
      public function loadAll() : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:String = null;
         var _loc1_:Array = [];
         for(_loc2_ in this._knownUnloadedFiles)
         {
            if(!(_loc5_ && Boolean(_loc1_)))
            {
               this.addSWFtoLoad(_loc2_,this._knownUnloadedFiles[_loc2_]);
               if(_loc5_ && Boolean(_loc1_))
               {
                  continue;
               }
            }
            _loc1_.push(_loc2_);
         }
         if(_loc6_)
         {
            this.deleteKeysOfDict(this._knownUnloadedFiles,_loc1_);
         }
      }
      
      private function queueMissingLibs(param1:Array) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc4_:String = null;
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         do
         {
            if(_loc3_ >= param1.length)
            {
               if(_loc5_ && Boolean(_loc2_))
               {
               }
               break;
            }
            _loc4_ = param1[_loc3_];
            if(_loc6_ || Boolean(this))
            {
               if(!this._knownUnloadedFiles.hasOwnProperty(_loc4_))
               {
                  continue;
               }
               if(_loc6_)
               {
                  this.addSWFtoLoad(_loc4_,this._knownUnloadedFiles[_loc4_]);
                  if(_loc5_ && Boolean(this))
                  {
                     continue;
                  }
                  _loc2_.push(_loc4_);
                  if(_loc6_)
                  {
                     continue;
                  }
               }
               this.deleteKeysOfDict(this._knownUnloadedFiles,_loc2_);
            }
         }
         while(_loc3_++, !_loc5_);
         
      }
      
      private function getCachedBmpMC(param1:String) : MovieClip
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:Class = null;
         var _loc3_:MovieClip = null;
         if(_loc4_)
         {
            if(this._bmpDataMovieCache)
            {
               if(_loc4_)
               {
                  if(this._bmpDataMovieCache[param1])
                  {
                     if(!_loc4_)
                     {
                        addr57:
                        _loc2_ = ApplicationDomain.currentDomain.getDefinition(param1) as Class;
                        _loc3_ = new _loc2_();
                        if(_loc4_ || Boolean(_loc3_))
                        {
                           this._bmpDataMovieCache[param1] = _loc3_;
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              return _loc3_;
                           }
                        }
                     }
                  }
                  §§goto(addr97);
               }
               return this._bmpDataMovieCache[param1];
            }
         }
         if(ApplicationDomain.currentDomain.hasDefinition(param1))
         {
            §§goto(addr57);
         }
         addr97:
         return new MovieClip();
      }
      
      private function deleteKeysOfDict(param1:Dictionary, param2:Array) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:int = 0;
         while(_loc3_ < param2.length)
         {
            delete param1[param2[_loc3_]];
            if(!_loc4_)
            {
               _loc3_++;
               if(!_loc5_)
               {
                  break;
               }
            }
         }
      }
      
      private function isEmptyDictionary(param1:Dictionary) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:* = param1;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc5_)
               {
                  break;
               }
               if(_loc2_ != null)
               {
                  if(_loc5_ || Boolean(_loc3_))
                  {
                     break;
                  }
               }
            }
            return true;
         }
         return false;
      }
      
      public function set optionSmoothing(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._optionSmoothing = param1;
         }
      }
      
      public function get isReady() : Boolean
      {
         return this._isReady;
      }
      
      public function set isReady(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._isReady = param1;
            if(_loc2_)
            {
            }
            §§goto(addr31);
         }
         dispatchEvent(new Event(Event.INIT));
         addr31:
      }
   }
}

