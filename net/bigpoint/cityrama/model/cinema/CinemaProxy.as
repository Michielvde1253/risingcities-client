package net.bigpoint.cityrama.model.cinema
{
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.model.CityProxy;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaLayerVo;
   import net.bigpoint.cityrama.model.cinema.vo.CinemaRewardMiniLayerVo;
   import net.bigpoint.cityrama.model.externalInterface.ExternalInterfaceProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldObjectsProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.CinemaDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigCinemaDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.CinemaFieldObject;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CinemaProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "CinemaProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "CinemaProxy";
      }
      
      private var _cinemaRewardPaymentPack:ConfigPaymentPackDTO;
      
      private var _disabledByAID:Boolean;
      
      private var _inMaintenance:Boolean;
      
      private var _cP:GameConfigProxy;
      
      private var _ciP:CityProxy;
      
      private var _exIP:ExternalInterfaceProxy;
      
      private var _tP:TimerProxy;
      
      private var _pOP:PlayfieldObjectsProxy;
      
      public function CinemaProxy()
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super(NAME);
         }
         var _loc1_:FlashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         if(_loc3_)
         {
            if(_loc1_)
            {
               if(_loc2_)
               {
               }
            }
            §§goto(addr62);
         }
         this._disabledByAID = _loc1_.cinemaDisabled;
         if(!_loc2_)
         {
            this._inMaintenance = _loc1_.cinemaInMaintenance;
         }
         addr62:
         _loc1_ = null;
      }
      
      public function get cinemaLayerVo() : CinemaLayerVo
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:TimerBarComponentVo = null;
         var _loc1_:CinemaLayerVo = new CinemaLayerVo();
         if(!(_loc4_ && _loc3_))
         {
            _loc1_.maxViews = this.maxViews;
            if(!_loc4_)
            {
               _loc1_.realCurrencyRewardAmount = this.rewardRealCurrencyAmount;
               if(_loc4_)
               {
               }
               addr100:
               _loc2_ = new TimerBarComponentVo();
               if(!_loc4_)
               {
                  _loc2_.waitingForStart = false;
                  if(!(_loc4_ && Boolean(_loc2_)))
                  {
                     _loc2_.cycleLength = this.resetTimerCycleLength;
                     if(!(_loc4_ && Boolean(_loc1_)))
                     {
                        _loc2_.targetTime = this.currentCinemaDTO.resetTimeStamp;
                        if(_loc3_ || Boolean(_loc2_))
                        {
                           §§push(_loc2_);
                           §§push(_loc2_.targetTime);
                           if(_loc3_)
                           {
                              §§push(§§pop() - _loc2_.cycleLength);
                           }
                           §§pop().startTime = §§pop();
                           if(_loc4_ && Boolean(_loc1_))
                           {
                           }
                        }
                     }
                  }
                  _loc2_.currentTime = this.timerProxy.currentTimeStamp;
                  if(_loc4_ && _loc3_)
                  {
                  }
                  §§goto(addr177);
               }
               _loc1_.availabilityTimer = _loc2_;
               §§goto(addr177);
            }
            §§goto(addr45);
         }
         _loc1_.videosWatchedToday = this.videosWatchedToday;
         if(_loc3_)
         {
            addr45:
            if(_loc1_.videosLeftToday > 0)
            {
               if(!_loc4_)
               {
                  _loc1_.videoAvailableFromProvider = this.externalInterfaceProxy.cinemaVideoAvailable();
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               §§goto(addr100);
            }
            §§push(_loc1_.videoAvailable);
            if(!(_loc4_ && _loc3_))
            {
               §§push(!§§pop());
               if(_loc3_)
               {
               }
               addr86:
               §§pop();
               if(!(_loc4_ && Boolean(_loc1_)))
               {
                  §§goto(addr94);
               }
               §§goto(addr100);
            }
            if(§§pop())
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§goto(addr86);
               }
            }
            §§goto(addr94);
         }
         addr94:
         if(this.currentCinemaDTO.resetTimeStamp > 0)
         {
         }
         addr177:
         return _loc1_;
      }
      
      public function get cinemaRewardMiniLayerVo() : CinemaRewardMiniLayerVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:CinemaRewardMiniLayerVo = new CinemaRewardMiniLayerVo();
         if(!_loc2_)
         {
            _loc1_.maxViews = this.maxViews;
            if(_loc3_ || Boolean(_loc1_))
            {
               _loc1_.viewsLeft = Math.max(this.maxViews - this.currentCinemaDTO.viewsToday,0);
               if(_loc3_ || _loc3_)
               {
                  _loc1_.paymentPack = this.cinemaPaymentPack;
                  if(_loc3_ || _loc2_)
                  {
                  }
               }
               §§goto(addr79);
            }
         }
         _loc1_.cinemaLocaleId = this.cinemaPlayfieldItemConfig.localeId;
         addr79:
         return _loc1_;
      }
      
      public function get videosWatchedToday() : uint
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this.currentCinemaDTO);
            if(_loc2_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               return 0;
            }
            §§goto(addr42);
         }
         addr42:
         this.currentCinemaDTO;
         return §§pop().viewsToday;
      }
      
      public function get maxViews() : uint
      {
         return this.cinemaConfigDTO.maxViewsPerDay;
      }
      
      public function get disabledByAID() : Boolean
      {
         return this._disabledByAID;
      }
      
      public function get inMaintenance() : Boolean
      {
         return this._inMaintenance;
      }
      
      public function set inMaintenance(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._inMaintenance = param1;
            if(_loc3_ || _loc3_)
            {
               §§push(this.cinemaPlayfieldItem);
               if(!_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_)
                     {
                     }
                  }
                  §§goto(addr68);
               }
               addr51:
               §§pop().cinemaFieldObjectVo.inMaintenance = this.inMaintenance;
               if(!_loc2_)
               {
                  addr59:
                  this.cinemaPlayfieldItem.invalidateIconStateManager();
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr68);
            }
            sendNotification(ApplicationNotificationConstants.CINEMA_MAINTENANCE_CHANGED,this.inMaintenance);
            addr68:
            return;
         }
         §§push(this.cinemaPlayfieldItem);
         if(!_loc2_)
         {
            §§goto(addr51);
         }
         §§goto(addr59);
      }
      
      private function get resetTimerCycleLength() : Number
      {
         return this.cinemaConfigDTO.maxResetLifeTime;
      }
      
      private function get currentCinemaDTO() : CinemaDTO
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            addr59:
            §§push(this.cityProxy);
            if(!(_loc2_ && Boolean(this)))
            {
               §§push(§§pop().city);
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(§§pop().cinema);
                  if(_loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc1_)
                        {
                        }
                     }
                     return null;
                  }
                  §§goto(addr61);
               }
               addr60:
               addr61:
               return §§pop();
               §§push(§§pop().cinema);
            }
            §§goto(addr60);
            §§push(§§pop().city);
         }
         §§goto(addr59);
         §§push(this.cityProxy);
      }
      
      private function get cinemaConfigDTO() : ConfigCinemaDTO
      {
         return this.configProxy.config.configCinema;
      }
      
      private function get cinemaPlayfieldItemConfig() : ConfigPlayfieldItemDTO
      {
         return this.cinemaPlayfieldItem.cinemaFieldObjectVo.configPlayfieldItemVo;
      }
      
      private function get cinemaPlayfieldItem() : CinemaFieldObject
      {
         return this.playfieldObjectProxy.cinemaFieldObject;
      }
      
      private function get cinemaPaymentPack() : ConfigPaymentPackDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigPaymentPackDTO = null;
         if(_loc5_ || Boolean(this))
         {
            if(this._cinemaRewardPaymentPack)
            {
            }
            §§goto(addr78);
         }
         var _loc2_:int = 0;
         for each(_loc1_ in this.configProxy.config.paymentPacks)
         {
            if(!_loc4_)
            {
               if(_loc1_.type != ServerPaymentPackConst.CINEMA)
               {
                  continue;
               }
               if(_loc5_ || Boolean(_loc2_))
               {
                  this._cinemaRewardPaymentPack = _loc1_;
               }
            }
         }
         addr78:
         return this._cinemaRewardPaymentPack;
      }
      
      private function get rewardRealCurrencyAmount() : uint
      {
         return this.cinemaPaymentPack.resources[0].outputAmount;
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._cP);
            if(!(_loc1_ && _loc2_))
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr43:
               §§push(this._cP);
            }
            return §§pop();
         }
         this._cP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr43);
      }
      
      private function get cityProxy() : CityProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._ciP);
            if(!(_loc2_ && Boolean(this)))
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._ciP = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
                  }
               }
            }
            §§goto(addr44);
         }
         addr44:
         this._ciP;
         return §§pop();
      }
      
      private function get externalInterfaceProxy() : ExternalInterfaceProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._exIP);
            if(!_loc2_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._exIP = facade.retrieveProxy(ExternalInterfaceProxy.NAME) as ExternalInterfaceProxy;
                  }
               }
            }
            §§goto(addr39);
         }
         addr39:
         this._exIP;
         return §§pop();
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._tP);
            if(_loc2_ || _loc1_)
            {
               if(!§§pop())
               {
                  if(!(_loc1_ && _loc1_))
                  {
                     this._tP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
                  }
               }
            }
            §§goto(addr50);
         }
         addr50:
         this._tP;
         return §§pop();
      }
      
      private function get playfieldObjectProxy() : PlayfieldObjectsProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this._pOP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(_loc1_)
                  {
                  }
               }
               addr42:
               §§push(this._pOP);
            }
            return §§pop();
         }
         this._pOP = facade.retrieveProxy(PlayfieldObjectsProxy.NAME) as PlayfieldObjectsProxy;
         §§goto(addr42);
      }
   }
}

