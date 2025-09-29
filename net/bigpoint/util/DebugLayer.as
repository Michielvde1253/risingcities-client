package net.bigpoint.util
{
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import net.bigpoint.cityrama.init.SystemManager;
   
   public class DebugLayer
   {
      private static var _instance:DebugLayer;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(_loc2_)
      {
         _instance = new DebugLayer();
      }
      
      private var _urlLoader:URLLoader;
      
      private var _urlRequest:URLRequest;
      
      private var _urlVariables:URLVariables;
      
      private var _path:String = "";
      
      private var _debugLevel:Array;
      
      private var _debugMode:Boolean = false;
      
      private var _userID:uint = 0;
      
      private var _debugLayerUrl:String = "";
      
      public function DebugLayer()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
            if(!(_loc1_ && _loc1_))
            {
               this._debugLevel = ["SEND","RECEIVE","TRACE","ERROR","FATAL"];
               if(!(_loc1_ && Boolean(this)))
               {
                  §§push(SystemManager.rawStage.loaderInfo.parameters.uid == null);
                  if(_loc2_ || _loc2_)
                  {
                     §§push(!§§pop());
                     if(_loc2_ || _loc1_)
                     {
                        if(§§pop())
                        {
                           if(_loc2_ || Boolean(this))
                           {
                           }
                        }
                        addr91:
                        if(§§pop())
                        {
                           if(_loc2_ || _loc1_)
                           {
                           }
                        }
                     }
                     §§pop();
                     if(!_loc1_)
                     {
                        §§push(SystemManager.rawStage.loaderInfo.parameters.debugLayerUrl == null);
                        if(_loc1_)
                        {
                        }
                        §§goto(addr91);
                     }
                     this._debugLayerUrl = SystemManager.rawStage.loaderInfo.parameters.debugLayerUrl;
                     §§goto(addr108);
                  }
                  §§goto(addr91);
                  §§push(!§§pop());
               }
               this._userID = SystemManager.rawStage.loaderInfo.parameters.uid;
               if(_loc2_)
               {
               }
               §§goto(addr108);
            }
            §§goto(addr138);
         }
         if(SystemManager.rawStage.loaderInfo.parameters.debugMode != null)
         {
            if(!(_loc1_ && _loc2_))
            {
               addr138:
               this._debugMode = true;
               §§goto(addr108);
            }
         }
         addr108:
         if(_loc2_)
         {
         }
      }
      
      public static function get instance() : DebugLayer
      {
         return _instance;
      }
      
      public function track(param1:String = "", param2:int = 2) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            if(this._debugMode == false)
            {
               if(_loc4_ || Boolean(this))
               {
                  return;
               }
            }
            else
            {
               this._urlRequest = new URLRequest(this._debugLayerUrl);
               if(_loc4_ || Boolean(param2))
               {
                  this._urlRequest.method = URLRequestMethod.POST;
                  if(_loc3_)
                  {
                  }
                  addr73:
                  this._urlVariables.playerId = this._userID;
                  if(_loc3_ && Boolean(param1))
                  {
                  }
                  §§goto(addr135);
               }
            }
            this._urlLoader = new URLLoader(this._urlRequest);
            if(_loc4_)
            {
               if(this._urlLoader)
               {
                  if(_loc3_ && Boolean(param2))
                  {
                  }
                  addr114:
                  this._urlVariables.logLevel = this._debugLevel[param2];
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr135);
                  }
                  §§goto(addr147);
               }
               §§goto(addr135);
            }
            this._urlVariables.message = param1;
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr114);
            }
            addr135:
            this._urlRequest.data = this._urlVariables;
            if(!(_loc3_ && Boolean(this)))
            {
               addr147:
               this._urlLoader.load(this._urlRequest);
            }
            return;
         }
         this._urlVariables = new URLVariables();
         if(_loc4_ || Boolean(this))
         {
            §§goto(addr73);
         }
         §§goto(addr114);
      }
   }
}

