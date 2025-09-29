package net.bigpoint.cityrama.model.cityTreasury
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IOErrorEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.ExternalPaymentPackInfoVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackUpsellingDTO;
   
   public class PaymentRequestHelper extends EventDispatcher
   {
      private var _paymentDictionary:Dictionary;
      
      private var _packs:Vector.<ConfigPaymentPackDTO>;
      
      private var _upsell:Vector.<ConfigPaymentPackUpsellingDTO>;
      
      public function PaymentRequestHelper()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            super();
            if(_loc2_)
            {
            }
            §§goto(addr28);
         }
         this._paymentDictionary = new Dictionary();
         addr28:
      }
      
      public function get paymentDictionary() : Dictionary
      {
         return this._paymentDictionary;
      }
      
      public function requestPacksFromPayment(param1:Vector.<ConfigPaymentPackDTO>, param2:String, param3:String) : void
      {
         var $packs:Vector.<ConfigPaymentPackDTO>;
         var $category:String;
         var $paymentURL:String;
         var paymentRequestString:String;
         var pack:ConfigPaymentPackDTO;
         var urlLoader:URLLoader;
         var request:URLRequest;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         §§push(§§newactivation());
         if(_loc8_ || Boolean(this))
         {
            §§push(null);
            if(!_loc7_)
            {
               §§pop().§§slot[5] = §§pop();
               if(_loc8_ || Boolean(param3))
               {
                  §§push(§§newactivation());
                  if(!(_loc7_ && Boolean(param1)))
                  {
                     §§push(null);
                     if(_loc7_ && Boolean(param2))
                     {
                     }
                     addr67:
                     §§pop().§§slot[7] = §§pop();
                     if(_loc8_ || Boolean(param3))
                     {
                        §§push(§§newactivation());
                        if(_loc8_)
                        {
                           §§pop().§§slot[1] = param1;
                           if(!_loc7_)
                           {
                              §§push(§§newactivation());
                              if(_loc7_)
                              {
                              }
                              addr135:
                              addr118:
                              §§push($paymentURL);
                              if(_loc8_ || Boolean(this))
                              {
                                 §§push(§§pop() + "&");
                                 if(!_loc7_)
                                 {
                                    §§push(§§pop() + $category);
                                 }
                                 §§push(§§pop());
                              }
                              §§pop().§§slot[4] = §§pop();
                              addr136:
                              var _loc5_:int = 0;
                              var _loc6_:* = this._packs;
                              while(§§hasnext(_loc6_,_loc5_))
                              {
                                 §§push(§§newactivation());
                                 if(!_loc7_)
                                 {
                                    §§pop().§§slot[5] = §§nextvalue(_loc5_,_loc6_);
                                    if(_loc7_ && Boolean(param3))
                                    {
                                       continue;
                                    }
                                    §§push(§§newactivation());
                                 }
                                 §§push(paymentRequestString);
                                 if(_loc8_)
                                 {
                                    §§push("&item[]=");
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       §§push(§§pop() + pack.key);
                                    }
                                    §§push(§§pop() + §§pop());
                                 }
                                 §§pop().§§slot[4] = §§pop();
                              }
                              if(_loc8_)
                              {
                                 §§push(§§newactivation());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§pop().§§slot[4] = paymentRequestString + "&price";
                                    if(!(_loc7_ && Boolean(this)))
                                    {
                                       §§push(§§newactivation());
                                       if(!_loc7_)
                                       {
                                          §§pop().§§slot[6] = new URLLoader();
                                          if(_loc7_)
                                          {
                                          }
                                          addr267:
                                          §§push(§§newactivation());
                                          if(_loc7_ && Boolean(this))
                                          {
                                          }
                                          addr284:
                                          §§pop().§§slot[6].load(request);
                                          return;
                                          addr288:
                                       }
                                       §§pop().§§slot[6].addEventListener(IOErrorEvent.IO_ERROR,this.onPHPiOError);
                                       if(!_loc7_)
                                       {
                                          try
                                          {
                                             addr283:
                                             §§goto(addr284);
                                          }
                                          catch(e:Error)
                                          {
                                             if(!(_loc7_ && Boolean(param1)))
                                             {
                                                handlePHPError(urlLoader);
                                             }
                                          }
                                          §§goto(addr284);
                                          §§push(§§newactivation());
                                       }
                                       §§goto(addr288);
                                    }
                                    addr256:
                                    §§push(§§newactivation());
                                    if(_loc8_)
                                    {
                                       addr259:
                                       §§pop().§§slot[6].addEventListener(Event.COMPLETE,this.handlePaymentResponse);
                                       if(!_loc7_)
                                       {
                                          §§goto(addr267);
                                       }
                                       §§goto(addr283);
                                    }
                                    §§goto(addr267);
                                 }
                                 addr245:
                                 §§pop().§§slot[7].method = URLRequestMethod.GET;
                                 if(_loc8_ || Boolean(param2))
                                 {
                                    §§goto(addr256);
                                 }
                                 §§goto(addr267);
                              }
                              §§push(§§newactivation());
                              if(_loc8_)
                              {
                                 §§pop().§§slot[7] = new URLRequest(paymentRequestString);
                                 if(_loc8_ || Boolean(param1))
                                 {
                                    §§push(§§newactivation());
                                    if(!(_loc7_ && Boolean(param1)))
                                    {
                                       §§goto(addr245);
                                    }
                                    §§goto(addr267);
                                 }
                                 §§goto(addr256);
                              }
                              §§goto(addr259);
                           }
                        }
                        addr100:
                        §§push(param3);
                        if(_loc8_ || Boolean(param1))
                        {
                           addr108:
                           §§pop().§§slot[3] = §§pop();
                           if(_loc8_)
                           {
                           }
                        }
                        §§goto(addr135);
                     }
                     this._packs = $packs;
                     if(_loc8_)
                     {
                     }
                     §§goto(addr136);
                  }
               }
               §§goto(addr118);
               §§push(§§newactivation());
            }
            §§pop().§§slot[6] = §§pop();
            if(_loc8_ || Boolean(param3))
            {
               §§push(§§newactivation());
               if(_loc8_)
               {
                  §§goto(addr67);
                  §§push(null);
               }
            }
            §§goto(addr135);
         }
         §§push(param2);
         if(!_loc7_)
         {
            §§pop().§§slot[2] = §§pop();
            if(_loc8_)
            {
               §§push(§§newactivation());
               if(_loc8_ || Boolean(param2))
               {
                  §§goto(addr100);
               }
            }
            §§goto(addr135);
         }
         §§goto(addr108);
      }
      
      public function requestUpsellPacksFromPayment(param1:Vector.<ConfigPaymentPackUpsellingDTO>, param2:String, param3:String) : void
      {
         var $packs:Vector.<ConfigPaymentPackUpsellingDTO>;
         var $category:String;
         var $paymentURL:String;
         var paymentRequestString:String;
         var pack:ConfigPaymentPackUpsellingDTO;
         var urlLoader:URLLoader;
         var request:URLRequest;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         §§push(§§newactivation());
         if(_loc8_ || Boolean(param2))
         {
            §§push(null);
            if(!(_loc7_ && Boolean(this)))
            {
               §§pop().§§slot[5] = §§pop();
               if(_loc8_)
               {
                  addr81:
                  §§push(§§newactivation());
                  if(!_loc7_)
                  {
                     §§push(null);
                     if(_loc8_)
                     {
                     }
                     addr57:
                     §§pop().§§slot[7] = §§pop();
                     if(!_loc7_)
                     {
                        §§push(§§newactivation());
                        if(_loc8_)
                        {
                           §§pop().§§slot[1] = param1;
                           if(_loc8_ || Boolean(param2))
                           {
                           }
                           addr111:
                           this._upsell = $packs;
                           if(_loc7_)
                           {
                           }
                           addr136:
                           var _loc5_:int = 0;
                           var _loc6_:* = this._upsell;
                           while(§§hasnext(_loc6_,_loc5_))
                           {
                              §§push(§§newactivation());
                              if(!(_loc7_ && Boolean(param1)))
                              {
                                 §§pop().§§slot[5] = §§nextvalue(_loc5_,_loc6_);
                                 if(!_loc8_)
                                 {
                                    continue;
                                 }
                                 §§push(§§newactivation());
                              }
                              §§push(paymentRequestString);
                              if(_loc8_ || Boolean(param2))
                              {
                                 §§push("&item[]=");
                                 if(_loc8_)
                                 {
                                    §§push(§§pop() + pack.key);
                                 }
                                 §§push(§§pop() + §§pop());
                              }
                              §§pop().§§slot[4] = §§pop();
                           }
                           if(!(_loc7_ && Boolean(param1)))
                           {
                              §§push(§§newactivation());
                              if(_loc8_)
                              {
                                 §§pop().§§slot[4] = paymentRequestString + "&price";
                                 if(_loc7_ && Boolean(this))
                                 {
                                 }
                                 addr271:
                                 §§push(§§newactivation());
                                 if(_loc8_)
                                 {
                                    §§pop().§§slot[6].addEventListener(Event.COMPLETE,this.handlePaymentResponse);
                                    if(_loc8_ || Boolean(param1))
                                    {
                                       addr287:
                                       §§push(§§newactivation());
                                       if(_loc8_ || Boolean(param2))
                                       {
                                       }
                                    }
                                    addr335:
                                    return;
                                    addr315:
                                 }
                                 addr295:
                                 §§pop().§§slot[6].addEventListener(IOErrorEvent.IO_ERROR,this.onPHPiOError);
                                 if(_loc8_)
                                 {
                                    try
                                    {
                                    }
                                    catch(e:Error)
                                    {
                                       if(_loc8_)
                                       {
                                          handlePHPError(urlLoader);
                                       }
                                    }
                                    §§goto(addr335);
                                    §§push(§§newactivation());
                                 }
                                 §§goto(addr315);
                              }
                              §§pop().§§slot[6].load(request);
                              addr304:
                              §§goto(addr335);
                           }
                           §§push(§§newactivation());
                           if(!(_loc7_ && Boolean(param2)))
                           {
                              §§pop().§§slot[6] = new URLLoader();
                              if(!(_loc7_ && Boolean(param2)))
                              {
                                 §§push(§§newactivation());
                                 if(_loc8_ || Boolean(param3))
                                 {
                                    §§pop().§§slot[7] = new URLRequest(paymentRequestString);
                                    if(!(_loc7_ && Boolean(param3)))
                                    {
                                       §§push(§§newactivation());
                                       if(_loc8_ || Boolean(this))
                                       {
                                          §§pop().§§slot[7].method = URLRequestMethod.GET;
                                          if(_loc7_ && Boolean(param1))
                                          {
                                          }
                                          §§goto(addr335);
                                       }
                                       §§goto(addr295);
                                    }
                                    §§goto(addr271);
                                 }
                              }
                              §§goto(addr287);
                           }
                           §§goto(addr304);
                        }
                     }
                     §§push(§§newactivation());
                  }
                  §§push(param2);
                  if(_loc8_ || Boolean(this))
                  {
                     §§pop().§§slot[2] = §§pop();
                     if(!(_loc7_ && Boolean(param2)))
                     {
                        §§push(§§newactivation());
                        if(_loc8_ || Boolean(param3))
                        {
                           addr105:
                           §§push(param3);
                           if(_loc8_)
                           {
                           }
                           §§push(§§pop() + "&");
                           if(_loc8_)
                           {
                              §§push(§§pop() + $category);
                           }
                           §§pop().§§slot[4] = §§pop();
                        }
                     }
                     §§goto(addr136);
                  }
                  §§pop().§§slot[3] = §§pop();
                  if(_loc7_)
                  {
                  }
                  §§goto(addr111);
               }
               addr73:
               §§push(§§newactivation());
               if(_loc8_ || Boolean(param2))
               {
                  §§goto(addr81);
               }
               §§goto(addr105);
            }
            §§pop().§§slot[6] = §§pop();
            if(!(_loc7_ && Boolean(param1)))
            {
               §§push(§§newactivation());
               if(_loc8_)
               {
                  §§goto(addr57);
                  §§push(null);
               }
            }
            §§goto(addr73);
         }
         §§push($paymentURL);
         if(_loc7_ && Boolean(param1))
         {
         }
         §§goto(addr105);
      }
      
      private function handlePaymentResponse(param1:Event) : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:URLLoader = null;
         var _loc3_:Object = null;
         if(!_loc5_)
         {
            if(param1.target is URLLoader)
            {
            }
            §§goto(addr88);
         }
         _loc2_ = param1.target as URLLoader;
         if(!_loc5_)
         {
            _loc2_.removeEventListener(Event.COMPLETE,this.handlePaymentResponse);
            if(_loc5_ && Boolean(_loc2_))
            {
            }
            §§goto(addr74);
         }
         _loc2_.removeEventListener(IOErrorEvent.IO_ERROR,this.onPHPiOError);
         if(_loc4_ || Boolean(param1))
         {
            addr74:
            if(_loc2_.data)
            {
               addr77:
               _loc3_ = JSON.parse(_loc2_.data);
               if(!_loc5_)
               {
                  this.fillPaymentDictionary(_loc3_);
               }
            }
            addr88:
            return;
         }
         §§goto(addr77);
      }
      
      private function onPHPiOError(param1:IOErrorEvent) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            if(param1.target is URLLoader)
            {
               if(!(_loc2_ && _loc3_))
               {
                  this.handlePHPError(param1.target as URLLoader);
               }
            }
         }
      }
      
      private function handlePHPError(param1:URLLoader) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            param1.removeEventListener(IOErrorEvent.IO_ERROR,this.onPHPiOError);
            if(_loc3_ || Boolean(this))
            {
               param1.removeEventListener(Event.COMPLETE,this.handlePaymentResponse);
               if(_loc3_)
               {
                  this.fillPaymentDictionary();
               }
            }
         }
      }
      
      private function fillPaymentDictionary(param1:Object = null) : void
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:ExternalPaymentPackInfoVo = null;
         var _loc3_:ConfigPaymentPackDTO = null;
         var _loc4_:Object = null;
         var _loc5_:ConfigPaymentPackUpsellingDTO = null;
         var _loc6_:Object = null;
         if(_loc11_)
         {
            this._paymentDictionary = new Dictionary();
            if(!(_loc12_ && Boolean(param1)))
            {
               if(!param1)
               {
                  if(_loc12_)
                  {
                  }
               }
               addr60:
               if(!this._packs)
               {
                  if(this._upsell)
                  {
                     if(_loc11_ || Boolean(param1))
                     {
                        addr232:
                        var _loc7_:int = 0;
                        if(_loc11_ || Boolean(param1))
                        {
                           addr241:
                           var _loc8_:* = this._upsell;
                           loop0:
                           while(true)
                           {
                              §§push(§§hasnext(_loc8_,_loc7_));
                              addr341:
                              while(true)
                              {
                                 if(!§§pop())
                                 {
                                    break loop0;
                                 }
                                 _loc5_ = §§nextvalue(_loc7_,_loc8_);
                                 _loc2_ = new ExternalPaymentPackInfoVo();
                                 if(_loc11_ || Boolean(this))
                                 {
                                    _loc2_.packConfigId = _loc5_.id;
                                 }
                                 for each(_loc6_ in param1.items)
                                 {
                                    if(_loc6_.type != _loc5_.key)
                                    {
                                       continue;
                                    }
                                    if(_loc11_ || Boolean(_loc2_))
                                    {
                                       _loc2_.currency = _loc6_.priceCurrency;
                                       if(!_loc12_)
                                       {
                                          _loc2_.price = _loc6_.price;
                                          if(_loc12_ && Boolean(this))
                                          {
                                          }
                                       }
                                       addr322:
                                       break;
                                    }
                                    _loc2_.amount = Number(_loc6_.amount);
                                    §§goto(addr322);
                                 }
                                 if(_loc11_ || Boolean(_loc3_))
                                 {
                                    this._paymentDictionary[_loc5_.key] = _loc2_;
                                 }
                                 continue loop0;
                              }
                           }
                        }
                     }
                  }
               }
               §§goto(addr344);
            }
            _loc7_ = 0;
            _loc8_ = this._packs;
            while(true)
            {
               §§push(§§hasnext(_loc8_,_loc7_));
               if(!_loc12_)
               {
                  if(§§pop())
                  {
                     _loc3_ = §§nextvalue(_loc7_,_loc8_);
                     _loc2_ = new ExternalPaymentPackInfoVo();
                     if(_loc11_)
                     {
                        _loc2_.packConfigId = _loc3_.id;
                     }
                     for each(_loc4_ in param1.items)
                     {
                        §§push(_loc4_.type == _loc3_.key);
                        if(!(_loc12_ && Boolean(_loc2_)))
                        {
                           if(!§§pop())
                           {
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 §§pop();
                                 addr180:
                                 if(_loc11_ || Boolean(param1))
                                 {
                                    §§push(_loc4_.type + "_");
                                    if(!(_loc12_ && Boolean(param1)))
                                    {
                                       §§push(§§pop() + int(_loc4_.amount));
                                    }
                                    §§push(§§pop() == _loc3_.key);
                                 }
                                 _loc2_.amount = Number(_loc4_.amount);
                                 break;
                              }
                           }
                        }
                        if(!§§pop())
                        {
                           continue;
                        }
                        if(!(_loc12_ && Boolean(this)))
                        {
                           _loc2_.currency = _loc4_.priceCurrency;
                           if(_loc12_)
                           {
                           }
                           §§goto(addr180);
                        }
                        _loc2_.price = _loc4_.price;
                        if(_loc11_ || Boolean(this))
                        {
                        }
                        §§goto(addr180);
                     }
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        this._paymentDictionary[_loc2_.packConfigId] = _loc2_;
                     }
                     continue;
                  }
                  if(!_loc12_)
                  {
                     if(_loc11_)
                     {
                        if(!(_loc11_ || Boolean(_loc2_)))
                        {
                           §§goto(addr232);
                        }
                        addr344:
                        return;
                     }
                  }
                  §§goto(addr241);
               }
               break;
            }
            §§goto(addr341);
         }
         param1 = new Object();
         if(_loc11_ || Boolean(this))
         {
            param1.items = new Array();
         }
         §§goto(addr60);
      }
   }
}

