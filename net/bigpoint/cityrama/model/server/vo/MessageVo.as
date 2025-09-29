package net.bigpoint.cityrama.model.server.vo
{
   public class MessageVo
   {
      public var headerLength:uint;
      
      public var messageLength:uint;
      
      private var _json:*;
      
      private var _header:String;
      
      public function MessageVo(param1:String = "", param2:* = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && Boolean(this)))
         {
            super();
            if(!_loc3_)
            {
               this._json = param1;
               if(_loc3_)
               {
               }
            }
            §§goto(addr40);
         }
         this._header = param2;
         addr40:
      }
      
      public function get bytesExpected() : uint
      {
         return this.messageLength + this.headerLength;
      }
      
      public function get json() : *
      {
         return this._json;
      }
      
      public function get header() : String
      {
         return this._header;
      }
      
      public function set json(param1:*) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._json = param1;
         }
      }
      
      public function set header(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._header = param1;
         }
      }
      
      public function toString() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = "";
         if(!_loc2_)
         {
            §§push(_loc1_);
            if(_loc3_)
            {
               §§push("MessageVo{");
               if(_loc3_ || _loc3_)
               {
                  §§push(§§pop() + §§pop());
                  if(!_loc2_)
                  {
                     _loc1_ = §§pop();
                     if(_loc3_ || Boolean(this))
                     {
                        §§push(_loc1_);
                        if(_loc3_ || Boolean(this))
                        {
                           §§push("json: ");
                           if(_loc3_)
                           {
                           }
                           addr100:
                           §§push(§§pop() + §§pop());
                           if(_loc3_)
                           {
                              addr103:
                              §§push(§§pop());
                              if(_loc3_)
                              {
                              }
                              addr117:
                              §§push(§§pop() + "}");
                           }
                           _loc1_ = §§pop();
                           addr121:
                           return _loc1_;
                           addr120:
                        }
                        _loc1_ = §§pop();
                        if(_loc3_)
                        {
                        }
                        §§goto(addr120);
                     }
                     addr109:
                     §§push(_loc1_);
                     if(!(_loc2_ && Boolean(this)))
                     {
                        §§goto(addr117);
                     }
                     §§goto(addr121);
                  }
                  addr71:
                  §§push(§§pop());
                  if(_loc3_ || Boolean(this))
                  {
                  }
                  §§goto(addr121);
               }
               §§push(§§pop() + this.json);
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§push(§§pop() + §§pop());
                  if(_loc3_)
                  {
                     §§goto(addr71);
                  }
                  §§goto(addr103);
               }
               §§goto(addr100);
            }
            _loc1_ = §§pop();
            if(_loc2_)
            {
            }
            §§goto(addr109);
         }
         §§push(_loc1_);
         if(!_loc2_)
         {
            §§push(", header: ");
            if(!_loc2_)
            {
               §§push(§§pop() + this._header);
               if(_loc3_)
               {
                  §§goto(addr100);
               }
            }
         }
         §§goto(addr103);
      }
      
      public function clone() : MessageVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MessageVo = new MessageVo();
         if(!(_loc2_ && _loc3_))
         {
            _loc1_.messageLength = this.messageLength;
            if(!(_loc2_ && Boolean(this)))
            {
               _loc1_.headerLength = this.headerLength;
               if(!(_loc2_ && _loc2_))
               {
                  _loc1_.header = this.header;
                  if(!_loc2_)
                  {
                     _loc1_.json = this.json;
                  }
               }
            }
         }
         return _loc1_;
      }
   }
}

