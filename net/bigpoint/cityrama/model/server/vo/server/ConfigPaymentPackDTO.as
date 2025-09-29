package net.bigpoint.cityrama.model.server.vo.server
{
   public class ConfigPaymentPackDTO
   {
      private var _id:Number;
      
      private var _key:String;
      
      private var _type:String;
      
      private var _locaId:int;
      
      private var _gfxId:int;
      
      private var _resources:Vector.<ConfigOutputDTO>;
      
      private var _goods:Vector.<ConfigOutputDTO>;
      
      private var _permissions:Vector.<ConfigOutputDTO>;
      
      private var _assists:Vector.<ConfigOutputDTO>;
      
      private var _improvements:Vector.<ConfigOutputDTO>;
      
      private var _tagIds:Vector.<Number>;
      
      private var _priceRC:Number = 0;
      
      private var _configTags:Vector.<ConfigTagDTO>;
      
      private var _upsellPackages:Vector.<ConfigPaymentPackUpsellingDTO>;
      
      public function ConfigPaymentPackDTO(param1:Object)
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Number = NaN;
         if(!(_loc12_ && Boolean(_loc3_)))
         {
            super();
            if(_loc11_ || Boolean(this))
            {
               this._id = param1.id;
               if(_loc11_ || Boolean(_loc2_))
               {
                  this._key = param1.k;
                  if(_loc12_)
                  {
                  }
                  addr77:
                  this._locaId = param1.fl;
                  if(_loc12_)
                  {
                  }
                  var _loc9_:* = 0;
                  var _loc10_:* = param1.r;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc10_,_loc9_));
                     if(_loc11_)
                     {
                        if(§§pop())
                        {
                           _loc2_ = §§nextvalue(_loc9_,_loc10_);
                           if(!_loc12_)
                           {
                              this._resources.push(new ConfigOutputDTO(_loc2_));
                           }
                           continue;
                        }
                        if(!(_loc12_ && Boolean(param1)))
                        {
                           if(_loc11_ || Boolean(this))
                           {
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 this._goods = new Vector.<ConfigOutputDTO>();
                                 if(!_loc12_)
                                 {
                                    §§push(0);
                                    if(_loc11_)
                                    {
                                       _loc9_ = §§pop();
                                       if(!_loc12_)
                                       {
                                          _loc10_ = param1.g;
                                          loop1:
                                          while(true)
                                          {
                                             §§push(§§hasnext(_loc10_,_loc9_));
                                             if(_loc11_)
                                             {
                                                if(§§pop())
                                                {
                                                   _loc3_ = §§nextvalue(_loc9_,_loc10_);
                                                   if(!_loc12_)
                                                   {
                                                      this._goods.push(new ConfigOutputDTO(_loc3_));
                                                   }
                                                   continue;
                                                }
                                                if(!(_loc12_ && Boolean(param1)))
                                                {
                                                   if(_loc11_ || Boolean(_loc3_))
                                                   {
                                                      if(!(_loc12_ && Boolean(_loc3_)))
                                                      {
                                                         this._permissions = new Vector.<ConfigOutputDTO>();
                                                         if(_loc11_ || Boolean(_loc3_))
                                                         {
                                                            §§push(0);
                                                            if(!(_loc12_ && Boolean(param1)))
                                                            {
                                                               _loc9_ = §§pop();
                                                               if(!_loc12_)
                                                               {
                                                                  _loc10_ = param1.p;
                                                                  while(true)
                                                                  {
                                                                     §§push(§§hasnext(_loc10_,_loc9_));
                                                                     if(_loc11_ || Boolean(this))
                                                                     {
                                                                        if(§§pop())
                                                                        {
                                                                           _loc4_ = §§nextvalue(_loc9_,_loc10_);
                                                                           if(_loc11_)
                                                                           {
                                                                              this._permissions.push(new ConfigOutputDTO(_loc4_));
                                                                           }
                                                                           continue;
                                                                        }
                                                                        if(_loc11_ || Boolean(param1))
                                                                        {
                                                                           if(!_loc12_)
                                                                           {
                                                                              if(_loc11_)
                                                                              {
                                                                                 this._assists = new Vector.<ConfigOutputDTO>();
                                                                                 if(_loc11_)
                                                                                 {
                                                                                 }
                                                                              }
                                                                              §§push(0);
                                                                              if(_loc11_ || Boolean(_loc2_))
                                                                              {
                                                                              }
                                                                              addr462:
                                                                              _loc9_ = §§pop();
                                                                              if(_loc11_)
                                                                              {
                                                                                 _loc10_ = param1.tag;
                                                                                 if(_loc11_ || Boolean(_loc2_))
                                                                                 {
                                                                                    addr494:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§hasnext(_loc10_,_loc9_));
                                                                                       if(!(_loc12_ && Boolean(this)))
                                                                                       {
                                                                                          break loop1;
                                                                                       }
                                                                                       break;
                                                                                    }
                                                                                    loop4:
                                                                                    while(§§pop())
                                                                                    {
                                                                                       _loc6_ = §§nextvalue(_loc9_,_loc10_);
                                                                                       if(_loc11_ || Boolean(this))
                                                                                       {
                                                                                          this._upsellPackages.push(new ConfigPaymentPackUpsellingDTO(_loc6_));
                                                                                       }
                                                                                       while(true)
                                                                                       {
                                                                                          continue loop4;
                                                                                       }
                                                                                    }
                                                                                    addr494:
                                                                                 }
                                                                                 while(true)
                                                                                 {
                                                                                    this._tagIds.push(_loc8_);
                                                                                    §§goto(addr494);
                                                                                 }
                                                                                 addr490:
                                                                              }
                                                                           }
                                                                           addr508:
                                                                           if(_loc11_)
                                                                           {
                                                                           }
                                                                           §§goto(addr576);
                                                                        }
                                                                        if(_loc11_)
                                                                        {
                                                                           if(!(_loc12_ && Boolean(_loc2_)))
                                                                           {
                                                                              this._improvements = new Vector.<ConfigOutputDTO>();
                                                                              if(_loc12_ && Boolean(param1))
                                                                              {
                                                                              }
                                                                              addr441:
                                                                              this._tagIds = new Vector.<Number>();
                                                                              if(!_loc12_)
                                                                              {
                                                                                 if(param1.tag)
                                                                                 {
                                                                                    if(_loc11_ || Boolean(_loc3_))
                                                                                    {
                                                                                    }
                                                                                 }
                                                                              }
                                                                              this._upsellPackages = new Vector.<ConfigPaymentPackUpsellingDTO>();
                                                                              if(_loc11_)
                                                                              {
                                                                              }
                                                                           }
                                                                           §§goto(addr576);
                                                                        }
                                                                        if(!(_loc12_ && Boolean(_loc2_)))
                                                                        {
                                                                           §§goto(addr441);
                                                                        }
                                                                     }
                                                                     break;
                                                                  }
                                                                  loop6:
                                                                  while(true)
                                                                  {
                                                                     if(!§§pop())
                                                                     {
                                                                        if(!(_loc12_ && Boolean(_loc3_)))
                                                                        {
                                                                           addr425:
                                                                           if(!(_loc12_ && Boolean(_loc3_)))
                                                                           {
                                                                              §§goto(addr433);
                                                                           }
                                                                           addr541:
                                                                           _loc10_ = param1.up;
                                                                           §§goto(addr572);
                                                                        }
                                                                     }
                                                                     else
                                                                     {
                                                                        _loc7_ = §§nextvalue(_loc9_,_loc10_);
                                                                        if(!(_loc12_ && Boolean(this)))
                                                                        {
                                                                           this._improvements.push(new ConfigOutputDTO(_loc7_));
                                                                        }
                                                                        while(true)
                                                                        {
                                                                           §§push(§§hasnext(_loc10_,_loc9_));
                                                                           if(_loc11_ || Boolean(this))
                                                                           {
                                                                              continue loop6;
                                                                           }
                                                                        }
                                                                        addr409:
                                                                     }
                                                                     §§goto(addr573);
                                                                  }
                                                               }
                                                            }
                                                         }
                                                         addr533:
                                                         _loc9_ = 0;
                                                         addr532:
                                                         if(_loc11_ || Boolean(_loc2_))
                                                         {
                                                            §§goto(addr541);
                                                         }
                                                      }
                                                      this._configTags = new Vector.<ConfigTagDTO>();
                                                      if(_loc11_ || Boolean(_loc2_))
                                                      {
                                                         §§goto(addr441);
                                                      }
                                                      addr576:
                                                      return;
                                                   }
                                                }
                                             }
                                             break;
                                          }
                                          while(true)
                                          {
                                             if(!§§pop())
                                             {
                                                if(_loc11_)
                                                {
                                                   if(!_loc12_)
                                                   {
                                                      §§goto(addr508);
                                                   }
                                                }
                                             }
                                             else
                                             {
                                                _loc8_ = §§nextvalue(_loc9_,_loc10_);
                                                if(!(_loc12_ && Boolean(param1)))
                                                {
                                                   §§goto(addr490);
                                                }
                                                §§goto(addr494);
                                             }
                                             §§goto(addr573);
                                          }
                                       }
                                       addr575:
                                       §§goto(addr508);
                                    }
                                    _loc9_ = §§pop();
                                    if(_loc12_)
                                    {
                                    }
                                    addr385:
                                    _loc10_ = param1.i;
                                    §§goto(addr409);
                                 }
                                 if(param1.i)
                                 {
                                    if(_loc11_ || Boolean(_loc2_))
                                    {
                                       §§push(0);
                                       if(!_loc12_)
                                       {
                                          _loc9_ = §§pop();
                                          if(_loc11_ || Boolean(param1))
                                          {
                                             §§goto(addr385);
                                          }
                                          §§goto(addr541);
                                       }
                                       §§goto(addr462);
                                    }
                                    §§goto(addr532);
                                 }
                                 §§goto(addr441);
                              }
                              §§push(0);
                              if(_loc11_)
                              {
                                 §§goto(addr462);
                              }
                              §§goto(addr533);
                           }
                           _loc10_ = param1.a;
                           while(true)
                           {
                              §§push(§§hasnext(_loc10_,_loc9_));
                              if(!_loc12_)
                              {
                                 break loop0;
                              }
                              §§goto(addr573);
                           }
                           addr334:
                        }
                        §§goto(addr575);
                     }
                     break;
                  }
                  while(true)
                  {
                     if(!§§pop())
                     {
                        if(_loc11_)
                        {
                           §§goto(addr340);
                        }
                        §§goto(addr425);
                     }
                     else
                     {
                        _loc5_ = §§nextvalue(_loc9_,_loc10_);
                        if(_loc11_ || Boolean(this))
                        {
                           this._assists.push(new ConfigOutputDTO(_loc5_));
                        }
                        §§goto(addr334);
                     }
                  }
               }
               this._type = param1.t;
               if(_loc11_ || Boolean(_loc3_))
               {
                  §§goto(addr77);
               }
            }
         }
         this._gfxId = param1.gf;
         if(!_loc12_)
         {
            if(param1.rc)
            {
               if(_loc11_)
               {
                  this._priceRC = param1.rc;
                  if(_loc12_ && Boolean(_loc3_))
                  {
                  }
               }
            }
            this._resources = new Vector.<ConfigOutputDTO>();
         }
         §§goto(addr77);
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function get key() : String
      {
         return this._key;
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function get resources() : Vector.<ConfigOutputDTO>
      {
         return this._resources;
      }
      
      public function get goods() : Vector.<ConfigOutputDTO>
      {
         return this._goods;
      }
      
      public function get permissions() : Vector.<ConfigOutputDTO>
      {
         return this._permissions;
      }
      
      public function get assists() : Vector.<ConfigOutputDTO>
      {
         return this._assists;
      }
      
      public function get improvements() : Vector.<ConfigOutputDTO>
      {
         return this._improvements;
      }
      
      public function get tagIds() : Vector.<Number>
      {
         return this._tagIds;
      }
      
      public function get priceRC() : Number
      {
         return this._priceRC;
      }
      
      public function get configTags() : Vector.<ConfigTagDTO>
      {
         return this._configTags;
      }
      
      public function set configTags(param1:Vector.<ConfigTagDTO>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._configTags = param1;
         }
      }
      
      public function get locaId() : int
      {
         return this._locaId;
      }
      
      public function get gfxId() : int
      {
         return this._gfxId;
      }
      
      public function get upsellPackages() : Vector.<ConfigPaymentPackUpsellingDTO>
      {
         return this._upsellPackages;
      }
   }
}

