package net.bigpoint.cityrama.view.newsscreen.vo
{
   public class NewsScreenSlideVo
   {
      public static const EXTERNAL:String = "EXTERNAL";
      
      public static const EXTERNAL_PARAM:String = "EXTERNAL_PARAM";
      
      public static const EKOMI:String = "EKOMI";
      
      public static const PAYMENT:String = "PAYMENT";
      
      public static const PLAYFIELD_ITEM:String = "PLAYFIELD_ITEM";
      
      public static const FORUM:String = "FORUM";
      
      public static const CITY_TREASURY:String = "CITY_TREASURY";
      
      public static const GOOD:String = "GOOD";
      
      public static const EVENT_SQUARE:String = "EVENT_SQUARE";
      
      public static const CITY_WHEEL:String = "CITY_WHEEL";
      
      public static const MYSTERY_BUILDING:String = "MYSTERY_BUILDING";
      
      public static const EXPANSION_SALE:String = "EXPANSION_SALE";
      
      public static const NO_ACTION:String = "NO_ACTION";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         EXTERNAL = "EXTERNAL";
         if(!_loc1_)
         {
            EXTERNAL_PARAM = "EXTERNAL_PARAM";
            if(!_loc1_)
            {
               EKOMI = "EKOMI";
               if(_loc2_)
               {
               }
               addr73:
               EVENT_SQUARE = "EVENT_SQUARE";
               if(!_loc1_)
               {
                  CITY_WHEEL = "CITY_WHEEL";
                  if(_loc2_ || NewsScreenSlideVo)
                  {
                  }
                  addr115:
                  NO_ACTION = "NO_ACTION";
               }
               addr95:
               MYSTERY_BUILDING = "MYSTERY_BUILDING";
               if(!(_loc1_ && _loc1_))
               {
                  addr105:
                  EXPANSION_SALE = "EXPANSION_SALE";
                  if(_loc2_ || _loc2_)
                  {
                     §§goto(addr115);
                  }
               }
            }
            addr46:
            FORUM = "FORUM";
            if(_loc2_)
            {
               CITY_TREASURY = "CITY_TREASURY";
               if(_loc2_ || NewsScreenSlideVo)
               {
                  GOOD = "GOOD";
                  if(_loc2_)
                  {
                  }
                  §§goto(addr95);
               }
               §§goto(addr105);
            }
            §§goto(addr73);
         }
         PAYMENT = "PAYMENT";
         if(!_loc1_)
         {
            PLAYFIELD_ITEM = "PLAYFIELD_ITEM";
            if(!(_loc1_ && _loc1_))
            {
               §§goto(addr46);
            }
         }
         §§goto(addr115);
      }
      
      private var _gfxId:Number;
      
      private var _localeId:String;
      
      private var _type:String = "";
      
      private var _linkValue:String;
      
      private var _orderId:int;
      
      public function NewsScreenSlideVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            super();
         }
      }
      
      public function get gfxId() : Number
      {
         return this._gfxId;
      }
      
      public function set gfxId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._gfxId = param1;
         }
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function set localeId(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._localeId = param1;
         }
      }
      
      public function get linkValue() : String
      {
         return this._linkValue;
      }
      
      public function set linkValue(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._linkValue = param1;
         }
      }
      
      public function get type() : String
      {
         return this._type;
      }
      
      public function set type(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._type = param1;
         }
      }
      
      public function get haslink() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this._type == "");
         if(!_loc1_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get orderId() : int
      {
         return this._orderId;
      }
      
      public function set orderId(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._orderId = param1;
         }
      }
      
      public function get buttonLabelIdentifier() : String
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = this.type;
         if(_loc3_)
         {
            §§push(EXTERNAL);
            if(!(_loc2_ && Boolean(_loc1_)))
            {
               §§push(_loc1_);
               if(_loc3_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc2_ && _loc3_))
                     {
                        §§push(0);
                        if(_loc2_)
                        {
                           addr320:
                        }
                     }
                     else
                     {
                        addr342:
                        §§push(8);
                        if(!_loc2_)
                        {
                           addr345:
                        }
                        else
                        {
                           addr357:
                        }
                     }
                  }
                  else
                  {
                     §§push(EXTERNAL_PARAM);
                     if(_loc3_)
                     {
                        §§push(_loc1_);
                        if(!(_loc2_ && _loc3_))
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc3_)
                              {
                                 §§push(1);
                                 if(_loc2_ && _loc3_)
                                 {
                                    addr243:
                                 }
                              }
                              else
                              {
                                 addr258:
                                 §§push(4);
                                 if(_loc2_ && Boolean(this))
                                 {
                                    addr294:
                                 }
                              }
                           }
                           else
                           {
                              §§push(EKOMI);
                              if(_loc3_ || Boolean(this))
                              {
                                 §§push(_loc1_);
                                 if(_loc2_ && _loc3_)
                                 {
                                 }
                                 addr314:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc2_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    §§push(MYSTERY_BUILDING);
                                    if(_loc3_)
                                    {
                                    }
                                    addr347:
                                    if(§§pop() !== _loc1_)
                                    {
                                       §§push(10);
                                    }
                                 }
                                 addr349:
                                 §§push(9);
                                 if(!(_loc2_ && _loc2_))
                                 {
                                    §§goto(addr357);
                                 }
                              }
                           }
                        }
                        addr255:
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_)
                           {
                              §§goto(addr258);
                           }
                           else
                           {
                              addr286:
                              §§push(5);
                              if(_loc2_ && Boolean(_loc1_))
                              {
                                 §§goto(addr345);
                              }
                           }
                           §§goto(addr294);
                        }
                        else
                        {
                           §§push(CITY_TREASURY);
                           if(!(_loc2_ && Boolean(this)))
                           {
                              §§push(_loc1_);
                              if(_loc3_ || _loc3_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc2_)
                                    {
                                       §§goto(addr286);
                                    }
                                    §§goto(addr345);
                                 }
                                 else
                                 {
                                    §§push(EVENT_SQUARE);
                                    if(_loc3_)
                                    {
                                       §§push(_loc1_);
                                       if(_loc3_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc2_)
                                             {
                                                addr304:
                                                §§push(6);
                                                if(!_loc3_)
                                                {
                                                   §§goto(addr320);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(CITY_WHEEL);
                                             if(_loc3_)
                                             {
                                                addr311:
                                                §§push(_loc1_);
                                                if(_loc3_)
                                                {
                                                }
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!(_loc2_ && Boolean(this)))
                                                   {
                                                      §§goto(addr342);
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(NO_ACTION);
                                                }
                                             }
                                          }
                                          §§goto(addr349);
                                       }
                                    }
                                    §§goto(addr347);
                                 }
                              }
                              §§goto(addr314);
                           }
                        }
                     }
                     addr219:
                     §§push(_loc1_);
                     if(_loc3_ || Boolean(this))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc3_ || _loc2_)
                           {
                              §§push(3);
                              if(_loc3_ || Boolean(_loc1_))
                              {
                                 §§goto(addr243);
                              }
                              else
                              {
                                 §§goto(addr357);
                              }
                           }
                        }
                        else
                        {
                           §§push(FORUM);
                           if(_loc3_)
                           {
                              §§push(_loc1_);
                              if(_loc3_ || Boolean(this))
                              {
                              }
                              §§goto(addr314);
                           }
                           §§goto(addr311);
                        }
                     }
                     §§goto(addr255);
                  }
                  §§goto(addr362);
               }
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(2);
                     if(!(_loc3_ || _loc3_))
                     {
                        §§goto(addr357);
                     }
                  }
                  else
                  {
                     §§goto(addr304);
                  }
               }
               else
               {
                  §§push(PLAYFIELD_ITEM);
                  if(_loc3_)
                  {
                     §§goto(addr219);
                  }
                  §§goto(addr347);
               }
               §§goto(addr362);
            }
            §§push(_loc1_);
            if(_loc3_)
            {
               §§goto(addr311);
            }
            §§goto(addr347);
         }
         §§push(7);
         if(!_loc2_)
         {
            §§goto(addr320);
         }
         else
         {
            §§goto(addr345);
         }
         return §§pop();
      }
   }
}

