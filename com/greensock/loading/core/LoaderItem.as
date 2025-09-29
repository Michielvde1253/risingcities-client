package com.greensock.loading.core
{
   import com.greensock.events.LoaderEvent;
   import com.greensock.loading.LoaderStatus;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   import flash.net.URLRequest;
   import flash.net.URLStream;
   import flash.net.URLVariables;
   
   public class LoaderItem extends LoaderCore
   {
      protected static var _cacheID:Number;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         _cacheID = new Date().getTime();
      }
      
      protected var _auditStream:URLStream;
      
      protected var _request:URLRequest;
      
      protected var _skipAlternateURL:Boolean;
      
      protected var _scriptAccessDenied:Boolean;
      
      protected var _url:String;
      
      protected var _preferEstimatedBytesInAudit:Boolean;
      
      protected var _httpStatus:int;
      
      public function LoaderItem(param1:*, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            super(param2);
            if(_loc3_ || Boolean(param2))
            {
            }
            §§goto(addr78);
         }
         §§push(§§findproperty(_request));
         if(!_loc4_)
         {
            §§goto(addr60);
         }
         addr60:
         if(!(param1 is URLRequest))
         {
            §§push(new URLRequest(param1));
         }
         §§pop()._request = §§pop();
         if(!_loc4_)
         {
            _url = _request.url;
            if(_loc3_ || _loc3_)
            {
            }
            §§goto(addr78);
         }
         _setRequestURL(_request,_url);
         addr78:
         param1 as URLRequest;
      }
      
      public function get scriptAccessDenied() : Boolean
      {
         return _scriptAccessDenied;
      }
      
      override protected function _failHandler(param1:Event, param2:Boolean = true) : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc3_))
         {
            §§push(this.vars.alternateURL == undefined);
            if(_loc4_ || _loc3_)
            {
               §§push(!§§pop());
               if(_loc3_)
               {
               }
               §§goto(addr82);
            }
            §§push(§§pop());
            if(!_loc3_)
            {
               if(§§pop())
               {
                  if(_loc4_)
                  {
                     §§pop();
                     if(_loc4_)
                     {
                     }
                     §§goto(addr86);
                  }
                  §§goto(addr82);
               }
               addr72:
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(_loc4_)
               {
                  addr76:
                  §§pop();
                  if(!_loc3_)
                  {
                     §§push(_skipAlternateURL);
                     if(!_loc3_)
                     {
                        §§goto(addr82);
                     }
                  }
                  addr82:
                  §§goto(addr83);
               }
            }
            addr83:
            if(!§§pop())
            {
               if(_loc4_)
               {
                  addr86:
                  _skipAlternateURL = true;
                  if(_loc4_)
                  {
                  }
                  addr125:
               }
               §§push(§§findproperty(_url));
               §§push("temp");
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop() + Math.random());
               }
               §§pop()._url = §§pop();
               if(_loc4_)
               {
                  this.url = this.vars.alternateURL;
                  if(!_loc3_)
                  {
                     _errorHandler(param1);
                     if(_loc4_)
                     {
                     }
                  }
               }
               §§goto(addr125);
            }
            else
            {
               super._failHandler(param1,param2);
            }
            return;
         }
         §§push(this.vars.alternateURL == "");
         if(!(_loc3_ && param2))
         {
            §§push(!§§pop());
            if(_loc4_ || Boolean(this))
            {
               §§goto(addr72);
            }
            §§goto(addr76);
         }
         §§goto(addr82);
      }
      
      public function get request() : URLRequest
      {
         return _request;
      }
      
      protected function _httpStatusHandler(param1:Event) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            _httpStatus = (param1 as Object).status;
            if(_loc2_ && _loc3_)
            {
            }
            §§goto(addr43);
         }
         dispatchEvent(new LoaderEvent(LoaderEvent.HTTP_STATUS,this));
         addr43:
      }
      
      override protected function _dump(param1:int = 0, param2:int = 0, param3:Boolean = false) : void
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!(_loc4_ && Boolean(param1)))
         {
            _closeStream();
            if(_loc5_)
            {
               super._dump(param1,param2,param3);
            }
         }
      }
      
      protected function _closeStream() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            if(_auditStream != null)
            {
               if(_loc4_ || _loc2_)
               {
                  _auditStream.removeEventListener(ProgressEvent.PROGRESS,_auditStreamHandler);
                  if(_loc3_ && Boolean(this))
                  {
                  }
                  addr61:
                  _auditStream.removeEventListener("ioError",_auditStreamHandler);
                  if(!_loc3_)
                  {
                     addr67:
                     _auditStream.removeEventListener("securityError",_auditStreamHandler);
                  }
                  try
                  {
                     _auditStream.close();
                     if(_loc4_ || _loc2_)
                     {
                        addr101:
                        _auditStream = null;
                     }
                  }
                  catch(error:Error)
                  {
                     §§goto(addr101);
                  }
               }
            }
            return;
         }
         _auditStream.removeEventListener(Event.COMPLETE,_auditStreamHandler);
         if(!_loc3_)
         {
            §§goto(addr61);
         }
         §§goto(addr67);
      }
      
      public function set url(param1:String) : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:* = false;
         if(!(_loc4_ && Boolean(this)))
         {
            if(_url != param1)
            {
               if(_loc3_ || _loc3_)
               {
                  _url = param1;
                  if(_loc4_)
                  {
                  }
                  addr50:
                  §§push(Boolean(_status == LoaderStatus.LOADING));
                  if(_loc3_ || Boolean(param1))
                  {
                     _loc2_ = §§pop();
                     if(_loc3_)
                     {
                        addr74:
                        _dump(1,LoaderStatus.READY,true);
                        if(_loc3_ || Boolean(this))
                        {
                        }
                     }
                     addr91:
                     _load();
                  }
                  addr88:
                  if(§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr91);
                     }
                  }
               }
               §§goto(addr88);
               §§push(_loc2_);
            }
            return;
         }
         _setRequestURL(_request,_url);
         if(!_loc4_)
         {
            §§goto(addr50);
         }
         §§goto(addr74);
      }
      
      public function get httpStatus() : int
      {
         return _httpStatus;
      }
      
      protected function _prepRequest() : void
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || _loc2_)
         {
            _scriptAccessDenied = false;
            if(!_loc3_)
            {
               _httpStatus = 0;
               if(_loc4_)
               {
               }
            }
            _closeStream();
            if(_loc4_)
            {
            }
            §§goto(addr109);
         }
         §§push(Boolean(this.vars.noCache));
         if(_loc4_)
         {
            §§push(§§pop());
            if(!_loc3_)
            {
               §§goto(addr94);
            }
            if(!§§pop())
            {
               if(_loc4_ || _loc1_)
               {
               }
            }
            §§goto(addr94);
         }
         §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            addr94:
            if(§§pop())
            {
               if(!(_loc3_ && Boolean(this)))
               {
                  §§pop();
                  if(_loc4_)
                  {
                     §§push(!_isLocal);
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
                  §§goto(addr109);
               }
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!(_loc3_ && _loc3_))
               {
                  §§goto(addr109);
               }
            }
            addr109:
            _setRequestURL(_request,_url,"gsCacheBusterID=" + _cacheID++);
            return;
            §§push(_url.substr(0,4) == "http");
         }
         §§goto(addr109);
      }
      
      protected function _setRequestURL(param1:URLRequest, param2:String, param3:String = "") : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc8_:URLVariables = null;
         var _loc9_:Array = null;
         if(_loc10_)
         {
            addr32:
            addr35:
            if(!this.vars.allowMalformedURL)
            {
               §§push(param2);
            }
            var _loc4_:Array = §§pop().split("?");
            var _loc5_:String = _loc4_[0];
            var _loc6_:* = "";
            var _loc7_:* = 0;
            while(true)
            {
               if(_loc7_ < _loc5_.length)
               {
                  §§push(_loc6_);
                  if(!(_loc11_ && Boolean(param1)))
                  {
                     §§push(_loc5_);
                     if(!_loc11_)
                     {
                        §§push(§§pop() + §§pop().charAt(_loc7_));
                        if(!_loc11_)
                        {
                           _loc6_ = §§pop();
                           if(_loc10_)
                           {
                              _loc7_++;
                              if(!(_loc11_ && Boolean(param1)))
                              {
                                 continue;
                              }
                           }
                           §§goto(addr82);
                        }
                        break;
                     }
                  }
                  break;
               }
               if(_loc10_)
               {
                  addr82:
                  param1.url = _loc6_;
                  if(!_loc11_)
                  {
                     addr155:
                     addr157:
                     addr156:
                     if(_loc4_.length >= 2)
                     {
                        if(_loc10_ || Boolean(param3))
                        {
                           §§push(param3);
                           if(!_loc11_)
                           {
                              §§push(param3);
                           }
                           break;
                        }
                     }
                     if(param3 != "")
                     {
                        if(_loc10_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr259);
                  }
                  addr179:
                  if(!(param1.data is URLVariables))
                  {
                     §§push(new URLVariables());
                  }
                  _loc8_ = §§pop();
                  _loc4_ = param3.split("&");
                  §§push(int(_loc4_.length));
                  if(!_loc11_)
                  {
                     _loc7_ = §§pop();
                     if(!(_loc11_ && Boolean(param3)))
                     {
                        loop1:
                        while(true)
                        {
                           §§push(_loc7_);
                           if(_loc10_ || Boolean(param3))
                           {
                           }
                           addr247:
                           while(true)
                           {
                              §§push(-1);
                              addr248:
                              while(true)
                              {
                                 if(§§pop() <= §§pop())
                                 {
                                    break loop1;
                                 }
                                 _loc9_ = _loc4_[_loc7_].split("=");
                                 if(_loc10_)
                                 {
                                    _loc8_[_loc9_.shift()] = _loc9_.join("=");
                                 }
                                 continue loop1;
                              }
                           }
                        }
                        if(!(_loc11_ && Boolean(param2)))
                        {
                           param1.data = _loc8_;
                        }
                     }
                     addr259:
                     return;
                  }
                  while(true)
                  {
                     §§push(§§pop() - 1);
                     if(_loc10_ || Boolean(param2))
                     {
                        §§push(§§pop());
                        if(!_loc11_)
                        {
                           §§push(§§pop());
                           if(_loc10_)
                           {
                           }
                           §§goto(addr248);
                        }
                        _loc7_ = §§pop();
                     }
                     §§goto(addr247);
                  }
               }
               addr170:
               §§goto(addr179);
               §§push(param1.data as URLVariables);
               if(§§pop() == "")
               {
                  if(!_loc11_)
                  {
                     break;
                  }
                  addr147:
                  param3 = §§pop();
                  if(_loc10_ || Boolean(param3))
                  {
                     §§goto(addr155);
                  }
                  §§goto(addr170);
               }
               else
               {
                  §§push("&");
                  if(_loc10_ || Boolean(param3))
                  {
                     §§push(§§pop() + _loc4_[1]);
                     if(_loc11_ && Boolean(this))
                     {
                     }
                     §§goto(addr157);
                  }
                  addr138:
                  §§push(§§pop() + §§pop());
                  if(_loc10_ || Boolean(param2))
                  {
                     §§goto(addr147);
                  }
               }
               §§goto(addr156);
            }
            §§goto(addr138);
            §§push(_loc4_[1]);
         }
         §§push(param2);
         if(!_loc11_)
         {
            §§push(null);
         }
         else
         {
            §§goto(addr32);
         }
         §§goto(addr35);
      }
      
      protected function _auditStreamHandler(param1:Event) : void
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:URLRequest = null;
         if(!_loc6_)
         {
            §§push(param1 is ProgressEvent);
            if(_loc5_ || _loc3_)
            {
               if(§§pop())
               {
                  if(_loc6_ && Boolean(param1))
                  {
                  }
                  addr201:
                  §§push(this.vars.alternateURL == "");
                  if(_loc5_ || Boolean(this))
                  {
                     addr213:
                     §§push(!§§pop());
                     if(_loc5_ || Boolean(this))
                     {
                        addr222:
                        addr221:
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        §§goto(addr241);
                     }
                     addr240:
                     addr241:
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           addr244:
                           _url = this.vars.alternateURL;
                           if(_loc5_)
                           {
                              _setRequestURL(_request,_url);
                              if(_loc5_ || Boolean(this))
                              {
                                 _loc2_ = new URLRequest();
                                 if(_loc5_ || Boolean(this))
                                 {
                                    _loc2_.data = _request.data;
                                    _loc2_.method = _request.method;
                                    if(_loc5_ || Boolean(param1))
                                    {
                                       _setRequestURL(_loc2_,_url,!_isLocal || _url.substr(0,4) == "http" ? "gsCacheBusterID=" + _cacheID++ + "&purpose=audit" : "");
                                       if(!(_loc6_ && _loc3_))
                                       {
                                          _auditStream.load(_loc2_);
                                          if(_loc6_ && Boolean(param1))
                                          {
                                          }
                                       }
                                       §§goto(addr343);
                                    }
                                 }
                                 _errorHandler(param1);
                                 addr343:
                                 return;
                              }
                              _auditedSize = true;
                              addr350:
                              if(_loc5_ || _loc3_)
                              {
                                 _closeStream();
                                 if(_loc5_ || Boolean(_loc2_))
                                 {
                                 }
                              }
                           }
                           dispatchEvent(new Event("auditedSize"));
                        }
                     }
                     else
                     {
                        super._failHandler(param1);
                        if(!_loc6_)
                        {
                           §§goto(addr350);
                        }
                     }
                     return;
                     §§push(!§§pop());
                  }
                  §§pop();
                  if(_loc5_ || _loc3_)
                  {
                     §§push(this.vars.alternateURL == _url);
                     if(_loc5_)
                     {
                        §§goto(addr240);
                     }
                     §§goto(addr241);
                  }
                  §§goto(addr244);
               }
               else
               {
                  §§push(param1.type == "ioError");
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     addr127:
                     §§push(§§pop());
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        if(!§§pop())
                        {
                           if(!_loc6_)
                           {
                              §§pop();
                              if(_loc5_)
                              {
                                 §§push(param1.type == "securityError");
                                 if(_loc6_ && Boolean(param1))
                                 {
                                 }
                              }
                              §§goto(addr201);
                           }
                           §§goto(addr213);
                        }
                        if(§§pop())
                        {
                           if(!(_loc6_ && Boolean(param1)))
                           {
                              addr160:
                              §§push(this.vars.alternateURL == undefined);
                              if(_loc6_ && _loc3_)
                              {
                              }
                              §§goto(addr213);
                           }
                           §§goto(addr244);
                        }
                        §§goto(addr350);
                     }
                     §§goto(addr222);
                  }
               }
               §§push(!§§pop());
               if(!_loc6_)
               {
                  §§push(§§pop());
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     addr190:
                     if(§§pop())
                     {
                        if(_loc5_)
                        {
                        }
                        §§goto(addr213);
                     }
                  }
                  §§goto(addr222);
               }
               §§goto(addr221);
            }
            §§pop();
            if(_loc5_ || _loc3_)
            {
               §§goto(addr201);
            }
            §§goto(addr222);
         }
         _cachedBytesTotal = (param1 as ProgressEvent).bytesTotal;
         if(_loc5_ || Boolean(this))
         {
            §§push(_preferEstimatedBytesInAudit);
            if(!_loc6_)
            {
               §§push(§§pop());
               if(_loc5_ || Boolean(param1))
               {
                  §§push(§§pop());
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     if(§§pop())
                     {
                        if(!_loc6_)
                        {
                           §§pop();
                           if(_loc5_ || Boolean(this))
                           {
                              §§push(uint(this.vars.estimatedBytes) > _cachedBytesTotal);
                              if(_loc6_ && Boolean(this))
                              {
                              }
                           }
                           §§goto(addr244);
                        }
                        else
                        {
                           §§goto(addr127);
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc5_ || Boolean(param1))
                        {
                           _cachedBytesTotal = uint(this.vars.estimatedBytes);
                           if(_loc6_ && Boolean(_loc2_))
                           {
                           }
                           §§goto(addr244);
                        }
                        else
                        {
                           §§goto(addr160);
                        }
                     }
                     §§goto(addr350);
                  }
                  §§goto(addr190);
               }
               §§goto(addr222);
            }
            §§goto(addr201);
         }
         §§goto(addr222);
      }
      
      public function get url() : String
      {
         return _url;
      }
      
      override public function auditSize() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:URLRequest = null;
         if(_loc4_)
         {
            if(_auditStream == null)
            {
               if(!_loc5_)
               {
                  _auditStream = new URLStream();
                  if(_loc4_)
                  {
                     _auditStream.addEventListener(ProgressEvent.PROGRESS,_auditStreamHandler,false,0,true);
                     if(_loc5_)
                     {
                     }
                     addr72:
                     _loc1_ = new URLRequest();
                     if(!(_loc5_ && Boolean(this)))
                     {
                        _loc1_.data = _request.data;
                        if(_loc4_)
                        {
                           _loc1_.method = _request.method;
                           if(_loc4_ || _loc3_)
                           {
                           }
                        }
                     }
                     _setRequestURL(_loc1_,_url,!_isLocal || _url.substr(0,4) == "http" ? "gsCacheBusterID=" + _cacheID++ + "&purpose=audit" : "");
                     if(!_loc5_)
                     {
                        _auditStream.load(_loc1_);
                     }
                  }
                  addr49:
                  _auditStream.addEventListener("ioError",_auditStreamHandler,false,0,true);
                  if(!_loc5_)
                  {
                     _auditStream.addEventListener("securityError",_auditStreamHandler,false,0,true);
                  }
                  §§goto(addr72);
               }
            }
            return;
         }
         _auditStream.addEventListener(Event.COMPLETE,_auditStreamHandler,false,0,true);
         if(_loc4_)
         {
            §§goto(addr49);
         }
         §§goto(addr72);
      }
   }
}

