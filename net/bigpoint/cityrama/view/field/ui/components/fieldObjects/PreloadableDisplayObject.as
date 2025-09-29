package net.bigpoint.cityrama.view.field.ui.components.fieldObjects
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeClassLoader;
   import net.bigpoint.services.fileRuntimeLoadService.FileRuntimeLoaderEvent;
   
   public class PreloadableDisplayObject extends Sprite
   {
      public static const PRELOADING_COMPLETE:String = "PRELOADING_COMPLETE";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         PRELOADING_COMPLETE = "PRELOADING_COMPLETE";
      }
      
      private var _preloadPresentation:Sprite;
      
      private var _fileRuntimeLoader:FileRuntimeClassLoader;
      
      private var _concretePresentation:MovieClip;
      
      private var _loadComplete:Boolean = false;
      
      public function PreloadableDisplayObject(param1:Sprite, param2:FileRuntimeClassLoader)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(this))
         {
            super();
            if(!(_loc3_ && Boolean(param2)))
            {
               this._preloadPresentation = param1;
               if(!(_loc3_ && _loc3_))
               {
                  this._fileRuntimeLoader = param2;
                  if(!_loc3_)
                  {
                     §§push(this._fileRuntimeLoader);
                     if(_loc4_)
                     {
                        §§push(FileRuntimeLoaderEvent.COMPLETE);
                        if(_loc4_ || Boolean(param2))
                        {
                           §§pop().addEventListener(§§pop(),this.onLoaderComplete);
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(this._fileRuntimeLoader);
                              if(_loc3_ && Boolean(param2))
                              {
                              }
                              addr109:
                              §§pop().addEventListener(FileRuntimeLoaderEvent.FAIL,this.onLoadingError);
                              if(_loc3_)
                              {
                              }
                              addr107:
                           }
                           addr98:
                           §§push(this._fileRuntimeLoader);
                           if(!(_loc3_ && _loc3_))
                           {
                              §§goto(addr107);
                           }
                           §§pop().load();
                           if(_loc4_)
                           {
                              if(this._concretePresentation == null)
                              {
                                 if(_loc4_ || _loc3_)
                                 {
                                 }
                              }
                           }
                        }
                        addr88:
                        §§pop().addEventListener(§§pop(),this.onLoadingError);
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr98);
                        }
                     }
                     §§push(FileRuntimeLoaderEvent.ERROR);
                     if(!_loc3_)
                     {
                        §§goto(addr88);
                     }
                     §§goto(addr109);
                  }
               }
               §§goto(addr142);
            }
            §§goto(addr98);
            §§push(this._fileRuntimeLoader);
         }
         this._concretePresentation = param1 as MovieClip;
         addr142:
      }
      
      private function onLoadingError(param1:FileRuntimeLoaderEvent) : void
      {
      }
      
      private function onLoaderComplete(param1:FileRuntimeLoaderEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._concretePresentation = param1.instance;
            if(!_loc3_)
            {
               this._loadComplete = true;
               if(_loc3_)
               {
               }
               §§goto(addr31);
            }
         }
         dispatchEvent(new Event(PRELOADING_COMPLETE));
         addr31:
      }
      
      public function get presentation() : MovieClip
      {
         return this._concretePresentation;
      }
      
      public function get loadComplete() : Boolean
      {
         return this._loadComplete;
      }
   }
}

