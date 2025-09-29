package com.greensock.loading
{
   import com.greensock.loading.core.LoaderItem;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.URLLoader;
   
   public class DataLoader extends LoaderItem
   {
      private static var _classActivated:Boolean;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_ || _loc1_)
      {
         _classActivated = _activateClass("DataLoader",DataLoader,"txt,js");
      }
      
      protected var _loader:URLLoader;
      
      public function DataLoader(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
            if(!(_loc4_ && param1))
            {
               _type = "DataLoader";
               if(_loc3_ || _loc3_)
               {
               }
               _loader.dataFormat = String(this.vars.format);
               §§goto(addr60);
            }
            _loader = new URLLoader(null);
            if(_loc3_ || param1)
            {
            }
            §§goto(addr60);
         }
         if("format" in this.vars)
         {
            if(!(_loc4_ && param1))
            {
               addr60:
               if(_loc3_)
               {
                  addr76:
                  _loader.addEventListener(ProgressEvent.PROGRESS,_progressHandler,false,0,true);
                  if(_loc3_ || Boolean(this))
                  {
                     _loader.addEventListener(Event.COMPLETE,_receiveDataHandler,false,0,true);
                     if(!(_loc4_ && Boolean(param2)))
                     {
                        _loader.addEventListener("ioError",_failHandler,false,0,true);
                        if(_loc3_ || Boolean(this))
                        {
                        }
                        §§goto(addr143);
                     }
                  }
                  addr127:
                  _loader.addEventListener("securityError",_failHandler,false,0,true);
                  if(_loc3_)
                  {
                  }
                  §§goto(addr143);
               }
               _loader.addEventListener("httpStatus",_httpStatusHandler,false,0,true);
               addr143:
               return;
            }
            §§goto(addr127);
         }
         §§goto(addr76);
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var newStatus:int;
         var scrubLevel:int;
         var suppressEvents:Boolean;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         §§push(§§newactivation());
         if(_loc7_)
         {
            §§push(param1);
            if(_loc7_)
            {
               §§pop().§§slot[1] = §§pop();
               §§goto(addr56);
            }
            §§pop().§§slot[2] = §§pop();
            if(_loc7_ || Boolean(this))
            {
               §§push(§§newactivation());
            }
            §§goto(addr60);
         }
         §§pop().§§slot[3] = param3;
         if(!(_loc6_ && Boolean(this)))
         {
            addr56:
            if(!_loc6_)
            {
               §§push(§§newactivation());
               if(_loc7_)
               {
                  §§push(param2);
               }
            }
            if(_status == LoaderStatus.LOADING)
            {
               try
               {
                  addr60:
                  _loader.close();
                  if(_loc6_ && Boolean(this))
                  {
                  }
               }
               catch(error:Error)
               {
               }
               §§goto(addr98);
            }
            super._dump(scrubLevel,newStatus,suppressEvents);
            addr98:
            return;
         }
         §§goto(addr60);
      }
      
      override protected function _load() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            _prepRequest();
            if(_loc2_)
            {
            }
            §§goto(addr23);
         }
         _loader.load(_request);
         addr23:
      }
      
      protected function _receiveDataHandler(param1:Event) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            _content = _loader.data;
            if(_loc3_ && Boolean(param1))
            {
            }
            §§goto(addr41);
         }
         super._completeHandler(param1);
         addr41:
      }
   }
}

