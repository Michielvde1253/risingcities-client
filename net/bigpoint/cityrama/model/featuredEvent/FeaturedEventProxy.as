package net.bigpoint.cityrama.model.featuredEvent
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.LocalStorage.LocalStorageProxy;
   import net.bigpoint.cityrama.model.cityWheel.CityWheelProxy;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelRewardVo;
   import net.bigpoint.cityrama.model.cityWheel.vo.CityWheelTabVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.ServerEventTypeConst;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedEventSideMenuVo;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedMysteryBuildingVo;
   import net.bigpoint.cityrama.model.featuredEvent.vo.FeaturedRunningEventVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.miniLayer.vo.CityWheelRewardLayerVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.CityWheelRewardDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCityWheelBuffDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FeaturedEventProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FeaturedEventProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "FeaturedEventProxy";
      }
      
      private var _evP:EventProxy;
      
      private var _coP:GameConfigProxy;
      
      private var _stP:PlayerGoodsStockProxy;
      
      private var _tiP:TimerProxy;
      
      private var _resP:PlayerResourceProxy;
      
      private var _cWP:CityWheelProxy;
      
      private var _lSP:LocalStorageProxy;
      
      public function FeaturedEventProxy()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            super(NAME);
         }
      }
      
      public static function isMysteryBuilding(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc2_)
         {
            if(param1)
            {
               if(_loc2_)
               {
               }
               §§goto(addr50);
            }
            addr50:
            return §§pop();
            §§push(false);
         }
         §§push(param1.tags.indexOf(ServerTagConstants.MYSTERY) == -1);
         if(_loc2_ || _loc2_)
         {
            §§push(!§§pop());
            if(_loc2_)
            {
               return §§pop();
            }
         }
         §§goto(addr50);
      }
      
      private static function getCityWheelRewardLibName(param1:CityWheelRewardDTO) : String
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:* = 0;
         var _loc3_:* = 0;
         if(_loc6_)
         {
            if(!param1)
            {
            }
            §§goto(addr340);
         }
         var _loc4_:* = param1.type;
         if(!(_loc5_ && FeaturedEventProxy))
         {
            §§push(ServerOutputConstants.GOOD);
            if(_loc6_ || Boolean(_loc3_))
            {
               if(§§pop() === _loc4_)
               {
                  if(_loc6_ || FeaturedEventProxy)
                  {
                     §§push(0);
                     if(_loc5_ && Boolean(_loc3_))
                     {
                        addr261:
                     }
                  }
                  else
                  {
                     addr321:
                     §§push(4);
                     if(!_loc5_)
                     {
                        addr324:
                     }
                     else
                     {
                        addr332:
                     }
                  }
               }
               else
               {
                  §§push(ServerOutputConstants.IMPROVEMENT);
                  if(!_loc5_)
                  {
                     if(§§pop() === _loc4_)
                     {
                        if(!_loc5_)
                        {
                           §§push(1);
                           if(!_loc5_)
                           {
                              §§goto(addr261);
                           }
                           else
                           {
                              addr273:
                           }
                        }
                        else
                        {
                           §§goto(addr321);
                        }
                     }
                     else
                     {
                        §§push(ServerOutputConstants.RESOURCE);
                        if(_loc5_)
                        {
                        }
                        addr327:
                        if(§§pop() === _loc4_)
                        {
                           addr329:
                           §§push(5);
                           if(_loc6_)
                           {
                              §§goto(addr332);
                           }
                        }
                        else
                        {
                           §§push(6);
                        }
                     }
                  }
                  addr305:
                  if(§§pop() === _loc4_)
                  {
                     if(_loc6_ || Boolean(param1))
                     {
                        §§goto(addr321);
                     }
                  }
                  else
                  {
                     §§goto(addr327);
                     §§push(ServerOutputConstants.ASSIST);
                  }
                  §§goto(addr329);
               }
               §§goto(addr337);
            }
            if(§§pop() === _loc4_)
            {
               if(!_loc5_)
               {
                  §§push(2);
                  if(!_loc5_)
                  {
                     §§goto(addr273);
                  }
               }
            }
            else
            {
               §§push(ServerOutputConstants.PERMISSION);
               if(!_loc5_)
               {
                  if(§§pop() === _loc4_)
                  {
                     if(_loc5_ && Boolean(_loc2_))
                     {
                        §§goto(addr321);
                     }
                     §§goto(addr324);
                  }
                  else
                  {
                     §§push(ServerOutputConstants.TAG);
                     if(!(_loc5_ && FeaturedEventProxy))
                     {
                        §§goto(addr305);
                     }
                  }
               }
               §§goto(addr327);
            }
            §§goto(addr337);
         }
         §§push(3);
         if(!(_loc6_ || FeaturedEventProxy))
         {
            §§goto(addr324);
         }
         addr337:
         loop0:
         while(true)
         {
            switch(§§pop())
            {
               case 0:
                  §§push("gui_resources_icons");
                  if(_loc6_ || Boolean(param1))
                  {
                     return §§pop();
                  }
                  break;
               case 1:
                  §§push("gui_improvements_small");
                  if(_loc6_)
                  {
                     return §§pop();
                  }
                  addr122:
                  §§push(§§pop() + "_");
                  if(_loc6_ || Boolean(_loc2_))
                  {
                     break;
                  }
                  return §§pop();
                  break;
               case 2:
                  §§push("gui_resources_icons");
                  if(_loc6_ || FeaturedEventProxy)
                  {
                     return §§pop();
                  }
                  §§goto(addr122);
                  break;
               case 3:
                  §§push(Math.ceil(param1.playfieldItemConfig.gfxId / 5) * 5);
                  if(!_loc5_)
                  {
                     §§push(§§pop());
                     if(!(_loc6_ || FeaturedEventProxy))
                     {
                        continue;
                     }
                     _loc2_ = §§pop();
                     if(_loc6_)
                     {
                        §§push(_loc2_);
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           continue;
                        }
                        §§push(§§pop() - 4);
                     }
                     addr196:
                     if(param1.assistConfig.type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
                     {
                        if(_loc6_)
                        {
                           §§push("gui_popups_rentCollector");
                           if(!_loc5_)
                           {
                              §§goto(addr202);
                           }
                        }
                        §§goto(addr340);
                     }
                     else
                     {
                        addr210:
                     }
                     §§goto(addr340);
                  }
                  §§push(§§pop());
                  if(_loc5_)
                  {
                     continue;
                  }
                  _loc3_ = §§pop();
                  if(_loc6_)
                  {
                     §§push("gui_popups_architect_");
                     if(!(_loc5_ && FeaturedEventProxy))
                     {
                        §§push(_loc3_);
                        if(!_loc5_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc5_)
                           {
                           }
                           §§goto(addr122);
                        }
                        addr132:
                        §§push(§§pop() + §§pop());
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           break loop0;
                        }
                        §§goto(addr122);
                     }
                  }
                  §§goto(addr340);
               case 5:
                  §§push(Boolean(param1.assistConfig));
                  if(_loc6_ || Boolean(param1))
                  {
                     if(§§pop())
                     {
                        if(_loc6_ || Boolean(param1))
                        {
                        }
                     }
                     §§goto(addr196);
                  }
                  §§pop();
                  if(!(_loc5_ && FeaturedEventProxy))
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr210);
               case 4:
                  §§push("");
                  if(_loc6_)
                  {
                     break loop0;
                  }
                  addr202:
                  return §§pop();
                  break;
               default:
                  addr340:
                  return "";
            }
            §§goto(addr132);
         }
         return §§pop();
      }
      
      public function get mysteryBuildingRunning() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         §§push(this.mysteryBuildingRunningEventVo == null);
         if(_loc1_ || _loc1_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get cityWheelRunning() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.cityWheelProxy);
            if(!_loc2_)
            {
               §§goto(addr97);
            }
            §§push(§§pop().rewardsReadyToCollect);
            if(_loc1_)
            {
               §§push(§§pop());
               if(!(_loc2_ && Boolean(this)))
               {
                  if(!§§pop())
                  {
                     if(!_loc2_)
                     {
                        §§pop();
                        if(_loc2_ && Boolean(this))
                        {
                        }
                        §§goto(addr97);
                     }
                     addr88:
                     §§push(!§§pop());
                     if(_loc1_ || _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr110);
            }
            return §§pop();
         }
         §§push(this.getCurrentRunningEventByType(ServerEventTypeConst.WHEEL));
         if(!(_loc2_ && _loc1_))
         {
            §§push(null);
            if(_loc1_)
            {
               §§push(§§pop() == §§pop());
               if(!(_loc2_ && _loc2_))
               {
                  §§goto(addr88);
               }
               §§goto(addr110);
            }
         }
         §§goto(addr97);
         if(_loc1_ || _loc2_)
         {
            addr110:
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function get featuredEventSideMenuVo() : FeaturedEventSideMenuVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:Vector.<FeaturedRunningEventVo> = null;
         var _loc1_:FeaturedEventSideMenuVo = new FeaturedEventSideMenuVo();
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            if(this.cityWheelProxy)
            {
               if(_loc4_)
               {
               }
               §§goto(addr54);
            }
            §§goto(addr39);
         }
         _loc1_.wheelRewardsWaiting = this.cityWheelProxy.rewardsReadyToCollect;
         if(!_loc4_)
         {
            addr39:
            if(_loc1_.wheelRewardsWaiting)
            {
               if(_loc3_)
               {
                  return _loc1_;
               }
               §§goto(addr54);
            }
            else
            {
               addr48:
               if(this.eventProxy.listOfRunningGlobalEvents.length > 0)
               {
                  addr54:
                  _loc2_ = new Vector.<FeaturedRunningEventVo>();
                  if(!(_loc4_ && _loc3_))
                  {
                     if(this.mysteryBuildingRunningEventVo)
                     {
                        if(_loc3_ || Boolean(_loc1_))
                        {
                           _loc2_.push(this.mysteryBuildingRunningEventVo);
                           if(_loc4_ && _loc3_)
                           {
                           }
                        }
                        §§goto(addr166);
                     }
                     if(this.cityWheelRunningEventVo)
                     {
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           _loc2_.push(this.cityWheelRunningEventVo);
                           if(_loc3_ || Boolean(_loc1_))
                           {
                           }
                        }
                        §§goto(addr166);
                     }
                     _loc1_.featuredEvents = _loc2_;
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        if(_loc2_.length)
                        {
                           if(!(_loc4_ && Boolean(this)))
                           {
                              if(this.localStorageProxy.userdata.seenFeaturedEvents.indexOf(_loc1_.currentRunningEventType + _loc1_.timerVo.startTime) == -1)
                              {
                                 if(_loc3_ || Boolean(_loc1_))
                                 {
                                 }
                              }
                           }
                        }
                     }
                     §§goto(addr166);
                  }
                  _loc1_.showNew = true;
                  §§goto(addr166);
               }
            }
            addr166:
            return _loc1_;
         }
         §§goto(addr48);
      }
      
      public function get cityWheelDrawnRewards() : ArrayCollection
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:ArrayCollection = null;
         var _loc2_:ConfigCityWheelBuffDTO = null;
         var _loc3_:ConfigCityWheelBuffDTO = null;
         var _loc4_:CityWheelRewardDTO = null;
         if(_loc7_)
         {
            §§push(this.cityWheelProxy);
            if(_loc7_ || Boolean(_loc1_))
            {
               §§goto(addr130);
            }
            if(!§§pop().rewardsReadyToCollect)
            {
            }
            §§goto(addr130);
         }
         _loc1_ = new ArrayCollection();
         _loc2_ = this.cityWheelProxy.drawnBuff;
         if(_loc7_)
         {
            if(_loc2_ != null)
            {
               if(_loc7_)
               {
                  if(_loc2_.isMultiplier)
                  {
                  }
               }
            }
            addr77:
            for each(_loc4_ in this.cityWheelProxy.drawnRewards)
            {
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  _loc1_.addItem(RewardLayerProxy.getRewardVoByOutputDTO(_loc4_,RewardItemComponentVo.SIZE_SMALL,false,_loc3_));
               }
               _loc3_ = null;
            }
            if(_loc7_ || Boolean(_loc2_))
            {
               return _loc1_;
            }
            addr130:
            if(§§pop())
            {
               if(_loc7_ || Boolean(_loc3_))
               {
                  §§push(this.cityWheelProxy);
               }
            }
            return null;
         }
         _loc3_ = _loc2_;
         §§goto(addr77);
      }
      
      public function get cityWheelRewardLayerVo() : CityWheelRewardLayerVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:CityWheelRewardLayerVo = null;
         var _loc3_:Vector.<DropInfoVo> = null;
         var _loc4_:DropInfoVo = null;
         var _loc5_:CityWheelRewardDTO = null;
         var _loc1_:ArrayCollection = this.cityWheelDrawnRewards;
         if(_loc8_)
         {
            if(!_loc1_)
            {
            }
            §§goto(addr112);
         }
         _loc2_ = new CityWheelRewardLayerVo();
         _loc3_ = new Vector.<DropInfoVo>();
         if(_loc8_ || Boolean(_loc3_))
         {
            _loc2_.drawnRewards = this.cityWheelDrawnRewards;
         }
         for each(_loc5_ in this.cityWheelProxy.drawnRewards)
         {
            _loc4_ = RewardLayerProxy.generateDropInfo(_loc5_);
            if(_loc4_)
            {
               if(_loc8_)
               {
                  _loc3_.push(_loc4_);
               }
            }
         }
         if(!(_loc9_ && Boolean(_loc3_)))
         {
            _loc2_.rewardDrops = _loc3_;
            if(!_loc9_)
            {
               return _loc2_;
            }
         }
         addr112:
         return null;
      }
      
      public function get cityWheelTabVo() : CityWheelTabVo
      {
         var _loc13_:Boolean = true;
         var _loc14_:Boolean = false;
         var _loc1_:CityWheelTabVo = null;
         var _loc2_:CityWheelRewardVo = null;
         var _loc3_:Vector.<CityWheelRewardVo> = null;
         var _loc4_:CityWheelRewardDTO = null;
         var _loc5_:Vector.<ConfigCityWheelBuffDTO> = null;
         var _loc6_:ConfigCityWheelBuffDTO = null;
         var _loc7_:Vector.<GoodObjectVo> = null;
         var _loc8_:Vector.<GoodObjectVo> = null;
         var _loc9_:ConfigEventDTO = null;
         var _loc10_:TimerBarComponentVo = null;
         if(!(_loc14_ && Boolean(this)))
         {
            §§push(this.cityWheelProxy);
            if(_loc13_ || Boolean(_loc2_))
            {
               if(§§pop())
               {
                  if(!_loc14_)
                  {
                     §§push(this.cityWheelProxy);
                     if(_loc13_)
                     {
                     }
                     §§goto(addr84);
                  }
                  return null;
               }
               return null;
            }
            §§push(§§pop().possibleRewards == null);
            if(!_loc14_)
            {
               if(!§§pop())
               {
                  if(_loc13_)
                  {
                  }
               }
               addr84:
               addr80:
               if(§§pop().possibleRewards.length == 0)
               {
                  if(_loc13_ || Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr94);
            }
            §§pop();
            if(_loc14_)
            {
            }
            addr94:
            _loc1_ = new CityWheelTabVo();
            _loc3_ = new Vector.<CityWheelRewardVo>();
            for each(_loc4_ in this.cityWheelProxy.possibleRewards)
            {
               _loc2_ = new CityWheelRewardVo();
               if(!_loc14_)
               {
                  _loc2_.rewardDTO = _loc4_;
                  if(_loc14_)
                  {
                     continue;
                  }
               }
               _loc2_.iconName = this.getCityWheelRewardIconName(_loc4_);
               if(!_loc14_)
               {
                  _loc2_.libName = getCityWheelRewardLibName(_loc4_);
                  if(!(_loc13_ || Boolean(_loc3_)))
                  {
                     continue;
                  }
               }
               _loc3_.push(_loc2_);
            }
            if(_loc13_ || Boolean(_loc2_))
            {
               _loc1_.lottery = _loc3_;
            }
            _loc5_ = new Vector.<ConfigCityWheelBuffDTO>();
            if(!_loc14_)
            {
               var _loc11_:int = 0;
               if(_loc13_)
               {
                  for each(_loc6_ in this.configProxy.config.configCityWheelDTO.wheelBuffs)
                  {
                     if(!(_loc14_ && Boolean(_loc3_)))
                     {
                        _loc5_.push(_loc6_);
                     }
                  }
               }
               if(_loc13_ || Boolean(_loc1_))
               {
               }
               §§goto(addr222);
            }
            _loc1_.buffs = _loc5_;
            addr222:
            _loc7_ = this.goodStockProxy.getAllGoodsByTag(ServerTagConstants.CLIENT_WHEEL_SPIN_TOKEN);
            if(_loc7_.length > 0)
            {
               if(_loc13_ || Boolean(_loc3_))
               {
                  _loc1_.numSpinTokens = _loc7_[0].playerStock;
               }
            }
            _loc8_ = this.goodStockProxy.getAllGoodsByTag(ServerTagConstants.CLIENT_WHEEL_BUFF_TOKEN);
            if(_loc8_.length > 0)
            {
               if(!_loc14_)
               {
                  _loc1_.numBuffTokens = _loc8_[0].playerStock;
               }
            }
            _loc9_ = this.getCurrentRunningEventByType(ServerEventTypeConst.WHEEL);
            if(_loc9_)
            {
               if(!(_loc14_ && Boolean(_loc2_)))
               {
                  _loc10_ = new TimerBarComponentVo();
                  _loc10_.cycleLength = _loc9_.totalAvailabilityTime;
                  if(!(_loc14_ && Boolean(_loc2_)))
                  {
                     _loc10_.startTime = _loc9_.availabilityTimeStart;
                     if(!_loc14_)
                     {
                        §§push(_loc10_);
                        §§push(_loc10_.startTime);
                        if(_loc13_ || Boolean(this))
                        {
                           §§push(§§pop() + _loc10_.cycleLength);
                        }
                        §§pop().targetTime = §§pop();
                        if(_loc14_)
                        {
                        }
                     }
                     _loc10_.currentTime = this.timerProxy.currentTimeStamp;
                     if(_loc14_)
                     {
                     }
                  }
                  _loc1_.availabilityTimer = _loc10_;
               }
            }
            return _loc1_;
         }
         §§goto(addr80);
         §§push(this.cityWheelProxy);
      }
      
      public function get featuredMysteryBuildingVo() : FeaturedMysteryBuildingVo
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc2_:FeaturedMysteryBuildingVo = null;
         var _loc3_:ConfigEventDTO = null;
         var _loc4_:Vector.<ConfigPlayfieldItemDTO> = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:TimerBarComponentVo = null;
         var _loc1_:ConfigPlayfieldItemDTO = this.featuredPlayfieldItem;
         if(_loc10_)
         {
            if(_loc1_)
            {
               if(!(_loc9_ && Boolean(this)))
               {
                  if(isMysteryBuilding(_loc1_))
                  {
                  }
               }
            }
            §§goto(addr226);
         }
         _loc2_ = new FeaturedMysteryBuildingVo();
         _loc3_ = this.getCurrentRunningEventByType(ServerEventTypeConst.PERMISSION);
         if(_loc10_)
         {
            _loc2_.mysteryConfigPlayfieldItem = _loc1_;
            if(!(_loc9_ && Boolean(_loc1_)))
            {
               if(_loc3_)
               {
                  if(!_loc9_)
                  {
                     if(_loc2_.mysteryConfigPlayfieldItem.unlockLevel <= this.resourceProxy.userLevel)
                     {
                        if(!(_loc9_ && Boolean(_loc1_)))
                        {
                           _loc2_.permissionAmount = this.goodStockProxy.getPermissionAmountByConfigId(_loc2_.mysteryConfigPlayfieldItem.permissionConfigId);
                           if(_loc9_)
                           {
                           }
                        }
                        §§goto(addr110);
                     }
                  }
               }
               addr226:
               return null;
            }
         }
         _loc2_.rcStock = this.resourceProxy.realCurrency;
         addr110:
         _loc4_ = new Vector.<ConfigPlayfieldItemDTO>();
         for each(_loc5_ in _loc1_.mysteryOutputPossiblities)
         {
            if(_loc5_.playfieldItemConfig)
            {
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  _loc4_.push(_loc5_.playfieldItemConfig);
               }
            }
         }
         if(_loc10_)
         {
            _loc2_.possibleOutcome = _loc4_;
         }
         _loc6_ = new TimerBarComponentVo();
         _loc6_.cycleLength = _loc3_.totalAvailabilityTime;
         if(!_loc9_)
         {
            _loc6_.startTime = _loc3_.availabilityTimeStart;
            if(_loc10_)
            {
               §§push(_loc6_);
               §§push(_loc6_.startTime);
               if(!(_loc9_ && Boolean(this)))
               {
                  §§push(§§pop() + _loc6_.cycleLength);
               }
               §§pop().targetTime = §§pop();
               if(_loc10_)
               {
                  _loc6_.currentTime = this.timerProxy.currentTimeStamp;
                  if(_loc9_ && Boolean(_loc1_))
                  {
                  }
                  addr213:
                  if(_loc6_.targetTime > _loc6_.currentTime)
                  {
                     return _loc2_;
                  }
                  if(_loc10_)
                  {
                  }
               }
            }
            _loc2_.availabilityTimer = _loc6_;
            if(_loc10_ || Boolean(_loc3_))
            {
               §§goto(addr213);
            }
         }
         return null;
      }
      
      private function get mysteryBuildingRunningEventVo() : FeaturedRunningEventVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc1_:FeaturedRunningEventVo = null;
         var _loc2_:ConfigEventDTO = null;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            §§push(this.featuredPlayfieldItem);
            if(_loc4_)
            {
               §§goto(addr121);
            }
            if(§§pop().unlockLevel <= this.resourceProxy.userLevel)
            {
               _loc1_ = new FeaturedRunningEventVo();
               addr48:
               if(!(_loc3_ && Boolean(this)))
               {
                  _loc1_.type = FeaturedRunningEventVo.FEATURED_MYSTERY;
               }
               _loc2_ = this.getCurrentRunningEventByType(ServerEventTypeConst.PERMISSION);
               if(_loc4_ || Boolean(_loc2_))
               {
                  if(_loc2_)
                  {
                     if(!_loc3_)
                     {
                        _loc1_.timerVo = this.getFeaturedEventTimerVo(_loc2_);
                        if(_loc3_)
                        {
                        }
                     }
                     if(_loc1_.timerVo.targetTime > _loc1_.timerVo.currentTime)
                     {
                        return _loc1_;
                     }
                     if(!(_loc3_ && Boolean(this)))
                     {
                        return null;
                     }
                  }
               }
            }
            §§goto(addr121);
         }
         if(isMysteryBuilding(this.featuredPlayfieldItem))
         {
            if(_loc4_)
            {
               §§goto(addr41);
            }
            §§goto(addr48);
         }
         addr121:
         if(§§pop())
         {
            if(_loc3_)
            {
            }
            addr41:
            §§push(this.featuredPlayfieldItem);
         }
         return null;
      }
      
      private function get cityWheelRunningEventVo() : FeaturedRunningEventVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:FeaturedRunningEventVo = null;
         var _loc1_:ConfigEventDTO = this.getCurrentRunningEventByType(ServerEventTypeConst.WHEEL);
         if(!_loc3_)
         {
            §§push(Boolean(_loc1_));
            if(!(_loc3_ && Boolean(_loc2_)))
            {
               §§goto(addr70);
            }
            §§pop();
            if(_loc4_ || Boolean(this))
            {
               §§push(FeatureProxy(facade.retrieveProxy(FeatureProxy.NAME)).isFeatureEnabled(ServerFeatureConstants.CITYWHEEL));
               if(!_loc3_)
               {
                  §§goto(addr69);
               }
               §§goto(addr70);
            }
         }
         _loc2_ = new FeaturedRunningEventVo();
         if(_loc4_ || Boolean(this))
         {
            _loc2_.type = FeaturedRunningEventVo.FEATURED_WHEEL;
            if(!_loc3_)
            {
               _loc2_.timerVo = this.getFeaturedEventTimerVo(_loc1_);
               if(!_loc4_)
               {
                  addr70:
                  if(§§pop())
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                     addr69:
                     §§push(§§pop());
                  }
                  if(!§§pop())
                  {
                  }
                  return null;
               }
            }
         }
         return _loc2_;
      }
      
      private function getFeaturedEventTimerVo(param1:ConfigEventDTO) : TimerBarComponentVo
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:TimerBarComponentVo = null;
         if(_loc4_ || Boolean(_loc2_))
         {
            if(!param1)
            {
            }
            §§goto(addr98);
         }
         _loc2_ = new TimerBarComponentVo();
         if(!(_loc3_ && Boolean(this)))
         {
            _loc2_.cycleLength = param1.totalAvailabilityTime;
            if(_loc3_)
            {
            }
            §§goto(addr56);
         }
         _loc2_.startTime = param1.availabilityTimeStart;
         if(!_loc3_)
         {
            addr56:
            §§push(_loc2_);
            §§push(_loc2_.startTime);
            if(_loc4_ || Boolean(param1))
            {
               §§push(§§pop() + _loc2_.cycleLength);
            }
            §§pop().targetTime = §§pop();
            if(_loc4_ || Boolean(_loc2_))
            {
               _loc2_.currentTime = this.timerProxy.currentTimeStamp;
               if(!(_loc4_ || _loc3_))
               {
                  §§goto(addr98);
               }
            }
            return _loc2_;
         }
         addr98:
         return null;
      }
      
      public function get featuredPlayfieldItem() : ConfigPlayfieldItemDTO
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:ConfigPlayfieldItemPermissionDTO = null;
         var _loc2_:ConfigEventDTO = null;
         var _loc3_:ConfigPlayfieldItemPermissionDTO = null;
         if(!_loc7_)
         {
            if(this.eventProxy.listOfRunningGlobalEvents.length > 0)
            {
            }
            §§goto(addr112);
         }
         _loc2_ = this.getCurrentRunningEventByType(ServerEventTypeConst.PERMISSION);
         if(!_loc7_)
         {
            if(!_loc2_)
            {
            }
            §§goto(addr112);
         }
         for each(_loc3_ in this.configProxy.config.permissions)
         {
            if(_loc6_ || Boolean(_loc1_))
            {
               if(_loc3_.eventIdList.length > 0)
               {
                  if(_loc7_)
                  {
                  }
                  addr90:
                  _loc1_ = _loc3_;
                  break;
               }
               continue;
            }
            if(_loc3_.eventIdList.indexOf(_loc2_.id) == -1)
            {
               continue;
            }
            §§goto(addr90);
         }
         if(_loc6_)
         {
            if(_loc1_)
            {
               if(_loc6_)
               {
                  return this.configProxy.getConfigPlayfieldItemsByPermissionId(_loc1_.id)[0];
               }
            }
         }
         addr112:
         return null;
      }
      
      private function getCurrentRunningEventByType(param1:String) : ConfigEventDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigEventDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = this.eventProxy.listOfRunningGlobalEvents;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!_loc6_)
               {
                  break;
               }
               if(_loc2_.eventType == param1)
               {
                  if(!_loc5_)
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc2_;
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._coP);
            if(!_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_ && _loc1_)
                  {
                  }
               }
               addr48:
               §§push(this._coP);
            }
            return §§pop();
         }
         this._coP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr48);
      }
      
      private function get eventProxy() : EventProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._evP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._evP);
            }
            return §§pop();
         }
         this._evP = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         §§goto(addr43);
      }
      
      private function get goodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._stP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._stP = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._stP;
         return §§pop();
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this._tiP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(!(_loc2_ && _loc2_))
                  {
                     this._tiP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._tiP;
         return §§pop();
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._resP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr38:
               §§push(this._resP);
            }
            return §§pop();
         }
         this._resP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr38);
      }
      
      private function get cityWheelProxy() : CityWheelProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._cWP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                     this._cWP = facade.retrieveProxy(CityWheelProxy.NAME) as CityWheelProxy;
                  }
               }
            }
            §§goto(addr39);
         }
         addr39:
         this._cWP;
         return §§pop();
      }
      
      private function get localStorageProxy() : LocalStorageProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this._lSP);
            if(!(_loc2_ && _loc1_))
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._lSP = facade.retrieveProxy(LocalStorageProxy.NAME) as LocalStorageProxy;
                  }
               }
            }
            §§goto(addr49);
         }
         addr49:
         this._lSP;
         return §§pop();
      }
      
      private function getCityWheelRewardIconName(param1:CityWheelRewardDTO) : String
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || Boolean(param1))
         {
            if(!param1)
            {
            }
            §§goto(addr412);
         }
         var _loc2_:* = param1.type;
         if(!(_loc4_ && _loc3_))
         {
            §§push(ServerOutputConstants.GOOD);
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               if(§§pop() === _loc2_)
               {
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(0);
                     if(_loc4_ && Boolean(param1))
                     {
                        addr346:
                     }
                  }
                  addr410:
                  switch(§§pop())
                  {
                     case 0:
                        §§push("ressource_");
                        if(_loc3_)
                        {
                           §§push(§§pop() + param1.goodConfig.gfxId);
                           if(_loc4_)
                           {
                              §§goto(addr207);
                           }
                        }
                        §§push("_medium");
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(§§pop() + §§pop());
                           if(!(_loc4_ && _loc3_))
                           {
                              return §§pop();
                           }
                           §§goto(addr101);
                        }
                        else
                        {
                           addr246:
                           §§push(§§pop() + §§pop());
                           if(!(_loc3_ || Boolean(this)))
                           {
                              break;
                           }
                           §§goto(addr254);
                        }
                        break;
                     case 1:
                        §§push("improvement_small_");
                        if(_loc3_)
                        {
                           §§push(§§pop() + param1.improvementConfig.gfxId);
                           if(_loc3_)
                           {
                              return §§pop();
                           }
                           §§goto(addr167);
                        }
                        else
                        {
                           §§goto(addr101);
                        }
                        break;
                     case 2:
                        §§push(this.configProxy);
                        if(!(_loc4_ && _loc3_))
                        {
                           §§push(§§pop().config);
                           if(_loc3_)
                           {
                              if(§§pop().resourceStrings[param1.resourceConfig.id] == ServerResConst.RESOURCE_VIRTUALCURRENCY)
                              {
                                 if(!_loc4_)
                                 {
                                    §§push("vc_icon_medium");
                                    if(!(_loc4_ && Boolean(param1)))
                                    {
                                       addr101:
                                       return §§pop();
                                    }
                                 }
                                 else
                                 {
                                    addr147:
                                    §§push(this.configProxy);
                                    if(!_loc4_)
                                    {
                                       §§push(§§pop().config);
                                       if(!_loc4_)
                                       {
                                          if(§§pop().resourceStrings[param1.resourceConfig.id] == ServerResConst.RESOURCE_PRODUCTIONPOINTS)
                                          {
                                             if(_loc3_)
                                             {
                                                §§push("pp_icon_medium");
                                                if(_loc3_)
                                                {
                                                   §§goto(addr167);
                                                }
                                                else
                                                {
                                                   §§goto(addr239);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(this.configProxy);
                                             if(_loc3_ || Boolean(param1))
                                             {
                                             }
                                             addr212:
                                             §§push(§§pop().config);
                                          }
                                          §§goto(addr412);
                                       }
                                       addr213:
                                       if(§§pop().resourceStrings[param1.resourceConfig.id] == ServerResConst.RESOURCE_EXPERIENCE)
                                       {
                                          if(!_loc4_)
                                          {
                                             §§push("xp_icon_medium");
                                             if(!_loc4_)
                                             {
                                                return §§pop();
                                             }
                                             addr239:
                                             §§push(§§pop() + param1.playfieldItemConfig.gfxId);
                                             if(!_loc4_)
                                             {
                                                §§goto(addr246);
                                                §§push("_small");
                                             }
                                             §§goto(addr254);
                                          }
                                       }
                                       §§goto(addr412);
                                    }
                                 }
                                 §§goto(addr207);
                              }
                              else
                              {
                                 §§push(this.configProxy);
                                 if(!(_loc4_ && Boolean(param1)))
                                 {
                                    §§push(§§pop().config);
                                    if(_loc3_ || Boolean(param1))
                                    {
                                       if(§§pop().resourceStrings[param1.resourceConfig.id] == ServerResConst.RESOURCE_REALCURRENCY)
                                       {
                                          if(_loc3_)
                                          {
                                             §§push("rc_icon_medium");
                                             if(_loc3_ || Boolean(param1))
                                             {
                                                return §§pop();
                                             }
                                             addr167:
                                             return §§pop();
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr147);
                                       }
                                       §§goto(addr412);
                                    }
                                    §§goto(addr213);
                                 }
                              }
                           }
                           §§goto(addr187);
                        }
                        §§push(§§pop().config);
                        if(!_loc4_)
                        {
                           addr187:
                           if(§§pop().resourceStrings[param1.resourceConfig.id] == ServerResConst.RESOURCE_EDUCATIONPOINTS)
                           {
                              if(_loc3_)
                              {
                                 §§push("ep_icon_medium");
                                 if(!_loc4_)
                                 {
                                    addr207:
                                    return §§pop();
                                 }
                                 addr254:
                                 return §§pop();
                              }
                           }
                           else
                           {
                              §§goto(addr212);
                              §§push(this.configProxy);
                           }
                           §§goto(addr412);
                        }
                        §§goto(addr213);
                     case 4:
                        if(param1.assistConfig.type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
                        {
                           if(_loc3_)
                           {
                              §§push("rentCollector_small_");
                              if(!(_loc4_ && _loc3_))
                              {
                                 break;
                              }
                              §§goto(addr278);
                           }
                        }
                        §§goto(addr412);
                     default:
                        addr412:
                        throw new RamaCityError("This type of reward was not expected!! Please tell gamedesign to check the editor");
                     case 3:
                        §§push("FieldItem_");
                        if(!_loc4_)
                        {
                           §§goto(addr239);
                        }
                  }
                  addr278:
                  return §§pop();
                  §§push(§§pop() + param1.assistConfig.gfxId);
               }
               else
               {
                  §§push(ServerOutputConstants.IMPROVEMENT);
                  if(_loc4_ && _loc3_)
                  {
                  }
                  addr351:
                  if(§§pop() === _loc2_)
                  {
                     if(_loc4_ && Boolean(this))
                     {
                     }
                  }
                  else
                  {
                     §§push(ServerOutputConstants.PERMISSION);
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        addr373:
                        if(§§pop() === _loc2_)
                        {
                           if(!(_loc4_ && Boolean(param1)))
                           {
                              addr382:
                              §§push(3);
                              if(_loc3_)
                              {
                              }
                           }
                           §§goto(addr410);
                        }
                        else
                        {
                           §§push(ServerOutputConstants.ASSIST);
                        }
                     }
                     if(§§pop() !== _loc2_)
                     {
                        §§push(5);
                     }
                  }
                  §§goto(addr410);
               }
               §§push(4);
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  addr405:
               }
               §§goto(addr410);
            }
            if(§§pop() === _loc2_)
            {
               if(!_loc4_)
               {
                  §§push(1);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr346);
                  }
               }
               else
               {
                  §§goto(addr382);
               }
            }
            else
            {
               §§push(ServerOutputConstants.RESOURCE);
               if(_loc3_)
               {
                  §§goto(addr351);
               }
               §§goto(addr373);
            }
            §§goto(addr410);
         }
         §§push(2);
         if(!_loc3_)
         {
            §§goto(addr405);
         }
         §§goto(addr410);
      }
   }
}

