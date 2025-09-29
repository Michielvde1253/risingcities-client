package net.bigpoint.cityrama.view.field.ui.components.fieldObjects
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPreloadable;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeImageLoader;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoadService;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoaderEvent;
   
   public class PreloadableUVObject extends Sprite implements IPreloadable
   {
      public static const PRELOADING_COMPLETE:String = "PRELOADING_COMPLETE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         PRELOADING_COMPLETE = "PRELOADING_COMPLETE";
      }
      
      private var _loadComplete:Boolean = false;
      
      private var _sheet:Bitmap;
      
      private var _texture:Bitmap;
      
      private var _light:Bitmap;
      
      private var _container:Sprite;
      
      private var _loader:FileRuntimeLoadService;
      
      private var _lightingPath:String;
      
      private var _texturePath:String;
      
      private var _sheetPath:String;
      
      public function PreloadableUVObject(param1:Sprite, param2:String, param3:String, param4:String, param5:FileRuntimeLoadService)
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         if(!(_loc9_ && Boolean(param3)))
         {
            super();
            if(!_loc9_)
            {
               this._container = param1;
               if(_loc9_ && Boolean(this))
               {
               }
               addr65:
               this._lightingPath = param4;
               §§goto(addr68);
            }
            addr45:
            this._sheetPath = param2;
            if(!(_loc9_ && Boolean(param3)))
            {
               §§goto(addr55);
            }
            §§goto(addr65);
         }
         this._loader = param5;
         if(!(_loc9_ && Boolean(param1)))
         {
            §§goto(addr45);
         }
         addr55:
         this._texturePath = param3;
         if(_loc10_ || Boolean(this))
         {
         }
         addr68:
         var _loc6_:FileRuntimeImageLoader = this._loader.getLoaderForImage(param2);
         var _loc7_:FileRuntimeImageLoader = this._loader.getLoaderForImage(param3);
         var _loc8_:FileRuntimeImageLoader = this._loader.getLoaderForImage(param4);
         if(!_loc9_)
         {
            _loc6_.addEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleSheetComplete);
            if(_loc10_ || Boolean(this))
            {
               _loc7_.addEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleTextureComplete);
               if(_loc10_ || Boolean(param1))
               {
                  _loc8_.addEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleLightComplete);
                  if(_loc9_ && Boolean(param3))
                  {
                  }
               }
               addr144:
               this.setupListeners(_loc8_);
               if(!(_loc9_ && Boolean(param2)))
               {
                  _loc6_.load();
                  if(_loc10_ || Boolean(this))
                  {
                  }
                  §§goto(addr187);
               }
            }
            _loc7_.load();
            if(!(_loc9_ && Boolean(param2)))
            {
               addr179:
               _loc8_.load();
               if(_loc9_)
               {
               }
               §§goto(addr187);
            }
            this.addChild(this._container);
            §§goto(addr187);
         }
         this.setupListeners(_loc6_);
         if(_loc10_)
         {
            this.setupListeners(_loc7_);
            if(_loc10_)
            {
               §§goto(addr144);
            }
            §§goto(addr179);
         }
         addr187:
      }
      
      private function handleSheetComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeImageLoader = param1.target as FileRuntimeImageLoader;
         if(!_loc4_)
         {
            this.removeListeners(_loc2_);
            if(_loc3_ || _loc3_)
            {
               _loc2_.removeEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleSheetComplete);
               if(_loc3_)
               {
                  this._sheet = param1.instance.rawContent as Bitmap;
                  if(!(_loc4_ && _loc3_))
                  {
                     this.handleAllComplete();
                  }
               }
            }
         }
      }
      
      private function handleTextureComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FileRuntimeImageLoader = param1.target as FileRuntimeImageLoader;
         if(_loc4_)
         {
            this.removeListeners(_loc2_);
            if(_loc4_ || _loc3_)
            {
               _loc2_.removeEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleTextureComplete);
               if(_loc3_)
               {
               }
               §§goto(addr65);
            }
            this._texture = param1.instance.rawContent as Bitmap;
            if(_loc3_)
            {
            }
            §§goto(addr65);
         }
         this.handleAllComplete();
         addr65:
      }
      
      private function handleLightComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:FileRuntimeImageLoader = param1.target as FileRuntimeImageLoader;
         if(_loc3_ || Boolean(param1))
         {
            this.removeListeners(_loc2_);
            if(_loc4_)
            {
            }
            §§goto(addr69);
         }
         _loc2_.removeEventListener(FileRuntimeLoaderEvent.COMPLETE,this.handleLightComplete);
         if(!(_loc4_ && Boolean(this)))
         {
            this._light = param1.instance.rawContent as Bitmap;
            if(!_loc4_)
            {
               this.handleAllComplete();
            }
         }
         addr69:
      }
      
      private function setupListeners(param1:FileRuntimeImageLoader) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            param1.addEventListener(FileRuntimeLoaderEvent.ERROR,this.onError);
            if(_loc3_ || Boolean(this))
            {
               param1.addEventListener(FileRuntimeLoaderEvent.FAIL,this.onError);
               if(_loc2_ && _loc3_)
               {
               }
               §§goto(addr67);
            }
         }
         param1.addEventListener(FileRuntimeLoaderEvent.CANCEL,this.onError);
         addr67:
      }
      
      private function removeListeners(param1:FileRuntimeImageLoader) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            param1.removeEventListener(FileRuntimeLoaderEvent.ERROR,this.onError);
            if(_loc3_ || _loc3_)
            {
               param1.removeEventListener(FileRuntimeLoaderEvent.FAIL,this.onError);
               if(_loc3_ || _loc2_)
               {
               }
            }
            param1.removeEventListener(FileRuntimeLoaderEvent.CANCEL,this.onError);
         }
      }
      
      private function onError(param1:FileRuntimeLoaderEvent) : void
      {
      }
      
      private function onLoadingError(param1:FileRuntimeLoaderEvent) : void
      {
      }
      
      private function handleAllComplete(param1:Event = null) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(param1))
         {
            §§push(this._sheet == null);
            if(!_loc2_)
            {
               §§push(!§§pop());
               if(!(_loc2_ && Boolean(param1)))
               {
                  §§push(§§pop());
                  if(_loc3_ || _loc2_)
                  {
                     if(§§pop())
                     {
                        if(!(_loc2_ && Boolean(param1)))
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._texture == null);
                              if(!(_loc2_ && _loc3_))
                              {
                                 §§push(!§§pop());
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                              }
                              §§goto(addr89);
                           }
                        }
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(!(_loc2_ && _loc2_))
                     {
                        §§goto(addr89);
                     }
                  }
               }
               §§goto(addr116);
            }
            addr116:
            if(§§pop())
            {
               if(_loc3_ || Boolean(param1))
               {
               }
            }
            addr89:
            §§pop();
            if(_loc3_ || Boolean(this))
            {
               §§push(this._light == null);
               if(_loc2_ && Boolean(this))
               {
               }
            }
            return;
            §§push(!§§pop());
         }
         this._loadComplete = true;
         if(!_loc2_)
         {
            dispatchEvent(new Event(PRELOADING_COMPLETE));
         }
         §§goto(addr89);
      }
      
      public function get light() : Bitmap
      {
         return this._light;
      }
      
      public function get texture() : Bitmap
      {
         return this._texture;
      }
      
      public function get sheet() : Bitmap
      {
         return this._sheet;
      }
      
      public function get container() : Sprite
      {
         return this._container;
      }
      
      public function get loadComplete() : Boolean
      {
         return this._loadComplete;
      }
      
      public function get sheetPath() : String
      {
         return this._sheetPath;
      }
      
      public function get texturePath() : String
      {
         return this._texturePath;
      }
      
      public function get lightingPath() : String
      {
         return this._lightingPath;
      }
   }
}

