package net.bigpoint.cityrama.model.field.vo
{
   import flash.events.Event;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.good.vo.ProductionGoodObjectVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEventDrop;
   
   public class ProductionFieldObjectVo extends BillboardObjectVo implements IEventDrop
   {
      public static const EVENT_PRODUCTION_TERM_CHANGED:String = "EVENT_PRODUCTION_TERM_CHANGED";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         EVENT_PRODUCTION_TERM_CHANGED = "EVENT_PRODUCTION_TERM_CHANGED";
      }
      
      private var _playProductionAinimation:Boolean = false;
      
      private var _produceAbleGoods:Vector.<ProductionGoodObjectVo>;
      
      private var _productionBuild:Boolean;
      
      private var _productionTerm:uint = 0;
      
      private var _productionInterval:uint;
      
      private var _productionTimeLeft:Number;
      
      private var _totalProductionTime:Number;
      
      private var _playEventAnimation:Boolean;
      
      private var _currentRunningEventGFXId:Number = 0;
      
      private var _currentEventLocaleId:String;
      
      public function ProductionFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(param1);
         }
      }
      
      public function getUpgradeInstantFinishCost() : Number
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc1_:Number = NaN;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:* = 0;
         var _loc4_:ConfigOutputDTO = null;
         for each(_loc2_ in configPlayfieldItemVo.activePhases)
         {
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               if(_loc2_.phaseType != ServerPhaseTypes.INSTANT_UPGRADE)
               {
                  continue;
               }
            }
            for each(_loc4_ in _loc2_.listEntryOutputs)
            {
               §§push(_loc4_.resourceConfig);
               if(_loc10_)
               {
                  if(§§pop())
                  {
                     addr100:
                     if(_loc10_ || Boolean(_loc3_))
                     {
                        §§push(_loc4_.resourceConfig);
                     }
                     break;
                  }
                  continue;
               }
               if(§§pop().type != ServerResConst.RESOURCE_REALCURRENCY)
               {
                  continue;
               }
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  _loc1_ = Math.abs(_loc4_.outputAmount);
               }
               §§goto(addr100);
            }
         }
         if(_loc10_)
         {
            §§push(this.maxHarvestUpgradeCount);
            if(_loc10_ || Boolean(this))
            {
               §§push(this.harvestUpgradeCount);
               if(!_loc9_)
               {
                  §§push(int(§§pop() - §§pop()));
                  if(_loc10_ || Boolean(this))
                  {
                     _loc3_ = §§pop();
                     if(_loc10_)
                     {
                        §§push(_loc3_);
                        if(_loc10_)
                        {
                        }
                     }
                     addr155:
                     §§push(0);
                  }
                  §§push(0);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc10_ || Boolean(_loc1_))
                  {
                     §§goto(addr155);
                  }
               }
            }
            _loc3_ = §§pop();
         }
         return Math.ceil(_loc1_ * Math.pow(_loc3_,0.73));
      }
      
      public function get produceAbleGoods() : Vector.<ProductionGoodObjectVo>
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(!this._produceAbleGoods)
            {
               if(_loc1_)
               {
               }
            }
            return this._produceAbleGoods;
         }
         throw new RamaCityError("Use Factory to build");
      }
      
      public function get maxLevel() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr41);
         }
         §§push(currentLevel + 1);
         if(_loc2_)
         {
         }
         addr41:
         if(!buildingDTO.config.upgradeable)
         {
            §§push(currentLevel);
         }
         return §§pop();
      }
      
      public function set produceAbleGoods(param1:Vector.<ProductionGoodObjectVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._produceAbleGoods = param1;
         }
      }
      
      public function get isIdle() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         if(_loc5_ || Boolean(_loc1_))
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr74);
         }
         var _loc3_:* = _buildingDTO.activePhases;
         for each(_loc1_ in _loc3_)
         {
            if(!(_loc4_ && _loc3_))
            {
               if(_loc1_.config.phaseType == ServerPhaseTypes.PRODUCTION)
               {
                  if(!_loc4_)
                  {
                     return false;
                  }
               }
            }
         }
         addr74:
         return true;
      }
      
      public function get isInBuildMode() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_ || Boolean(_loc1_))
               {
                  addr105:
                  §§push(_loc1_.config);
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop().phaseType);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        addr149:
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc4_ || _loc3_)
                           {
                              §§push(§§pop());
                              if(!(_loc5_ && Boolean(_loc2_)))
                              {
                                 if(!§§pop())
                                 {
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§pop();
                                       if(_loc5_)
                                       {
                                          continue;
                                       }
                                    }
                                    addr157:
                                    if(§§pop())
                                    {
                                       if(!(_loc5_ && Boolean(this)))
                                       {
                                          §§push(true);
                                          break;
                                       }
                                    }
                                    continue;
                                 }
                              }
                              addr126:
                              if(!§§pop())
                              {
                                 if(!(_loc5_ && Boolean(this)))
                                 {
                                    §§pop();
                                    if(!_loc4_)
                                    {
                                       continue;
                                    }
                                    addr139:
                                    §§push(_loc1_.config.phaseType);
                                 }
                                 break;
                              }
                              §§goto(addr157);
                           }
                           addr125:
                           §§goto(addr126);
                           §§push(§§pop());
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc5_ && Boolean(_loc1_)))
                        {
                           §§goto(addr157);
                        }
                        break;
                     }
                     addr140:
                     §§goto(addr149);
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                  }
                  §§push(§§pop().phaseType);
                  if(_loc4_)
                  {
                     §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§goto(addr125);
                        }
                        §§goto(addr157);
                     }
                     §§goto(addr149);
                  }
                  §§goto(addr140);
               }
               §§push(_loc1_.config);
               if(!(_loc5_ && _loc3_))
               {
                  §§goto(addr105);
               }
               §§goto(addr139);
            }
            return false;
         }
         return §§pop();
      }
      
      public function get upgradeReady() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            if(buildingDTO.config.nextConfigId != 0)
            {
               if(_loc2_)
               {
               }
            }
            return false;
         }
         return Boolean(buildingDTO.upgradeCount >= buildingDTO.config.maxHarvestCount);
      }
      
      public function get upgradeReadyOnNextHarvest() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(buildingDTO.config.nextConfigId != 0)
            {
               if(_loc1_ && _loc2_)
               {
               }
            }
            return false;
         }
         return Boolean(buildingDTO.upgradeCount + 1 >= buildingDTO.config.maxHarvestCount);
      }
      
      public function get activePhaseHasUpgrade() : PhaseDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = _buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(_loc1_)))
               {
                  §§push(_loc1_.config);
                  if(!_loc5_)
                  {
                     §§push(§§pop().phaseType);
                     if(!_loc5_)
                     {
                        §§push(ServerPhaseTypes.UPGRADE);
                        if(!_loc5_)
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc5_ && _loc3_))
                           {
                              §§push(§§pop());
                              if(!_loc5_)
                              {
                                 if(§§pop())
                                 {
                                    addr89:
                                    if(!(_loc5_ && Boolean(_loc1_)))
                                    {
                                       §§pop();
                                       if(_loc4_)
                                       {
                                       }
                                       addr104:
                                       §§push(_loc1_.config);
                                       if(_loc5_ && Boolean(_loc1_))
                                       {
                                       }
                                       §§push(§§pop().phaseType);
                                       if(_loc4_)
                                       {
                                          §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                                          if(!(_loc5_ && Boolean(this)))
                                          {
                                             addr201:
                                             §§push(§§pop() == §§pop());
                                             if(_loc4_ || Boolean(_loc1_))
                                             {
                                                addr176:
                                                if(!§§pop())
                                                {
                                                   if(_loc4_ || Boolean(_loc1_))
                                                   {
                                                      addr192:
                                                      §§pop();
                                                      if(_loc4_)
                                                      {
                                                         addr195:
                                                         §§push(_loc1_.config.phaseType);
                                                      }
                                                      break;
                                                   }
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(!_loc5_)
                                                {
                                                   break;
                                                }
                                             }
                                             continue;
                                          }
                                          addr200:
                                          §§goto(addr201);
                                          §§push(§§pop() == §§pop());
                                       }
                                       §§goto(addr200);
                                       §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                    }
                                    §§pop();
                                    if(!(_loc5_ && Boolean(this)))
                                    {
                                       §§goto(addr104);
                                    }
                                    §§goto(addr195);
                                 }
                              }
                              addr86:
                              if(!§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr89);
                                 }
                                 addr139:
                                 §§pop();
                                 if(!(_loc4_ || Boolean(this)))
                                 {
                                    continue;
                                 }
                                 §§push(_loc1_.config);
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr104);
                                 }
                                 §§goto(addr195);
                              }
                              §§push(§§pop());
                              if(_loc4_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                       §§goto(addr139);
                                    }
                                    §§goto(addr192);
                                 }
                              }
                              §§goto(addr176);
                           }
                           addr83:
                           §§push(§§pop());
                           if(_loc4_)
                           {
                              §§goto(addr86);
                           }
                           §§goto(addr176);
                        }
                        addr130:
                        §§push(§§pop() == §§pop());
                        if(!_loc5_)
                        {
                           §§goto(addr86);
                        }
                        §§goto(addr176);
                     }
                     addr121:
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr130);
                     }
                     §§goto(addr200);
                  }
                  §§push(§§pop().phaseType);
                  if(_loc4_ || Boolean(_loc1_))
                  {
                     §§goto(addr121);
                  }
                  §§goto(addr104);
               }
               §§push(_loc1_.expirationTime == 0);
               if(_loc4_ || Boolean(_loc2_))
               {
                  §§push(!§§pop());
                  if(!_loc5_)
                  {
                     §§goto(addr83);
                  }
               }
               §§goto(addr89);
            }
            return null;
         }
         return _loc1_;
      }
      
      public function get maxHarvestUpgradeCount() : int
      {
         return buildingDTO.config.maxHarvestCount;
      }
      
      public function get harvestUpgradeCount() : int
      {
         return buildingDTO.upgradeCount;
      }
      
      public function get currentProductionPhase() : PhaseDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(_loc4_)
         {
            if(!_buildingDTO)
            {
            }
            §§goto(addr68);
         }
         var _loc2_:int = 0;
         for each(_loc1_ in _buildingDTO.activePhases)
         {
            if(_loc4_)
            {
               if(_loc1_.config.phaseType == ServerPhaseTypes.PRODUCTION)
               {
                  if(!(_loc5_ && Boolean(_loc2_)))
                  {
                     return _loc1_;
                  }
               }
            }
         }
         addr68:
         return null;
      }
      
      public function get currentGoodInProduction() : ConfigGoodDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigOutputDTO = null;
         if(!_loc4_)
         {
            §§push(Boolean(_buildingDTO));
            if(_loc5_ || _loc2_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§pop();
                     if(!_loc4_)
                     {
                        §§push(Boolean(this.currentProductionPhase));
                     }
                  }
               }
            }
            if(!§§pop())
            {
            }
            §§goto(addr94);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this.currentProductionPhase.config.listEntryOutputs;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ || Boolean(_loc1_)))
               {
                  addr89:
                  break;
               }
               §§push(_loc1_.goodConfig);
               if(!(_loc5_ || Boolean(this)))
               {
                  return §§pop();
               }
               if(§§pop())
               {
                  if(_loc5_)
                  {
                     break;
                  }
               }
               continue;
            }
            addr94:
            return null;
         }
         §§goto(addr89);
         §§push(_loc1_.goodConfig);
      }
      
      public function get productionBuild() : Boolean
      {
         return this._productionBuild;
      }
      
      public function set productionBuild(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._productionBuild = param1;
         }
      }
      
      public function get productionTerm() : uint
      {
         return this._productionTerm;
      }
      
      public function get playProductionAinimation() : Boolean
      {
         return this._playProductionAinimation;
      }
      
      public function set playProductionAinimation(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._playProductionAinimation = param1;
         }
      }
      
      public function startProductionTime() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            if(this.currentProductionPhase != null)
            {
               if(!_loc1_)
               {
                  clearInterval(this._productionInterval);
                  if(_loc2_ || Boolean(this))
                  {
                     this._productionTerm = 0;
                     if(_loc1_ && _loc2_)
                     {
                     }
                  }
               }
               this._totalProductionTime = Math.floor(this.currentProductionPhase.config.durationConfig.duration / 1000);
               if(_loc2_)
               {
               }
               addr97:
               this.checkProductionTerm();
               if(_loc2_)
               {
                  this._productionInterval = setInterval(this.handleProductionInterval,1000);
               }
            }
            §§goto(addr108);
         }
         this._productionTimeLeft = this.currentProductionPhase.timeLeft;
         if(_loc2_ || _loc2_)
         {
            this._productionTimeLeft = Math.floor(this._productionTimeLeft / 1000);
            if(_loc1_)
            {
            }
            addr108:
            return;
         }
         §§goto(addr97);
      }
      
      private function handleProductionInterval() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this);
            §§push(this._productionTimeLeft);
            if(_loc2_ || _loc1_)
            {
               §§push(§§pop() - 1);
            }
            §§pop()._productionTimeLeft = §§pop();
            if(_loc2_)
            {
               this.checkProductionTerm();
            }
         }
      }
      
      private function checkProductionTerm() : void
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         §§push(this.productionTerm);
         if(_loc3_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc1_:* = §§pop();
         var _loc2_:* = false;
         if(!(_loc4_ && _loc1_))
         {
            §§push(this._productionTimeLeft);
            if(_loc3_ || _loc2_)
            {
               §§push(§§pop() <= 1);
               if(!_loc4_)
               {
                  §§push(§§pop());
                  if(_loc3_)
                  {
                     if(!§§pop())
                     {
                        if(_loc3_ || Boolean(this))
                        {
                           §§pop();
                           if(!_loc4_)
                           {
                              §§push(isHarvestReady);
                              if(_loc4_)
                              {
                              }
                              addr164:
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    addr200:
                                    §§push(_loc1_);
                                    if(_loc3_)
                                    {
                                       §§push(2);
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          if(§§pop() != §§pop())
                                          {
                                             if(!(_loc4_ && _loc3_))
                                             {
                                                §§push(true);
                                                if(!_loc4_)
                                                {
                                                   addr189:
                                                   _loc2_ = §§pop();
                                                   if(_loc3_)
                                                   {
                                                      addr192:
                                                      this._productionTerm = 2;
                                                      if(_loc3_)
                                                      {
                                                      }
                                                      §§goto(addr247);
                                                   }
                                                }
                                                §§goto(addr232);
                                             }
                                          }
                                       }
                                       addr231:
                                       addr232:
                                       if(§§pop())
                                       {
                                          if(_loc4_ && _loc1_)
                                          {
                                          }
                                       }
                                       addr247:
                                       return;
                                       §§push(_loc2_);
                                    }
                                    if(§§pop() != §§pop())
                                    {
                                       if(!(_loc4_ && _loc1_))
                                       {
                                          §§push(true);
                                          if(!_loc4_)
                                          {
                                             addr211:
                                             _loc2_ = §§pop();
                                             if(_loc4_)
                                             {
                                             }
                                          }
                                          §§goto(addr232);
                                       }
                                    }
                                    §§goto(addr231);
                                 }
                                 addr197:
                                 §§goto(addr231);
                              }
                              else
                              {
                                 §§push(_loc1_);
                              }
                              §§goto(addr200);
                              §§push(1);
                           }
                           dispatchEvent(new Event(EVENT_PRODUCTION_TERM_CHANGED,true,true));
                           §§goto(addr247);
                        }
                        addr156:
                        §§push(§§pop());
                        if(_loc3_ || _loc2_)
                        {
                           §§goto(addr164);
                        }
                        §§goto(addr211);
                     }
                     if(§§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(_loc1_);
                           if(_loc3_ || _loc1_)
                           {
                              §§push(3);
                              if(!_loc4_)
                              {
                                 if(§§pop() != §§pop())
                                 {
                                    if(_loc4_ && _loc1_)
                                    {
                                    }
                                    §§goto(addr231);
                                 }
                                 addr123:
                                 §§goto(addr231);
                              }
                              §§goto(addr200);
                           }
                           §§goto(addr164);
                        }
                        §§push(true);
                        if(_loc3_ || _loc1_)
                        {
                           _loc2_ = §§pop();
                           if(_loc3_)
                           {
                              this._productionTerm = 3;
                              if(_loc3_ || Boolean(this))
                              {
                                 this.stopProductionTime();
                                 if(_loc4_ && _loc1_)
                                 {
                                    addr147:
                                    §§push(this.halfDone());
                                    if(_loc3_ || _loc3_)
                                    {
                                       §§goto(addr156);
                                    }
                                    §§goto(addr189);
                                 }
                                 §§goto(addr247);
                              }
                              §§goto(addr123);
                           }
                           §§goto(addr192);
                        }
                        else
                        {
                           addr139:
                           §§pop();
                           if(!(_loc4_ && _loc1_))
                           {
                              §§goto(addr147);
                           }
                        }
                        §§goto(addr197);
                     }
                     else
                     {
                        §§push(this._productionTimeLeft);
                     }
                     §§goto(addr211);
                  }
                  addr136:
                  if(!§§pop())
                  {
                     if(!_loc4_)
                     {
                        §§goto(addr139);
                     }
                     §§goto(addr189);
                  }
                  §§goto(addr164);
               }
               addr135:
               §§goto(addr136);
               §§push(§§pop());
            }
            §§push(this._totalProductionTime);
            if(!_loc4_)
            {
               §§push(§§pop() / 2);
            }
            §§push(§§pop() <= §§pop());
            if(_loc3_)
            {
               §§goto(addr135);
            }
            §§goto(addr211);
         }
         this._productionTerm = 1;
         if(_loc3_ || _loc1_)
         {
            §§goto(addr231);
         }
         §§goto(addr192);
      }
      
      private function halfDone() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.currentProductionPhase);
            if(!_loc2_)
            {
               §§goto(addr75);
            }
            §§push(§§pop().expirationTime);
            if(_loc1_ || Boolean(this))
            {
               §§push(this.currentProductionPhase.config.durationConfig.duration);
               if(_loc1_ || Boolean(this))
               {
                  §§push(§§pop() / 2);
               }
               §§push(§§pop() - §§pop());
            }
            if(§§pop() <= currentTimeStamp)
            {
               if(_loc2_ && _loc1_)
               {
               }
            }
            §§goto(addr75);
         }
         §§push(true);
         if(!_loc2_)
         {
            return §§pop();
         }
         addr75:
         if(§§pop())
         {
            if(!_loc2_)
            {
               §§push(this.currentProductionPhase);
            }
         }
         return false;
      }
      
      public function stopProductionTime() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            clearInterval(this._productionInterval);
            if(!_loc1_)
            {
               this._totalProductionTime = 0;
               if(_loc2_)
               {
               }
            }
            §§goto(addr30);
         }
         this._productionTimeLeft = 0;
         addr30:
      }
      
      public function updateProductionTime() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this._productionTimeLeft = this.currentProductionPhase.timeLeft;
            if(_loc1_ || _loc2_)
            {
               this._productionTimeLeft = Math.floor(this._productionTimeLeft / 1000);
               if(!(_loc2_ && Boolean(this)))
               {
                  this.checkProductionTerm();
               }
            }
         }
      }
      
      override public function get percentageOfRemainingTimer() : Number
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(isConnectedToStreet);
            if(_loc7_ || Boolean(this))
            {
               §§push(§§pop());
               if(!_loc6_)
               {
                  if(§§pop())
                  {
                     §§goto(addr70);
                  }
                  addr56:
                  §§push(§§pop());
               }
               if(§§pop())
               {
                  if(_loc6_ && Boolean(_loc1_))
                  {
                  }
               }
               §§goto(addr70);
            }
            addr65:
            §§pop();
            if(!_loc6_)
            {
               addr70:
               if(_loc7_ || Boolean(_loc1_))
               {
                  §§pop();
                  if(_loc7_)
                  {
                  }
                  var _loc4_:int = 0;
                  var _loc5_:* = activePhases;
                  addr71:
                  while(true)
                  {
                     for each(_loc1_ in _loc5_)
                     {
                        if(!_loc7_)
                        {
                           break;
                        }
                        if(_loc1_.config.phaseType == ServerPhaseTypes.PRODUCTION)
                        {
                           if(!_loc6_)
                           {
                              §§push(_loc1_.expirationTime);
                              if(_loc7_ || Boolean(_loc1_))
                              {
                                 §§push(§§pop() - currentTimeStamp);
                                 if(_loc7_)
                                 {
                                    §§push(§§pop());
                                    if(_loc6_ && Boolean(_loc3_))
                                    {
                                    }
                                    §§goto(addr158);
                                 }
                                 addr151:
                                 §§push(§§pop());
                                 if(_loc7_)
                                 {
                                    _loc3_ = §§pop();
                                    if(!_loc6_)
                                    {
                                       break;
                                    }
                                    continue;
                                 }
                                 §§goto(addr158);
                              }
                              _loc2_ = §§pop();
                              if(!(_loc7_ || Boolean(_loc3_)))
                              {
                                 continue;
                              }
                              §§push(_loc2_);
                              if(!(_loc6_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop() / _loc1_.config.durationConfig.duration);
                                 if(_loc6_)
                                 {
                                 }
                                 §§goto(addr158);
                              }
                              §§goto(addr151);
                           }
                           break;
                        }
                     }
                     §§goto(addr163);
                  }
                  addr158:
                  return §§pop();
                  §§push(_loc3_);
               }
               if(§§pop())
               {
                  §§goto(addr71);
               }
               addr163:
               return super.percentageOfRemainingTimer;
               §§push(!isHarvestReady);
            }
            §§goto(addr71);
         }
         §§push(!isUnderConstruction());
         if(_loc7_)
         {
            §§goto(addr56);
         }
         §§goto(addr65);
      }
      
      public function get currentRunningEventGFXId() : Number
      {
         return this._currentRunningEventGFXId;
      }
      
      public function set playEventAnimation(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._playEventAnimation = param1;
         }
      }
      
      public function get playEventAnimation() : Boolean
      {
         return this._playEventAnimation;
      }
      
      public function set currentRunningEventGFXId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(this._currentRunningEventGFXId != param1)
            {
               if(_loc3_ || Boolean(param1))
               {
                  this._currentRunningEventGFXId = param1;
                  if(_loc3_)
                  {
                  }
               }
            }
            §§goto(addr46);
         }
         dispatchEvent(new Event("REQUIRED_LIB_CHANGED",true,true));
         addr46:
      }
      
      public function get currentEventLocaleId() : String
      {
         return this._currentEventLocaleId;
      }
      
      public function set currentEventLocaleId(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._currentEventLocaleId = param1;
         }
      }
   }
}

