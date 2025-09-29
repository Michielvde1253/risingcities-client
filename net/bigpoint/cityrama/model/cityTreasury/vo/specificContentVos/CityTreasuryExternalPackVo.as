package net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.model.cityTreasury.vo.ICityTreasuryContentVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   
   public class CityTreasuryExternalPackVo implements ICityTreasuryContentVo
   {
      private var _pack:ConfigPaymentPackDTO;
      
      private var _price:Number = 0;
      
      private var _discountedPrice:Number = -1;
      
      private var _currency:String = "€";
      
      private var _icon:String;
      
      private var _packContent:ArrayCollection;
      
      public function CityTreasuryExternalPackVo()
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super();
         }
      }
      
      public function get pack() : ConfigPaymentPackDTO
      {
         return this._pack;
      }
      
      public function set pack(param1:ConfigPaymentPackDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._pack = param1;
         }
      }
      
      public function set price(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._price = param1;
         }
      }
      
      public function set discountedPrice(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            this._discountedPrice = param1;
         }
      }
      
      public function set currency(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._currency = param1;
         }
      }
      
      public function set icon(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._icon = param1;
         }
      }
      
      public function get packGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(this._pack)
            {
               if(!_loc2_)
               {
                  §§push(§§findproperty(BriskDynaVo));
                  §§push("gui_popups_goodRebuyPopup");
                  §§push("rebuyPack_");
                  if(_loc1_)
                  {
                     §§push(§§pop() + this._pack.gfxId);
                     if(!_loc2_)
                     {
                        §§push(§§pop() + "_big");
                     }
                  }
                  return new §§pop().BriskDynaVo(§§pop(),§§pop());
               }
            }
         }
         return null;
      }
      
      public function get smallPackIconGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._icon)
            {
               if(_loc1_ || _loc2_)
               {
               }
            }
            return null;
         }
         return new BriskDynaVo("gui_popups_paperPopup",this._icon + "_small");
      }
      
      public function get bigPackIconGfx() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(this._icon)
            {
               if(_loc1_ || _loc1_)
               {
                  return new BriskDynaVo("gui_popups_paperPopup",this._icon + "_medium");
               }
            }
         }
         return null;
      }
      
      public function get packName() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(this._pack)
            {
               if(!(_loc1_ && _loc1_))
               {
                  §§push(LocaUtils);
                  §§push("rcl.purchasePacks.name");
                  §§push("rcl.purchasePacks.name.");
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(§§pop() + this._pack.locaId);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr63);
                  }
                  addr63:
                  return §§pop().getString(§§pop(),§§pop());
                  §§push(§§pop() + ".capital");
               }
            }
         }
         return "";
      }
      
      public function get packDescription() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            if(this._pack)
            {
               if(_loc1_)
               {
                  §§push(LocaUtils);
                  §§push("rcl.purchasePacks.description");
                  §§push("rcl.purchasePacks.description.");
                  if(_loc1_ || _loc1_)
                  {
                     §§push(§§pop() + this._pack.locaId);
                     if(_loc1_ || _loc2_)
                     {
                        §§push(§§pop() + ".flavor");
                     }
                  }
                  return §§pop().getString(§§pop(),§§pop());
               }
            }
         }
         return "";
      }
      
      public function get buttonLabel() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._discountedPrice);
            if(!_loc1_)
            {
               §§push(-1);
               if(!_loc1_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc2_)
                     {
                        return this.priceLabel;
                     }
                  }
               }
               §§goto(addr39);
            }
            addr38:
            addr39:
            §§push(§§pop().toFixed(§§pop()) + " ");
            if(!(_loc1_ && _loc2_))
            {
               §§push(§§pop() + this._currency);
            }
            return §§pop();
            §§push(2);
         }
         §§goto(addr38);
         §§push(this._discountedPrice);
      }
      
      public function get hasDiscount() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._discountedPrice == -1);
         if(_loc1_ || Boolean(this))
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get priceLabel() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this._price.toFixed(2) + " ");
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() + this._currency);
         }
         return §§pop();
      }
      
      public function get buttonTooltip() : String
      {
         return LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.button.enabled.tooltip");
      }
      
      public function get packContentData() : ArrayCollection
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:RewardItemComponentVo = null;
         var _loc2_:ConfigOutputDTO = null;
         if(_loc6_ || Boolean(_loc1_))
         {
            if(this._pack)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  if(!this._packContent)
                  {
                     if(_loc5_)
                     {
                     }
                  }
               }
               addr46:
               var _loc3_:* = 0;
               var _loc4_:* = this._pack.resources;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc4_,_loc3_));
                  if(!_loc5_)
                  {
                     if(§§pop())
                     {
                        _loc2_ = §§nextvalue(_loc3_,_loc4_);
                        _loc1_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc2_);
                        if(!_loc5_)
                        {
                           if(!_loc1_)
                           {
                              continue;
                           }
                           if(!(_loc6_ || Boolean(_loc1_)))
                           {
                              continue;
                           }
                        }
                        this._packContent.addItem(_loc1_);
                        continue;
                     }
                     if(!_loc5_)
                     {
                        if(_loc6_)
                        {
                           if(_loc6_)
                           {
                              §§push(0);
                              if(_loc6_)
                              {
                                 _loc3_ = §§pop();
                                 if(!_loc5_)
                                 {
                                    §§push(this._pack);
                                    if(!_loc5_)
                                    {
                                       _loc4_ = §§pop().goods;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc4_,_loc3_));
                                          if(!_loc5_)
                                          {
                                             if(§§pop())
                                             {
                                                _loc2_ = §§nextvalue(_loc3_,_loc4_);
                                                _loc1_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc2_);
                                                if(_loc6_)
                                                {
                                                   if(_loc1_)
                                                   {
                                                      if(!(_loc5_ && Boolean(_loc3_)))
                                                      {
                                                         this._packContent.addItem(_loc1_);
                                                      }
                                                   }
                                                }
                                                continue;
                                             }
                                             if(_loc6_ || Boolean(_loc1_))
                                             {
                                                if(_loc5_)
                                                {
                                                }
                                                addr287:
                                                if(!_loc5_)
                                                {
                                                   addr290:
                                                   §§push(0);
                                                }
                                             }
                                             if(_loc6_ || Boolean(_loc1_))
                                             {
                                                if(_loc6_)
                                                {
                                                }
                                                addr349:
                                                RewardLayerProxy.sortRewardList(this._packContent);
                                             }
                                             §§goto(addr287);
                                          }
                                          break;
                                       }
                                       loop2:
                                       while(true)
                                       {
                                          if(!§§pop())
                                          {
                                             if(!(_loc5_ && Boolean(_loc2_)))
                                             {
                                                §§goto(addr212);
                                             }
                                             addr279:
                                             if(!(_loc5_ && Boolean(_loc2_)))
                                             {
                                                §§goto(addr287);
                                             }
                                          }
                                          else
                                          {
                                             _loc2_ = §§nextvalue(_loc3_,_loc4_);
                                             _loc1_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc2_);
                                             if(!_loc5_)
                                             {
                                                addr196:
                                                if(_loc1_)
                                                {
                                                   if(_loc6_)
                                                   {
                                                   }
                                                }
                                                while(true)
                                                {
                                                   §§push(§§hasnext(_loc4_,_loc3_));
                                                   if(!(_loc6_ || Boolean(this)))
                                                   {
                                                      break loop0;
                                                   }
                                                   continue loop2;
                                                }
                                                addr196:
                                             }
                                             this._packContent.addItem(_loc1_);
                                             §§goto(addr196);
                                          }
                                       }
                                    }
                                    addr164:
                                    _loc4_ = §§pop().permissions;
                                    §§goto(addr196);
                                 }
                                 addr341:
                                 if(!(_loc5_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr349);
                                 }
                              }
                              addr291:
                              _loc3_ = §§pop();
                              if(_loc6_ || Boolean(_loc2_))
                              {
                                 addr301:
                                 _loc4_ = this._pack.assists;
                                 loop6:
                                 while(true)
                                 {
                                    §§push(§§hasnext(_loc4_,_loc3_));
                                    addr339:
                                    while(§§pop())
                                    {
                                       _loc2_ = §§nextvalue(_loc3_,_loc4_);
                                       _loc1_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc2_);
                                       if(_loc6_)
                                       {
                                          if(_loc1_)
                                          {
                                             if(!(_loc5_ && Boolean(_loc3_)))
                                             {
                                                this._packContent.addItem(_loc1_);
                                             }
                                          }
                                       }
                                       continue loop6;
                                    }
                                 }
                              }
                              §§goto(addr341);
                           }
                           §§push(0);
                           if(_loc6_)
                           {
                              addr226:
                              _loc3_ = §§pop();
                              if(!_loc5_)
                              {
                                 §§push(this._pack);
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    _loc4_ = §§pop().improvements;
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc4_,_loc3_));
                                       if(_loc6_)
                                       {
                                          break loop0;
                                       }
                                       §§goto(addr339);
                                    }
                                 }
                                 §§goto(addr301);
                              }
                              §§goto(addr287);
                           }
                           §§goto(addr291);
                        }
                        if(_loc6_)
                        {
                           §§push(0);
                           if(_loc6_)
                           {
                              _loc3_ = §§pop();
                              if(!_loc5_)
                              {
                                 §§push(this._pack);
                                 if(!(_loc5_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr164);
                                 }
                                 §§goto(addr301);
                              }
                              §§goto(addr287);
                           }
                           §§goto(addr226);
                        }
                        §§goto(addr290);
                     }
                     §§goto(addr341);
                  }
                  break;
               }
               do
               {
                  if(§§pop())
                  {
                     _loc2_ = §§nextvalue(_loc3_,_loc4_);
                     _loc1_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc2_);
                     if(!_loc5_)
                     {
                        if(!_loc1_)
                        {
                           continue;
                        }
                        if(_loc5_ && Boolean(_loc1_))
                        {
                           continue;
                        }
                     }
                     this._packContent.addItem(_loc1_);
                     continue;
                  }
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§goto(addr279);
                  }
                  §§goto(addr340);
               }
               while(§§push(§§hasnext(_loc4_,_loc3_)), _loc6_);
               
               §§goto(addr339);
            }
            return this._packContent;
         }
         this._packContent = new ArrayCollection();
         §§goto(addr46);
      }
      
      public function get purchaseLabel() : String
      {
         return LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.common.priceheader");
      }
   }
}

