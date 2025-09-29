package com.greensock.loading
{
   import flash.events.Event;
   import flash.text.StyleSheet;
   
   public class CSSLoader extends DataLoader
   {
      private static var _classActivated:Boolean;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && CSSLoader))
      {
         _classActivated = _activateClass("CSSLoader",CSSLoader,"css");
      }
      
      public function CSSLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(this))
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            §§goto(addr41);
         }
         _loader.dataFormat = "text";
         if(_loc3_)
         {
            _type = "CSSLoader";
         }
         addr41:
      }
      
      override protected function _receiveDataHandler(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:StyleSheet = _content = new StyleSheet();
         if(_loc4_)
         {
            _loc2_.parseCSS(_loader.data);
            if(!(_loc5_ && Boolean(param1)))
            {
               super._completeHandler(param1);
            }
         }
      }
   }
}

