package net.bigpoint.cityrama.model.assistants
{
   import flash.errors.IllegalOperationError;
   import mx.collections.ArrayCollection;
   import mx.utils.StringUtil;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.FormulaProxy;
   import net.bigpoint.cityrama.model.assistants.vo.AssistVo;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolOptionVo;
   import net.bigpoint.cityrama.model.assistants.vo.PatrolViewVo;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorActivatedVo;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorSideMenuVo;
   import net.bigpoint.cityrama.model.assistants.vo.RentCollectorVo;
   import net.bigpoint.cityrama.model.cityTreasury.CityTreasuryProxy;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.ExternalPaymentPackInfoVo;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigAssistDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.view.common.components.vo.TimerBarComponentVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class AssistViewProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "AssistViewProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!(_loc2_ && _loc1_))
      {
         NAME = "AssistViewProxy";
      }
      
      private var _assistProxy:CityAssistProxy;
      
      private var _timerProxy:TimerProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      private var _cTP:CityTreasuryProxy;
      
      public function AssistViewProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!_loc4_)
         {
            super(param1,param2);
         }
      }
      
      private static function sortByRuntime(param1:RentCollectorVo, param2:RentCollectorVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.runtime);
            if(_loc3_)
            {
               §§push(param2.runtime);
               if(!(_loc4_ && _loc3_))
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(1);
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                        §§goto(addr61);
                     }
                  }
                  else
                  {
                     §§push(param1.runtime);
                  }
               }
               addr55:
               if(§§pop() < §§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(-1);
                     if(!_loc4_)
                     {
                        addr61:
                        return §§pop();
                     }
                  }
                  §§goto(addr63);
               }
            }
            §§goto(addr55);
            §§push(param2.runtime);
         }
         addr63:
         0;
         return §§pop();
      }
      
      private static function toFixedSeconds(param1:Number) : Number
      {
         return Math.round(param1 / 1000);
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            super.onRegister();
            if(_loc2_)
            {
            }
            §§goto(addr64);
         }
         this._assistProxy = facade.retrieveProxy(CityAssistProxy.NAME) as CityAssistProxy;
         if(_loc2_ || _loc1_)
         {
            this._timerProxy = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr64);
            }
         }
         addr64:
         this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
      }
      
      public function get rentCollectorSideMenuVo() : RentCollectorSideMenuVo
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:AssistVo = null;
         var _loc3_:TimerBarComponentVo = null;
         var _loc1_:RentCollectorSideMenuVo = new RentCollectorSideMenuVo();
         if(!_loc4_)
         {
            _loc1_.saleActive = this.rentCollectorSaleActive;
            if(_loc4_ && Boolean(_loc1_))
            {
            }
            addr68:
            _loc2_ = this._assistProxy.getRunningAssistByType(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
            _loc3_ = new TimerBarComponentVo();
            addr64:
            addr66:
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               §§push(_loc3_);
               §§push(_loc2_.endTime);
               if(_loc5_)
               {
                  §§push(§§pop() - _loc2_.initTime);
               }
               §§pop().cycleLength = §§pop();
               if(!_loc4_)
               {
                  _loc3_.startTime = _loc2_.initTime;
                  if(_loc4_)
                  {
                  }
                  addr129:
                  _loc1_.timerVo = _loc3_;
               }
               §§goto(addr132);
            }
            _loc3_.targetTime = _loc2_.endTime;
            if(_loc5_ || Boolean(_loc2_))
            {
               _loc3_.currentTime = this._timerProxy.currentTimeStamp;
               if(_loc4_ && Boolean(_loc2_))
               {
               }
               §§goto(addr132);
            }
            §§goto(addr129);
         }
         §§push(this._assistProxy);
         if(!(_loc4_ && Boolean(this)))
         {
            §§push(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
            if(_loc5_ || Boolean(_loc2_))
            {
               if(§§pop().isAssistActive(§§pop()))
               {
                  §§goto(addr64);
               }
               addr132:
               return _loc1_;
            }
            §§goto(addr68);
         }
         §§goto(addr66);
      }
      
      public function get rentCollectorOffers() : ArrayCollection
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc2_:RentCollectorVo = null;
         var _loc3_:Vector.<ConfigPaymentPackDTO> = null;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc5_:ConfigPaymentPackDTO = null;
         var _loc6_:ConfigAssistDTO = null;
         var _loc7_:ConfigPaymentPackDTO = null;
         var _loc8_:ExternalPaymentPackInfoVo = null;
         var _loc1_:ArrayCollection = new ArrayCollection();
         for each(_loc6_ in this._assistProxy.getConfigAssistsByType(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL))
         {
            _loc2_ = new RentCollectorVo(_loc6_);
            _loc3_ = this._assistProxy.getAssistPaymentPacks(_loc6_.id);
            if(!(_loc14_ || Boolean(_loc3_)))
            {
               continue;
            }
            §§push(Boolean(_loc3_));
            if(!(_loc13_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc14_)
                  {
                  }
               }
               addr98:
               if(§§pop())
               {
                  if(_loc14_)
                  {
                     var _loc11_:int = 0;
                     if(!(_loc13_ && Boolean(_loc3_)))
                     {
                        for each(_loc7_ in _loc3_)
                        {
                           §§push(_loc7_.type);
                           if(!_loc13_)
                           {
                              §§push(ServerPaymentPackConst.INTERNAL);
                              if(!(_loc13_ && Boolean(_loc3_)))
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(!(_loc13_ && Boolean(_loc3_)))
                                    {
                                       _loc4_ = _loc7_;
                                       continue;
                                    }
                                 }
                                 else
                                 {
                                    §§push(_loc7_.type);
                                 }
                                 addr157:
                                 _loc5_ = _loc7_;
                                 continue;
                              }
                              addr156:
                              if(§§pop() != §§pop())
                              {
                                 continue;
                              }
                              §§goto(addr157);
                           }
                           §§goto(addr156);
                           §§push(ServerPaymentPackConst.EXTERNAL);
                        }
                     }
                     if(_loc14_)
                     {
                     }
                  }
                  _loc2_.realCurrencyStock = this._resourceProxy.realCurrency;
                  addr249:
                  if(_loc14_)
                  {
                     addr263:
                     _loc1_.addItem(_loc2_);
                  }
                  continue;
               }
               if(_loc5_)
               {
                  if(!(_loc14_ || Boolean(_loc2_)))
                  {
                     continue;
                  }
                  _loc8_ = this.treasuryProxy.rentCollectorPackInfoDictionary[_loc5_.id];
                  if(_loc8_)
                  {
                     if(!_loc13_)
                     {
                        _loc2_.saleActive = this.rentCollectorSaleActive;
                        if(_loc14_)
                        {
                           if(_loc2_.saleActive)
                           {
                              if(_loc14_)
                              {
                              }
                           }
                           else
                           {
                              §§push(_loc2_);
                              §§push(_loc8_.price.toFixed(2) + " ");
                              if(_loc14_)
                              {
                                 §§push(§§pop() + _loc8_.currencyAsSymbol);
                              }
                              §§pop().paymentPrice = §§pop();
                              if(_loc14_ || Boolean(this))
                              {
                              }
                           }
                        }
                     }
                     §§push(_loc2_);
                     §§push(_loc8_.discountedPrice.toFixed(2) + " ");
                     if(!_loc13_)
                     {
                        §§push(§§pop() + _loc8_.currencyAsSymbol);
                     }
                     §§pop().paymentPrice = §§pop();
                     if(_loc13_ && Boolean(_loc2_))
                     {
                     }
                  }
                  _loc2_.externalPackKey = _loc5_.key;
               }
               _loc2_.price = _loc4_.priceRC;
               if(!_loc13_)
               {
                  §§goto(addr249);
               }
               §§goto(addr263);
            }
            §§pop();
            if(_loc13_ && Boolean(_loc1_))
            {
               continue;
            }
            §§goto(addr98);
            §§push(Boolean(_loc3_.length));
         }
         if(!(_loc13_ && Boolean(this)))
         {
            _loc1_.source.sort(sortByRuntime);
         }
         return _loc1_;
      }
      
      private function get rentCollectorSaleActive() : Boolean
      {
         return false;
      }
      
      public function get rentCollectorActivatedVo() : RentCollectorActivatedVo
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc3_:TimerBarComponentVo = null;
         var _loc1_:RentCollectorActivatedVo = new RentCollectorActivatedVo();
         var _loc2_:AssistVo = this._assistProxy.getRunningAssistByType(ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL);
         if(_loc4_ || Boolean(_loc1_))
         {
            if(_loc2_)
            {
               if(_loc4_ || Boolean(_loc3_))
               {
                  _loc1_.packGfxId = _loc2_.config.gfxId;
               }
            }
            §§goto(addr133);
         }
         _loc3_ = new TimerBarComponentVo();
         if(_loc4_)
         {
            §§push(_loc3_);
            §§push(_loc2_.endTime);
            if(!(_loc5_ && Boolean(this)))
            {
               §§push(§§pop() - _loc2_.initTime);
            }
            §§pop().cycleLength = §§pop();
            if(!_loc5_)
            {
               _loc3_.startTime = _loc2_.initTime;
               if(!(_loc5_ && Boolean(_loc3_)))
               {
                  _loc3_.targetTime = _loc2_.endTime;
                  if(!_loc5_)
                  {
                     _loc3_.currentTime = this._timerProxy.currentTimeStamp;
                     if(_loc4_ || Boolean(this))
                     {
                     }
                  }
                  addr130:
                  _loc1_.stacked = true;
               }
               §§goto(addr133);
            }
         }
         _loc1_.timerVo = _loc3_;
         if(_loc4_)
         {
            if(toFixedSeconds(_loc3_.cycleLength) > toFixedSeconds(_loc2_.config.lifetime))
            {
               if(_loc4_)
               {
               }
            }
            addr133:
            return _loc1_;
         }
         §§goto(addr130);
      }
      
      public function getPatrolViewVo() : PatrolViewVo
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc2_:AssistVo = null;
         var _loc3_:AssistVo = null;
         var _loc4_:TimerBarComponentVo = null;
         var _loc1_:PatrolViewVo = new PatrolViewVo();
         if(!(_loc8_ && Boolean(_loc1_)))
         {
            _loc1_.name = LocaUtils.getString("rcl.miniLayer.streetPatrol","rcl.miniLayer.streetPatrol.name.capital");
         }
         for each(_loc3_ in this._assistProxy.ownedAssists)
         {
            if(!_loc8_)
            {
               if(_loc3_.config.type != ServerAssistTypeConstants.EMERGENCY_SPAWNRATE)
               {
                  continue;
               }
            }
            _loc2_ = _loc3_;
         }
         if(!(_loc8_ && Boolean(_loc3_)))
         {
            §§push(Boolean(_loc2_));
            if(!_loc8_)
            {
               if(§§pop())
               {
                  if(_loc7_ || Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr105);
            }
            §§pop();
            if(_loc8_)
            {
            }
            §§goto(addr106);
         }
         addr105:
         if(§§pop())
         {
            addr106:
            _loc4_ = new TimerBarComponentVo();
            _loc4_.waitingForStart = false;
            if(_loc7_)
            {
               _loc4_.cycleLength = _loc2_.config.lifetime;
               if(!_loc8_)
               {
                  _loc4_.startTime = _loc2_.initTime;
                  if(_loc7_ || Boolean(_loc2_))
                  {
                  }
               }
               _loc4_.targetTime = _loc2_.endTime;
               if(!(_loc8_ && Boolean(_loc2_)))
               {
                  _loc4_.currentTime = this._timerProxy.currentTimeStamp;
                  if(_loc8_ && Boolean(_loc2_))
                  {
                  }
                  addr166:
                  _loc1_.gfxId = _loc2_.config.gfxId;
                  if(_loc7_ || Boolean(_loc1_))
                  {
                  }
                  _loc1_.emergencyRate = FormulaProxy.calculateEmergencyRateForPatrol(_loc2_.config.behaviourOutput);
               }
               _loc1_.timerVo = _loc4_;
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  §§goto(addr166);
               }
            }
            §§push(_loc1_);
            §§push(LocaUtils);
            §§push("rcl.miniLayer.streetPatrol");
            §§push("rcl.miniLayer.streetPatrol.name.");
            if(!(_loc8_ && Boolean(_loc1_)))
            {
               §§push(§§pop() + _loc2_.config.locaId);
               if(_loc7_)
               {
               }
               addr204:
               §§pop().name = §§pop().getString(§§pop(),§§pop());
               if(_loc7_)
               {
                  §§goto(addr166);
               }
            }
            §§goto(addr204);
            §§push(§§pop() + ".capital");
         }
         _loc2_.endTime > this._timerProxy.currentTimeStamp;
         return _loc1_;
      }
      
      public function getPatrolOptions() : Vector.<PatrolOptionVo>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:PatrolOptionVo = null;
         var _loc3_:Vector.<ConfigPaymentPackDTO> = null;
         var _loc4_:* = null;
         var _loc5_:Number = NaN;
         var _loc6_:ConfigAssistDTO = null;
         var _loc7_:* = NaN;
         var _loc1_:Vector.<PatrolOptionVo> = new Vector.<PatrolOptionVo>();
         var _loc8_:int = 0;
         var _loc9_:* = this._assistProxy.getConfigAssistsByType(ServerAssistTypeConstants.EMERGENCY_SPAWNRATE);
         while(true)
         {
            for each(_loc6_ in _loc9_)
            {
               _loc2_ = new PatrolOptionVo();
               if(_loc11_)
               {
                  _loc2_.btnText = LocaUtils.getString("rcl.miniLayer.streetPatrol","rcl.miniLayer.streetPatrol.button.capital");
                  if(_loc11_ || Boolean(_loc2_))
                  {
                  }
                  addr149:
                  §§push(_loc2_);
                  §§push(LocaUtils);
                  §§push(_loc6_.lifetime);
                  if(_loc11_)
                  {
                     §§push(§§pop() / 1000);
                  }
                  §§pop().runtimeHours = §§pop().getDurationH(§§pop());
                  if(!_loc12_)
                  {
                     _loc2_.configId = _loc6_.id;
                  }
                  addr165:
                  _loc3_ = this._assistProxy.getAssistPaymentPacks(_loc6_.id);
                  if(_loc11_)
                  {
                     §§push(_loc3_);
                     if(!(_loc12_ && Boolean(_loc2_)))
                     {
                        §§push(§§pop());
                        if(!_loc12_)
                        {
                           if(§§pop())
                           {
                              if(_loc11_)
                              {
                                 §§pop();
                                 if(!_loc12_)
                                 {
                                    §§push(_loc3_.length);
                                    if(_loc11_)
                                    {
                                    }
                                 }
                                 addr248:
                              }
                              addr215:
                              §§pop();
                              addr235:
                              if(!(_loc12_ && Boolean(_loc3_)))
                              {
                                 §§push(Boolean(_loc3_[0]));
                              }
                              _loc2_.price = _loc3_[0].priceRC;
                              if(!(_loc12_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr248);
                              }
                              _loc1_.push(_loc2_);
                              continue;
                           }
                           §§push(§§pop());
                        }
                        if(§§pop())
                        {
                           if(!(_loc12_ && Boolean(_loc3_)))
                           {
                              §§goto(addr215);
                           }
                        }
                     }
                     if(!§§pop())
                     {
                        break;
                     }
                     if(_loc11_ || Boolean(_loc1_))
                     {
                        §§goto(addr235);
                     }
                     var _loc10_:* = _loc2_.currency;
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§push(ServerResConst.RESOURCE_REALCURRENCY);
                        if(_loc11_)
                        {
                           §§push(_loc10_);
                           if(_loc11_ || Boolean(_loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc12_ && Boolean(_loc3_))
                                 {
                                 }
                                 addr372:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       §§push(this._resourceProxy);
                                       if(_loc11_)
                                       {
                                          §§push(§§pop().realCurrency);
                                          if(!_loc12_)
                                          {
                                             §§push(§§pop());
                                             if(!(_loc12_ && Boolean(this)))
                                             {
                                                addr286:
                                                _loc7_ = §§pop();
                                                if(_loc11_)
                                                {
                                                }
                                                break;
                                             }
                                          }
                                          else
                                          {
                                             addr301:
                                             §§push(§§pop());
                                          }
                                       }
                                       else
                                       {
                                          addr293:
                                          §§push(§§pop().ingameCurrency);
                                          if(!(_loc12_ && Boolean(this)))
                                          {
                                             §§goto(addr301);
                                          }
                                       }
                                       _loc7_ = §§pop();
                                       if(_loc12_)
                                       {
                                       }
                                       break;
                                    case 1:
                                       §§goto(addr293);
                                       §§push(this._resourceProxy);
                                 }
                                 addr375:
                                 _loc2_.affordable = _loc2_.price <= _loc7_;
                                 addr371:
                                 if(!_loc11_)
                                 {
                                    continue;
                                 }
                                 §§goto(addr215);
                                 addr371:
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                              }
                              addr351:
                              §§push(1);
                              if(_loc11_ || Boolean(_loc3_))
                              {
                              }
                              §§goto(addr371);
                           }
                           addr350:
                           if(§§pop() === §§pop())
                           {
                              §§goto(addr351);
                           }
                           else
                           {
                              §§push(2);
                           }
                           §§goto(addr371);
                        }
                        §§goto(addr350);
                        §§push(_loc10_);
                     }
                     §§push(0);
                     if(_loc11_ || Boolean(_loc2_))
                     {
                     }
                     §§goto(addr371);
                     addr269:
                  }
                  §§push(0);
                  if(_loc11_)
                  {
                     §§push(§§pop());
                     if(_loc11_)
                     {
                        _loc7_ = §§pop();
                        if(!(_loc12_ && Boolean(_loc2_)))
                        {
                           §§goto(addr269);
                        }
                        §§goto(addr375);
                     }
                     §§goto(addr286);
                  }
                  §§goto(addr372);
               }
               _loc2_.btnTooltip = LocaUtils.getString("rcl.miniLayer.streetPatrol","rcl.miniLayer.streetPatrol.button.tooltip");
               if(_loc11_)
               {
                  _loc2_.currency = ServerResConst.RESOURCE_REALCURRENCY;
                  if(_loc11_)
                  {
                     _loc2_.gfxId = _loc6_.gfxId;
                     if(!_loc12_)
                     {
                        §§push(_loc2_);
                        §§push(LocaUtils);
                        §§push("rcl.miniLayer.streetPatrol");
                        §§push("rcl.miniLayer.streetPatrol.name.");
                        if(!_loc12_)
                        {
                           §§push(§§pop() + _loc6_.locaId);
                           if(_loc11_)
                           {
                              §§push(§§pop() + ".capital");
                           }
                        }
                        §§pop().name = §§pop().getString(§§pop(),§§pop());
                        if(_loc12_ && Boolean(_loc3_))
                        {
                        }
                        §§goto(addr165);
                     }
                     §§push(LocaUtils);
                     §§push("rcl.miniLayer.streetPatrol");
                     §§push("rcl.miniLayer.streetPatrol.rate.");
                     if(!_loc12_)
                     {
                        §§push(§§pop() + _loc6_.locaId);
                     }
                     §§push(§§pop().getString(§§pop(),§§pop()));
                     if(_loc11_ || Boolean(_loc1_))
                     {
                        §§push(§§pop());
                     }
                     _loc4_ = §§pop();
                     if(_loc11_)
                     {
                     }
                     §§goto(addr149);
                  }
                  _loc2_.rate = FormulaProxy.calculateEmergencyRateForPatrol(_loc6_.behaviourOutput);
                  if(_loc12_)
                  {
                  }
                  §§goto(addr149);
               }
               _loc2_.rateText = StringUtil.substitute(_loc4_,_loc2_.rate);
               if(_loc12_)
               {
               }
               §§goto(addr149);
            }
            return _loc1_;
         }
         throw new IllegalOperationError("AssistViewProxy:: payment pack for patrol could not be found!");
      }
      
      private function get treasuryProxy() : CityTreasuryProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._cTP);
            if(_loc1_ || Boolean(this))
            {
               if(!§§pop())
               {
                  if(_loc2_ && _loc2_)
                  {
                  }
               }
               addr47:
               §§push(this._cTP);
            }
            return §§pop();
         }
         this._cTP = facade.retrieveProxy(CityTreasuryProxy.NAME) as CityTreasuryProxy;
         §§goto(addr47);
      }
   }
}

