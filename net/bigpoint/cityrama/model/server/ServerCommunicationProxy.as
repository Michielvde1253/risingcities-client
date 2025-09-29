package net.bigpoint.cityrama.model.server
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.ProgressEvent;
   import flash.events.SecurityErrorEvent;
   import flash.net.Socket;
   import flash.system.Security;
   import flash.utils.ByteArray;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerNotificationConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.init.preloader.PreloaderProgressSingleton;
   import net.bigpoint.cityrama.model.developertools.DeveloperSettingsProxy;
   import net.bigpoint.cityrama.model.server.vo.MessageVo;
   import net.bigpoint.cityrama.model.server.vo.ServerVo;
   import net.bigpoint.util.DebugLayer;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServerCommunicationProxy extends Proxy
   {
      public static const NAME:String = "ServerCommunicationProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         NAME = "ServerCommunicationProxy";
      }
      
      private const MAX_SPOOL:int = 1500;
      
      private var _socket:Socket;
      
      private var _currentMessage:MessageVo;
      
      private var _reconnectCallback:Function;
      
      private var _fulllog:Boolean;
      
      private var _developerSettingsProxy:DeveloperSettingsProxy;
      
      private var _serverSpool:Boolean;
      
      private var _clientSpool:Boolean;
      
      private var _serverSpooledMessages:Vector.<MessageVo>;
      
      private var _clientSpooledMessages:Vector.<MessageVo>;
      
      public function ServerCommunicationProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            this._developerSettingsProxy = facade.retrieveProxy(DeveloperSettingsProxy.NAME) as DeveloperSettingsProxy;
            if(!_loc1_)
            {
               this._socket = new Socket();
               if(_loc2_ || _loc1_)
               {
                  this._socket.addEventListener(Event.CLOSE,this.closeHandler);
                  if(_loc1_)
                  {
                  }
               }
               this._socket.addEventListener(IOErrorEvent.IO_ERROR,this.ioErrorHandler);
               if(_loc2_)
               {
                  this._socket.addEventListener(ProgressEvent.PROGRESS,this.progressHandler);
                  if(_loc2_ || _loc1_)
                  {
                  }
                  addr97:
                  this._socket.addEventListener(ProgressEvent.SOCKET_DATA,this.dataHandler);
               }
            }
            this._socket.addEventListener(SecurityErrorEvent.SECURITY_ERROR,this.securityErrorHandler);
            if(!_loc1_)
            {
               §§goto(addr97);
            }
         }
      }
      
      public function connect(param1:ServerVo, param2:int, param3:Boolean = true) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || param3)
         {
            this._socket.removeEventListener(Event.CONNECT,this.onReconnect);
            if(_loc4_ || Boolean(param2))
            {
               this._socket.addEventListener(Event.CONNECT,this.connectHandler);
               if(_loc4_ || Boolean(this))
               {
                  this._serverSpooledMessages = new Vector.<MessageVo>();
                  if(_loc5_ && Boolean(param1))
                  {
                  }
                  addr148:
                  Security.loadPolicyFile("xmlsocket://" + param1.host + ":8080");
                  if(_loc5_)
                  {
                  }
                  §§goto(addr165);
               }
               §§goto(addr158);
            }
            addr118:
            addr120:
            if(this._developerSettingsProxy.devPort)
            {
               if(_loc4_ || Boolean(param1))
               {
                  param1.port = this._developerSettingsProxy.devPort;
                  if(_loc5_)
                  {
                  }
                  addr158:
                  this._socket.connect(param1.host,param1.port);
                  addr165:
                  return;
               }
            }
            this._developerSettingsProxy = null;
            if(_loc5_)
            {
            }
            §§goto(addr148);
         }
         this._clientSpooledMessages = new Vector.<MessageVo>();
         if(_loc4_)
         {
            §§push(this._developerSettingsProxy);
            if(_loc4_)
            {
               if(§§pop() != null)
               {
                  if(_loc4_)
                  {
                     §§push(this._developerSettingsProxy);
                     if(_loc4_)
                     {
                        if(§§pop().devServer)
                        {
                           if(_loc5_ && Boolean(this))
                           {
                           }
                           addr107:
                           param1 = new ServerVo();
                           param1.host = this._developerSettingsProxy.devServer;
                           if(_loc5_)
                           {
                           }
                           §§goto(addr148);
                        }
                        §§goto(addr118);
                     }
                  }
                  §§goto(addr148);
               }
               §§goto(addr118);
            }
            §§goto(addr120);
         }
         if(param1 == null)
         {
            if(!(_loc5_ && param3))
            {
               §§goto(addr107);
            }
            §§goto(addr148);
         }
         §§goto(addr107);
      }
      
      public function disconnect() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            if(this._socket != null)
            {
               if(_loc1_)
               {
                  this._socket.removeEventListener(Event.CLOSE,this.closeHandler);
                  if(_loc1_)
                  {
                     if(this._socket.connected)
                     {
                        if(!(_loc2_ && _loc1_))
                        {
                           this._socket.close();
                        }
                     }
                  }
               }
            }
         }
      }
      
      public function reconnect(param1:ServerVo, param2:int, param3:Function = null) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         if(_loc4_ || Boolean(this))
         {
            this.disconnect();
            if(!(_loc5_ && Boolean(param2)))
            {
               this._reconnectCallback = param3;
               if(_loc4_ || Boolean(param3))
               {
                  this._socket.removeEventListener(Event.CONNECT,this.connectHandler);
                  if(_loc4_)
                  {
                     Security.loadPolicyFile("xmlsocket://" + param1.host + ":8080");
                     if(_loc5_)
                     {
                     }
                  }
                  addr86:
                  this._socket.addEventListener(Event.CONNECT,this.onReconnect);
                  if(_loc4_)
                  {
                  }
               }
               §§goto(addr102);
            }
            this._socket.addEventListener(Event.CLOSE,this.closeHandler);
            if(!(_loc5_ && Boolean(this)))
            {
               §§goto(addr86);
            }
         }
         this._socket.connect(param1.host,param1.port);
         addr102:
      }
      
      protected function onReconnect(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._socket.removeEventListener(Event.CONNECT,this.onReconnect);
            if(_loc2_)
            {
            }
            §§goto(addr59);
         }
         this._socket.addEventListener(Event.CONNECT,this.connectHandler);
         if(_loc3_ || Boolean(this))
         {
            if(this._reconnectCallback != null)
            {
               if(!_loc2_)
               {
                  §§goto(addr59);
               }
            }
         }
         addr59:
         this._reconnectCallback();
      }
      
      public function sendMessage(param1:MessageVo) : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc2_:MessageVo = param1.clone();
         if(!_loc10_)
         {
            if(this.clientSpool)
            {
               if(_loc11_)
               {
                  this._clientSpooledMessages.push(_loc2_);
                  if(_loc10_)
                  {
                  }
               }
               return;
            }
            §§push(DebugLayer.instance);
            §§push("{\"header\":\"");
            if(!(_loc10_ && Boolean(_loc2_)))
            {
               addr67:
               §§push(§§pop() + _loc2_.header);
               if(!_loc10_)
               {
                  §§push("\",\"message\":");
                  if(_loc11_ || _loc3_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc10_)
                     {
                     }
                     addr65:
                     §§push("}");
                  }
                  §§push(§§pop() + §§pop());
               }
               §§pop().track(§§pop(),0);
            }
            §§push(§§pop() + _loc2_.json);
            if(_loc11_)
            {
               §§goto(addr65);
            }
            §§goto(addr67);
         }
         var _loc3_:ByteArray = new ByteArray();
         if(!_loc10_)
         {
            _loc3_.writeUTFBytes(param1.header);
         }
         var _loc4_:ByteArray = new ByteArray();
         _loc4_.writeUTFBytes(param1.json);
         var _loc5_:uint = _loc3_.length;
         var _loc6_:ByteArray = new ByteArray();
         _loc6_.writeShort(_loc5_);
         var _loc7_:uint = _loc4_.length;
         var _loc8_:ByteArray = new ByteArray();
         _loc8_.writeInt(_loc7_);
         var _loc9_:ByteArray = new ByteArray();
         _loc9_.writeBytes(_loc8_);
         if(_loc11_)
         {
            _loc9_.writeBytes(_loc6_);
            if(_loc11_)
            {
               _loc9_.writeBytes(_loc3_);
               if(!_loc10_)
               {
                  _loc9_.writeBytes(_loc4_);
                  if(_loc11_)
                  {
                     if(this._socket.connected)
                     {
                        if(_loc11_ || Boolean(this))
                        {
                        }
                        addr169:
                     }
                     else
                     {
                        super.facade.sendNotification(ApplicationNotificationConstants.CONNECTION_LOST);
                     }
                  }
               }
            }
            §§goto(addr175);
         }
         this._socket.writeBytes(_loc9_);
         if(_loc11_)
         {
            this._socket.flush();
            if(_loc10_)
            {
            }
            addr175:
            return;
         }
         §§goto(addr169);
      }
      
      private function closeHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            super.facade.sendNotification(ServerNotificationConstants.SERVER_CONNECTION_CLOSED);
         }
      }
      
      private function connectHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            PreloaderProgressSingleton.instance.setProgress(PreloaderProgressSingleton.STATE_POINTER_SOCKET_CONNECTED);
            if(_loc3_ || Boolean(param1))
            {
            }
            §§goto(addr45);
         }
         super.facade.sendNotification(ServerNotificationConstants.SERVER_CONNECTED);
         addr45:
      }
      
      private function ioErrorHandler(param1:IOErrorEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            PreloaderProgressSingleton.instance.setProgress(PreloaderProgressSingleton.STATE_POINTER_SOCKET_ERROR);
            if(_loc3_ && Boolean(this))
            {
            }
            §§goto(addr39);
         }
         super.facade.sendNotification(ApplicationNotificationConstants.CONNECTION_LOST);
         addr39:
      }
      
      private function progressHandler(param1:ProgressEvent) : void
      {
      }
      
      private function securityErrorHandler(param1:SecurityErrorEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            PreloaderProgressSingleton.instance.setProgress(PreloaderProgressSingleton.STATE_POINTER_SOCKET_ERROR);
            if(_loc3_)
            {
            }
            §§goto(addr40);
         }
         super.facade.sendNotification(ApplicationNotificationConstants.CONNECTION_LOST);
         addr40:
      }
      
      private function dataHandler(param1:ProgressEvent) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         while(true)
         {
            §§push(this._socket.connected);
            if(!_loc3_)
            {
               while(true)
               {
                  §§push(§§pop());
                  §§goto(addr64);
               }
               addr63:
            }
            while(true)
            {
               if(§§pop())
               {
                  §§push(this.readMessage());
                  if(!_loc3_)
                  {
                     §§push(false);
                     if(_loc2_ || _loc2_)
                     {
                        break;
                     }
                  }
                  else
                  {
                     §§goto(addr63);
                  }
                  addr64:
                  §§goto(addr81);
               }
               addr81:
               while(true)
               {
                  if(§§pop())
                  {
                     if(!_loc3_)
                     {
                        §§pop();
                        if(_loc2_ || Boolean(this))
                        {
                           §§push(this._socket.bytesAvailable > 0);
                        }
                        break;
                     }
                  }
               }
               return;
            }
            if(§§pop() == §§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  break;
               }
            }
         }
      }
      
      private function readMessage() : Boolean
      {
         var message:String;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(§§newactivation());
         if(!_loc3_)
         {
            §§push(null);
            if(!_loc3_)
            {
               §§pop().§§slot[1] = §§pop();
               if(!_loc3_)
               {
                  §§push(this._currentMessage);
                  if(!_loc3_)
                  {
                     if(§§pop() == null)
                     {
                        if(!_loc3_)
                        {
                           if(this._socket.bytesAvailable >= 6)
                           {
                              if(!_loc3_)
                              {
                                 this._currentMessage = new MessageVo();
                                 if(_loc4_)
                                 {
                                 }
                                 addr59:
                                 §§push(this._currentMessage);
                                 if(!_loc3_)
                                 {
                                    §§pop().headerLength = this._socket.readUnsignedShort();
                                    if(_loc3_ && _loc2_)
                                    {
                                    }
                                 }
                              }
                              §§push(this._currentMessage);
                              if(!_loc3_)
                              {
                                 §§pop().messageLength = this._socket.readUnsignedInt();
                                 if(!_loc3_)
                                 {
                                    §§goto(addr59);
                                 }
                                 addr139:
                                 §§push(§§newactivation());
                              }
                           }
                           else
                           {
                              §§push(false);
                              if(!_loc3_)
                              {
                                 return §§pop();
                              }
                           }
                           §§goto(addr122);
                        }
                     }
                     §§push(this._currentMessage);
                     if(_loc4_)
                     {
                     }
                     addr106:
                     §§pop().header = this._socket.readUTFBytes(this._currentMessage.headerLength);
                     if(_loc3_ && _loc1_)
                     {
                     }
                     try
                     {
                        addr155:
                        this._currentMessage.json = JSON.parse(message);
                        if(!_loc3_)
                        {
                           §§push(this._serverSpool);
                           if(!(_loc3_ && _loc1_))
                           {
                              if(§§pop())
                              {
                                 if(!_loc3_)
                                 {
                                    this._serverSpooledMessages.push(this._currentMessage.clone());
                                    if(_loc4_ || _loc1_)
                                    {
                                       addr225:
                                       if(String(this._currentMessage).indexOf("_FAILED") != -1)
                                       {
                                          if(_loc4_ || _loc1_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          §§push(DebugLayer.instance);
                                       }
                                       §§pop().track(JSON.stringify({
                                          "header":this._currentMessage.header,
                                          "message":this._currentMessage.json
                                       }),1);
                                       if(_loc3_ && Boolean(this))
                                       {
                                       }
                                    }
                                 }
                                 addr304:
                                 §§push(true);
                                 if(!_loc3_)
                                 {
                                    return §§pop();
                                 }
                              }
                              else
                              {
                                 super.facade.sendNotification(ServerNotificationConstants.SERVER_NEW_MESSAGE,this._currentMessage.clone());
                                 if(_loc4_)
                                 {
                                    §§goto(addr225);
                                 }
                              }
                              addr299:
                              this._currentMessage = null;
                              if(_loc4_)
                              {
                                 §§goto(addr304);
                              }
                              else
                              {
                                 addr308:
                                 §§push(false);
                              }
                           }
                           return §§pop();
                        }
                     }
                     catch(e:*)
                     {
                        if(_loc4_)
                        {
                           super.facade.sendNotification(ApplicationNotificationConstants.CONNECTION_LOST);
                        }
                        throw RamaCityError("Unable to parse incoming message!");
                     }
                     §§push(DebugLayer.instance);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§pop().track(JSON.stringify({
                           "header":this._currentMessage.header,
                           "message":this._currentMessage.json
                        }),3);
                        if(_loc4_ || _loc2_)
                        {
                        }
                        §§goto(addr299);
                     }
                     else
                     {
                        §§goto(addr225);
                     }
                  }
                  if(§§pop().header == null)
                  {
                     if(!_loc3_)
                     {
                        if(this._socket.bytesAvailable >= this._currentMessage.headerLength)
                        {
                           if(_loc4_)
                           {
                              §§goto(addr106);
                              §§push(this._currentMessage);
                           }
                           §§goto(addr155);
                        }
                        else
                        {
                           addr122:
                           return §§pop();
                           §§push(false);
                        }
                     }
                  }
                  addr125:
                  if(this._socket.bytesAvailable >= this._currentMessage.messageLength)
                  {
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr139);
                     }
                     §§goto(addr155);
                  }
                  §§goto(addr308);
               }
               §§goto(addr125);
            }
            addr154:
            §§pop().§§slot[1] = §§pop();
            §§goto(addr155);
         }
         §§goto(addr154);
         §§push(this._socket.readUTFBytes(this._currentMessage.messageLength));
      }
      
      public function set fulllog(param1:Boolean) : void
      {
      }
      
      public function createMessage(param1:Object, param2:String) : MessageVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:MessageVo = new MessageVo();
         if(!(_loc4_ && Boolean(_loc3_)))
         {
            _loc3_.json = JSON.stringify(param1);
            if(_loc5_ || Boolean(_loc3_))
            {
            }
            §§goto(addr47);
         }
         _loc3_.header = param2;
         addr47:
         return _loc3_;
      }
      
      public function startServerSpool() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._serverSpool = true;
         }
      }
      
      public function stopServerSpool() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            this._serverSpool = false;
            if(!(_loc2_ && Boolean(this)))
            {
               this.flushServerSpool();
            }
         }
      }
      
      private function flushServerSpool() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = 0;
         var _loc2_:Vector.<MessageVo> = new Vector.<MessageVo>();
         do
         {
            if(!this._serverSpooledMessages.length)
            {
               if(_loc4_ || Boolean(this))
               {
                  break;
               }
            }
            else
            {
               §§push(_loc1_);
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop());
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§push(§§pop() + 1);
                     if(!_loc3_)
                     {
                        _loc1_ = §§pop();
                     }
                  }
                  addr46:
                  if(§§pop() <= §§pop())
                  {
                     continue;
                  }
                  if(!_loc3_)
                  {
                     §§push(§§findproperty(RamaCityError));
                     §§push("MESSAGE SPOOL MAX SIZE EXCEED ");
                     if(!_loc3_)
                     {
                        §§push(§§pop() + this.MAX_SPOOL);
                     }
                     throw new §§pop().RamaCityError(§§pop());
                  }
               }
               §§goto(addr46);
               §§push(this.MAX_SPOOL);
            }
            §§goto(addr116);
         }
         while(_loc2_.push(this._serverSpooledMessages.pop()), _loc4_);
         
         while(_loc2_.length)
         {
            super.facade.sendNotification(ServerNotificationConstants.SERVER_NEW_MESSAGE,_loc2_.pop());
            if(!(_loc4_ || Boolean(_loc2_)))
            {
               break;
            }
         }
         addr116:
      }
      
      private function flushClientSpool() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:* = 0;
         var _loc2_:Vector.<MessageVo> = new Vector.<MessageVo>();
         loop0:
         while(true)
         {
            if(!this._clientSpooledMessages.length)
            {
               if(_loc4_ || Boolean(this))
               {
               }
               while(true)
               {
                  if(!_loc2_.length)
                  {
                     break loop0;
                  }
                  this.sendMessage(_loc2_.pop());
                  if(!(_loc4_ || Boolean(_loc2_)))
                  {
                     break loop0;
                  }
               }
            }
            else
            {
               §§push(_loc1_);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(§§pop());
                  if(_loc4_)
                  {
                     §§push(§§pop() + 1);
                     if(_loc4_ || Boolean(this))
                     {
                     }
                     addr46:
                     if(§§pop() > §§pop())
                     {
                        if(_loc4_)
                        {
                           §§push(§§findproperty(RamaCityError));
                           §§push("MESSAGE SPOOL MAX SIZE EXCEED ");
                           if(_loc4_)
                           {
                              §§push(§§pop() + this.MAX_SPOOL);
                           }
                           throw new §§pop().RamaCityError(§§pop());
                        }
                     }
                     else
                     {
                        _loc2_.push(this._clientSpooledMessages.pop());
                        if(!(_loc4_ || Boolean(_loc1_)))
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  _loc1_ = §§pop();
               }
               §§goto(addr46);
               §§push(this.MAX_SPOOL);
            }
         }
      }
      
      public function get clientSpool() : Boolean
      {
         return this._clientSpool;
      }
      
      public function startClientSpool() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            this._clientSpool = true;
         }
      }
      
      public function stopClientSpool() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            this._clientSpool = false;
            if(!(_loc1_ && Boolean(this)))
            {
               this.flushClientSpool();
            }
         }
      }
   }
}

