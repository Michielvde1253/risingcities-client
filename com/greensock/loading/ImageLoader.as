package com.greensock.loading
{
   import com.greensock.loading.core.DisplayObjectLoader;
   import flash.display.Bitmap;
   import flash.events.Event;
   
   public class ImageLoader extends DisplayObjectLoader
   {
      private static var _classActivated:Boolean;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         _classActivated = _activateClass("ImageLoader",ImageLoader,"jpg,jpeg,png,gif,bmp");
      }
      
      public function ImageLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            super(param1,param2);
            if(_loc3_)
            {
            }
            §§goto(addr25);
         }
         _type = "ImageLoader";
         addr25:
      }
      
      override protected function _initHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            _determineScriptAccess();
            if(_loc3_ || _loc3_)
            {
               if(!_scriptAccessDenied)
               {
                  if(!_loc2_)
                  {
                     _content = Bitmap(_loader.content);
                     if(_loc3_)
                     {
                     }
                     addr68:
                  }
               }
               else
               {
                  _content = _loader;
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr77);
            }
            super._initHandler(param1);
            §§goto(addr77);
         }
         _content.smoothing = Boolean(this.vars.smoothing != false);
         if(_loc3_ || Boolean(param1))
         {
            §§goto(addr68);
         }
         addr77:
      }
   }
}

