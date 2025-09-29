package net.bigpoint.cityrama.model.cinema.vo
{
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.common.vo.StepMarkerVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.util.LocaUtils;
   
   public class CinemaRewardMiniLayerVo
   {
      private var _viewsLeft:uint;
      
      private var _maxViews:uint;
      
      private var _cinemaLocaleId:String;
      
      private var _paymentPack:ConfigPaymentPackDTO;
      
      public function CinemaRewardMiniLayerVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super();
         }
      }
      
      public function set viewsLeft(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._viewsLeft = param1;
         }
      }
      
      public function set maxViews(param1:uint) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._maxViews = param1;
         }
      }
      
      public function set cinemaLocaleId(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._cinemaLocaleId = param1;
         }
      }
      
      public function set paymentPack(param1:ConfigPaymentPackDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._paymentPack = param1;
         }
      }
      
      public function get flavourText() : String
      {
         return LocaUtils.getString("rcl.miniLayer.cinemaReward","rcl.miniLayer.cinemaReward.flavour",[this.rcAmount]);
      }
      
      public function get headerText() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(LocaUtils);
         §§push("rcl.playfielditems.name");
         §§push("rcl.playfielditems.name.");
         if(_loc1_ || _loc1_)
         {
            §§push(§§pop() + this._cinemaLocaleId);
            if(!_loc2_)
            {
               §§push(§§pop() + ".capital");
            }
         }
         return §§pop().getString(§§pop(),§§pop());
      }
      
      public function get layerText() : String
      {
         return LocaUtils.getString("rcl.booklayer.cinema","rcl.booklayer.cinema.postit.videoCount",[this._viewsLeft]);
      }
      
      public function get okButtonLabel() : String
      {
         return LocaUtils.getString("rcl.miniLayer.cinemaReward","rcl.miniLayer.cinemaReward.button.ok.capital");
      }
      
      public function get watchMoreButtonLabel() : String
      {
         return LocaUtils.getString("rcl.miniLayer.cinemaReward","rcl.miniLayer.cinemaReward.button.more.capital");
      }
      
      public function get watchMoreButtonTooltip() : String
      {
         return LocaUtils.getString("rcl.tooltips.cinema","rcl.tooltips.cinema.button.more");
      }
      
      public function get watchMoreButtonIncludeInLayout() : Boolean
      {
         return this._viewsLeft > 0;
      }
      
      public function get stepBarData() : StepMarkerVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:StepMarkerVo = new StepMarkerVo();
         if(_loc3_ || Boolean(this))
         {
            _loc1_.currentProgress = Math.max(this._maxViews - this._viewsLeft,0);
            if(!_loc4_)
            {
               _loc1_.hasLastInterval = false;
            }
         }
         var _loc2_:int = 1;
         while(_loc2_ <= this._maxViews)
         {
            _loc1_.stepInactiveStyles.push("cinemaInactive");
            if(_loc3_)
            {
               _loc1_.stepActiveStyles.push("active");
               if(_loc4_ && Boolean(_loc1_))
               {
               }
               break;
            }
            _loc1_.progressSteps.push(_loc2_);
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc2_++;
               if(!(_loc3_ || Boolean(_loc1_)))
               {
                  break;
               }
            }
         }
         return _loc1_;
      }
      
      public function get rcAmount() : uint
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._paymentPack);
            if(_loc1_)
            {
               §§push(§§pop());
               if(!_loc2_)
               {
                  §§push(§§pop());
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                           §§pop();
                           if(!_loc2_)
                           {
                              §§push(this._paymentPack);
                              if(!(_loc2_ && _loc1_))
                              {
                                 §§push(§§pop().resources);
                                 if(_loc1_)
                                 {
                                 }
                              }
                              §§goto(addr85);
                           }
                        }
                        §§goto(addr75);
                     }
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                  }
                  §§goto(addr75);
               }
               §§pop();
               if(_loc2_)
               {
               }
               §§goto(addr83);
            }
            addr71:
            addr75:
            if(§§pop())
            {
               if(_loc1_ || Boolean(this))
               {
                  addr83:
                  addr85:
                  return §§pop().resources[0].outputAmount;
                  §§push(this._paymentPack);
               }
            }
            return 0;
            §§push(Boolean(§§pop().resources[0]));
         }
         §§push(this._paymentPack);
         if(_loc1_)
         {
            §§goto(addr71);
         }
         §§goto(addr85);
      }
      
      public function get rewardData() : RewardItemComponentVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc1_:ConfigOutputDTO = null;
         var _loc2_:Object = null;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            addr110:
            §§push(this._paymentPack);
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(§§pop());
               if(_loc3_ || Boolean(_loc1_))
               {
                  §§push(§§pop());
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     if(§§pop())
                     {
                        if(_loc3_)
                        {
                           §§pop();
                           if(_loc3_)
                           {
                           }
                           addr94:
                           §§push(this._paymentPack);
                           if(_loc3_ || _loc3_)
                           {
                           }
                           addr117:
                           _loc1_ = §§pop().resources[0];
                           _loc2_ = new Object();
                           if(_loc3_)
                           {
                              _loc2_.type = RewardItemComponentVo.TYPE_SPECIAL_GOOD;
                              if(_loc3_ || _loc3_)
                              {
                                 _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                                 if(_loc4_)
                                 {
                                 }
                                 addr181:
                                 _loc2_.itemIcon = "rc_icon_medium";
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                    _loc2_.itemIconLib = "gui_resources_icons";
                                    if(_loc4_ && Boolean(_loc2_))
                                    {
                                    }
                                    §§goto(addr219);
                                 }
                                 _loc2_.price = _loc1_.outputAmount;
                                 if(_loc3_)
                                 {
                                    addr219:
                                    return new RewardItemComponentVo(_loc2_);
                                 }
                                 §§goto(addr223);
                              }
                              addr162:
                              if(_loc1_.resourceConfig.type != ServerResConst.RESOURCE_REALCURRENCY)
                              {
                                 return null;
                              }
                              if(_loc3_)
                              {
                                 _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_RC;
                                 if(!(_loc4_ && Boolean(_loc2_)))
                                 {
                                    §§goto(addr181);
                                 }
                              }
                              §§goto(addr181);
                           }
                           _loc2_.useNew = false;
                           if(!(_loc4_ && Boolean(_loc2_)))
                           {
                              _loc2_.cid = _loc1_.resourceConfig.id;
                              if(_loc3_)
                              {
                                 §§goto(addr162);
                              }
                           }
                           §§goto(addr181);
                        }
                        §§goto(addr114);
                     }
                  }
                  §§goto(addr78);
               }
               addr77:
               addr78:
               if(§§pop())
               {
                  if(!(_loc4_ && Boolean(_loc1_)))
                  {
                     addr86:
                     §§pop();
                     if(!(_loc4_ && _loc3_))
                     {
                        §§goto(addr94);
                     }
                     §§goto(addr115);
                  }
               }
               addr114:
               if(§§pop())
               {
                  addr115:
                  §§goto(addr117);
                  §§push(this._paymentPack);
               }
               addr223:
               return null;
               §§push(§§pop());
            }
            §§goto(addr114);
            §§push(Boolean(§§pop().resources[0]));
         }
         §§push(this._paymentPack);
         if(_loc3_ || Boolean(_loc2_))
         {
            §§push(§§pop().resources);
            if(_loc3_ || Boolean(_loc1_))
            {
               §§goto(addr77);
            }
            §§goto(addr86);
         }
         §§goto(addr110);
      }
   }
}

