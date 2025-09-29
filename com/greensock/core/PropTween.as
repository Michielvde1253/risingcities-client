package com.greensock.core
{
   public final class PropTween
   {
      public var priority:int;
      
      public var start:Number;
      
      public var prevNode:PropTween;
      
      public var change:Number;
      
      public var target:Object;
      
      public var name:String;
      
      public var property:String;
      
      public var nextNode:PropTween;
      
      public var isPlugin:Boolean;
      
      public function PropTween(param1:Object, param2:String, param3:Number, param4:Number, param5:String, param6:Boolean, param7:PropTween = null, param8:int = 0)
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         if(!(_loc9_ && Boolean(param2)))
         {
            super();
            if(_loc9_)
            {
            }
            addr77:
            this.isPlugin = param6;
            if(!_loc9_)
            {
               if(param7)
               {
                  if(_loc9_)
                  {
                  }
               }
               addr108:
               this.priority = param8;
               §§goto(addr111);
            }
            param7.prevNode = this;
            if(_loc10_)
            {
               this.nextNode = param7;
               if(_loc10_ || Boolean(this))
               {
               }
               addr111:
               return;
            }
            §§goto(addr108);
         }
         this.target = param1;
         if(_loc10_ || Boolean(param1))
         {
            this.property = param2;
            if(!(_loc9_ && Boolean(this)))
            {
               this.start = param3;
               if(_loc9_ && Boolean(param3))
               {
               }
            }
            addr67:
            this.name = param5;
            if(_loc9_ && Boolean(param2))
            {
            }
            §§goto(addr77);
         }
         this.change = param4;
         if(_loc10_)
         {
            §§goto(addr67);
         }
         §§goto(addr77);
      }
   }
}

