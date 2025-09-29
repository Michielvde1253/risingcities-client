package net.bigpoint.cityrama.view.upselling.vo
{
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackUpsellingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentUpsellDTO;
   
   public class UpsellingOfferLayerVo
   {
      private var _packConfig:ConfigPaymentPackDTO;
      
      private var _currentUpsell:PlayerPaymentUpsellDTO;
      
      public function UpsellingOfferLayerVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super();
         }
      }
      
      public function get packConfig() : ConfigPaymentPackDTO
      {
         return this._packConfig;
      }
      
      public function set packConfig(param1:ConfigPaymentPackDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._packConfig = param1;
         }
      }
      
      public function get currentUpsell() : PlayerPaymentUpsellDTO
      {
         return this._currentUpsell;
      }
      
      public function set currentUpsell(param1:PlayerPaymentUpsellDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._currentUpsell = param1;
         }
      }
      
      public function get locaID() : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:ConfigPaymentPackUpsellingDTO = null;
         var _loc2_:ConfigTagDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.packConfig.upsellPackages;
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(!(_loc6_ && Boolean(_loc1_)))
            {
               if(§§pop())
               {
                  _loc1_ = §§nextvalue(_loc3_,_loc4_);
                  if(_loc6_ && Boolean(_loc2_))
                  {
                     addr63:
                     break;
                  }
                  §§push(_loc1_.key);
                  if(_loc6_ && Boolean(_loc1_))
                  {
                     return §§pop();
                  }
                  if(§§pop() == this.currentUpsell.type)
                  {
                     if(!(_loc6_ && Boolean(_loc1_)))
                     {
                        break;
                     }
                  }
                  continue;
               }
               if(_loc7_ || Boolean(this))
               {
                  if(!(_loc6_ && Boolean(this)))
                  {
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        _loc3_ = 0;
                        if(_loc7_)
                        {
                           _loc4_ = this.packConfig.configTags;
                           while(true)
                           {
                              §§push(§§hasnext(_loc4_,_loc3_));
                           }
                        }
                     }
                     §§goto(addr292);
                  }
                  §§goto(addr291);
               }
               §§goto(addr290);
            }
            while(true)
            {
               if(!§§pop())
               {
                  addr290:
                  addr291:
                  addr292:
                  return "";
               }
               _loc2_ = §§nextvalue(_loc3_,_loc4_);
               if(!_loc6_)
               {
                  var _loc5_:* = _loc2_.tagName;
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                     if(_loc7_ || Boolean(_loc1_))
                     {
                        §§push(_loc5_);
                        if(!_loc6_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc6_ && Boolean(this)))
                              {
                                 §§push(0);
                                 if(_loc7_)
                                 {
                                 }
                              }
                              §§goto(addr286);
                           }
                           §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                           }
                           addr223:
                           §§push(_loc5_);
                           if(_loc7_ || Boolean(this))
                           {
                              addr231:
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc6_ && Boolean(this)))
                                 {
                                    §§push(2);
                                    if(!_loc6_)
                                    {
                                       addr242:
                                    }
                                 }
                                 else
                                 {
                                    addr258:
                                    §§push(3);
                                    if(_loc6_)
                                    {
                                    }
                                 }
                                 addr281:
                              }
                              else
                              {
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                                 if(!_loc6_)
                                 {
                                    §§push(_loc5_);
                                    if(_loc7_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                             §§goto(addr258);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                                       }
                                    }
                                 }
                                 addr271:
                                 §§push(_loc5_);
                              }
                              §§goto(addr286);
                           }
                        }
                        if(§§pop() !== §§pop())
                        {
                           §§push(5);
                        }
                        §§goto(addr286);
                     }
                     §§push(_loc5_);
                     if(!(_loc6_ && Boolean(_loc2_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!(_loc6_ && Boolean(_loc1_)))
                           {
                              §§push(1);
                              if(!(_loc7_ || Boolean(this)))
                              {
                                 §§goto(addr242);
                              }
                           }
                           else
                           {
                              §§goto(addr258);
                           }
                        }
                        else
                        {
                           §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                           if(_loc7_ || Boolean(_loc1_))
                           {
                              §§goto(addr223);
                           }
                           §§goto(addr271);
                        }
                        §§goto(addr286);
                     }
                     §§goto(addr231);
                  }
                  §§push(4);
                  if(_loc7_ || Boolean(_loc1_))
                  {
                     §§goto(addr281);
                  }
                  §§goto(addr286);
               }
               addr286:
               switch(§§pop())
               {
                  case 0:
                     §§push("realCurrency");
                     if(_loc7_ || Boolean(_loc3_))
                     {
                        return §§pop();
                     }
                     break;
                  case 1:
                  case 2:
                  case 3:
                  case 4:
               }
               return §§pop();
               §§push("pack");
            }
         }
         §§goto(addr63);
         §§push(_loc1_.localeId);
      }
   }
}

