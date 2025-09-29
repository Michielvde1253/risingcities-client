package net.bigpoint.cityrama.view.field.ui.components.fieldObjects
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IPreloadable;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeImageLoader;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoaderEvent;
   
   public class PreloadableImage extends Sprite implements IPreloadable
   {
      public static const PRELOADING_COMPLETE:String = "PRELOADING_COMPLETE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc2_))
      {
         PRELOADING_COMPLETE = "PRELOADING_COMPLETE";
      }
      
      private var _preloadPresentation:DisplayObject;
      
      private var _fileRuntimeLoader:FileRuntimeImageLoader;
      
      private var _concretePresentation:DisplayObject;
      
      private var _loadComplete:Boolean = false;
      
      public function PreloadableImage(param1:DisplayObject, param2:FileRuntimeImageLoader)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super();
            if(_loc4_ && Boolean(param2))
            {
            }
            addr127:
            if(this._concretePresentation == null)
            {
               if(!(_loc4_ && Boolean(param2)))
               {
                  addr138:
                  this._concretePresentation = param1;
               }
            }
            addr141:
            return;
            addr120:
         }
         this._preloadPresentation = param1;
         if(!(_loc4_ && Boolean(param1)))
         {
            if(param2 != null)
            {
               if(_loc3_)
               {
                  this._fileRuntimeLoader = param2;
                  if(_loc4_)
                  {
                  }
                  addr74:
                  §§push(this._fileRuntimeLoader);
                  if(!_loc4_)
                  {
                     addr78:
                     §§push(FileRuntimeLoaderEvent.ERROR);
                     if(!(_loc4_ && Boolean(this)))
                     {
                        §§pop().addEventListener(§§pop(),this.onLoadingError);
                        if(_loc4_)
                        {
                        }
                        §§goto(addr120);
                     }
                     addr98:
                     §§pop().addEventListener(§§pop(),this.onLoadingError);
                     if(_loc3_ || Boolean(param2))
                     {
                        addr110:
                        this._fileRuntimeLoader.load();
                        if(_loc3_)
                        {
                           §§goto(addr120);
                        }
                        §§goto(addr141);
                     }
                     §§goto(addr127);
                  }
                  addr96:
                  §§goto(addr98);
                  §§push(FileRuntimeLoaderEvent.FAIL);
               }
               §§push(this._fileRuntimeLoader);
               if(!_loc4_)
               {
                  §§goto(addr96);
               }
               §§goto(addr110);
            }
            else
            {
               this._concretePresentation = this._preloadPresentation;
               if(_loc3_)
               {
                  §§goto(addr127);
               }
            }
            §§goto(addr138);
         }
         §§push(this._fileRuntimeLoader);
         if(!_loc4_)
         {
            §§push(FileRuntimeLoaderEvent.COMPLETE);
            if(!(_loc4_ && _loc3_))
            {
               §§pop().addEventListener(§§pop(),this.onLoaderComplete);
               if(!_loc4_)
               {
                  §§goto(addr74);
               }
               §§goto(addr127);
            }
            §§goto(addr98);
         }
         §§goto(addr78);
      }
      
      private function onLoadingError(param1:FileRuntimeLoaderEvent) : void
      {
      }
      
      private function onLoaderComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._concretePresentation = param1.instance;
            if(_loc2_ || _loc2_)
            {
               this._loadComplete = true;
               if(!(_loc3_ && Boolean(this)))
               {
                  dispatchEvent(new Event(PRELOADING_COMPLETE));
               }
            }
         }
      }
      
      public function get presentation() : DisplayObject
      {
         return this._concretePresentation;
      }
      
      public function get loadComplete() : Boolean
      {
         return this._loadComplete;
      }
      
      public function get fileRuntimeLoader() : FileRuntimeImageLoader
      {
         return this._fileRuntimeLoader;
      }
   }
}

