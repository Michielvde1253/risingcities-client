package net.bigpoint.cityrama.model.field.vo
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.field.interfaces.IImprovable;
   import net.bigpoint.cityrama.model.improvement.vo.ImprovementVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemImprovementSlotDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.model.shop.NeedVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IEventDrop;
   
   public class ResidentialFieldObjectVo extends BillboardObjectVo implements IEventDrop, IImprovable
   {
      private var _residentialNeeds:Vector.<NeedVo>;
      
      private var _hasThisNeed:Boolean;
      
      private var _shopRollOver:Boolean;
      
      private var _currentResidents:String = "unknown";
      
      private var _currentEventLocaleId:String;
      
      private var _currentImprovements:Vector.<ImprovementVo>;
      
      public function ResidentialFieldObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            super(param1);
         }
      }
      
      public function get maxLevel() : int
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            §§goto(addr46);
         }
         §§push(currentLevel + 1);
         if(_loc2_ || _loc1_)
         {
         }
         addr46:
         if(!buildingDTO.config.upgradeable)
         {
            §§push(currentLevel);
         }
         return §§pop();
      }
      
      public function get upgradeReady() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            if(buildingDTO.config.nextConfigId != 0)
            {
               if(_loc1_)
               {
                  return Boolean(buildingDTO.upgradeCount >= buildingDTO.config.maxHarvestCount && buildingDTO.currentMasteryChallenge == null);
               }
            }
         }
         return false;
      }
      
      public function get willBeUpgradeReadyOnNextHarvest() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && Boolean(this)))
         {
            if(buildingDTO.config.nextConfigId != 0)
            {
               if(_loc1_ && _loc1_)
               {
               }
            }
            return false;
         }
         return Boolean(buildingDTO.upgradeCount + 1 >= buildingDTO.config.maxHarvestCount);
      }
      
      public function get isInUpgradeMode() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ || Boolean(_loc2_)))
               {
                  break;
               }
               if(_loc1_.config.phaseType == ServerPhaseTypes.UPGRADE)
               {
                  if(_loc5_)
                  {
                     break;
                  }
               }
            }
            return false;
         }
         return true;
      }
      
      public function get isInBuildMode() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_ || Boolean(this))
               {
                  addr122:
                  §§push(_loc1_.config);
                  if(_loc5_)
                  {
                     §§push(§§pop().phaseType);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(!_loc4_)
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc5_ || _loc3_)
                           {
                              §§push(§§pop());
                              if(!_loc4_)
                              {
                                 addr106:
                                 if(!§§pop())
                                 {
                                    if(!(_loc4_ && Boolean(_loc2_)))
                                    {
                                       §§pop();
                                       if(_loc5_)
                                       {
                                       }
                                       addr120:
                                       §§push(_loc1_.config);
                                    }
                                 }
                                 §§push(§§pop());
                              }
                              if(!§§pop())
                              {
                                 if(_loc4_)
                                 {
                                 }
                              }
                              addr128:
                              if(§§pop())
                              {
                                 if(!(_loc4_ && Boolean(this)))
                                 {
                                    addr136:
                                    §§push(true);
                                    break;
                                 }
                              }
                              continue;
                           }
                           §§pop();
                           if(!_loc4_)
                           {
                              §§goto(addr120);
                           }
                           §§goto(addr136);
                        }
                        addr125:
                        §§push(§§pop() == §§pop());
                        if(!_loc4_)
                        {
                           §§goto(addr128);
                        }
                        break;
                     }
                     addr123:
                     §§goto(addr125);
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                  }
                  §§goto(addr123);
                  §§push(§§pop().phaseType);
               }
               §§push(_loc1_.config);
               if(_loc5_ || Boolean(_loc2_))
               {
                  §§push(§§pop().phaseType);
                  if(!_loc4_)
                  {
                     §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                     if(_loc5_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc5_ || Boolean(_loc1_))
                        {
                           §§goto(addr106);
                        }
                        §§goto(addr128);
                     }
                     §§goto(addr125);
                  }
                  §§goto(addr123);
               }
               §§goto(addr122);
            }
            return false;
         }
         return §§pop();
      }
      
      public function get maxHarvestUpgradeCount() : int
      {
         return buildingDTO.config.maxHarvestCount;
      }
      
      public function get harvestUpgradeCount() : int
      {
         return buildingDTO.upgradeCount;
      }
      
      public function get residentialNeeds() : Vector.<NeedVo>
      {
         return this._residentialNeeds;
      }
      
      public function set residentialNeeds(param1:Vector.<NeedVo>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._residentialNeeds = param1;
         }
      }
      
      public function get residentialPhase() : PhaseDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = activePhases;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               if(_loc1_.config.phaseType == ServerPhaseTypes.RESIDENTIAL)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     return _loc1_;
                  }
               }
            }
         }
         return null;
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
            if(!(_loc9_ && Boolean(_loc3_)))
            {
               if(_loc2_.phaseType != ServerPhaseTypes.INSTANT_UPGRADE)
               {
                  continue;
               }
            }
            for each(_loc4_ in _loc2_.listEntryOutputs)
            {
               §§push(_loc4_.resourceConfig);
               if(_loc10_ || Boolean(_loc3_))
               {
                  if(§§pop())
                  {
                     addr105:
                     if(_loc10_ || Boolean(_loc2_))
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
               if(_loc10_ || Boolean(_loc1_))
               {
                  _loc1_ = Math.abs(_loc4_.outputAmount);
               }
               §§goto(addr105);
            }
         }
         if(_loc10_)
         {
            §§push(this.maxHarvestUpgradeCount);
            if(!_loc9_)
            {
               §§push(this.harvestUpgradeCount);
               if(_loc10_)
               {
                  §§push(int(§§pop() - §§pop()));
                  if(_loc10_ || Boolean(_loc1_))
                  {
                     _loc3_ = §§pop();
                     §§goto(addr162);
                  }
               }
               if(§§pop() < §§pop())
               {
                  if(_loc10_ || Boolean(_loc3_))
                  {
                  }
               }
               §§goto(addr162);
            }
            §§goto(addr161);
         }
         addr161:
         _loc3_ = §§pop();
         addr162:
         if(!(_loc9_ && Boolean(_loc2_)))
         {
            §§push(_loc3_);
            if(_loc10_)
            {
               §§push(0);
            }
         }
         0;
         return Math.ceil(_loc1_ * Math.pow(_loc3_,0.73));
      }
      
      public function get hasThisNeed() : Boolean
      {
         return this._hasThisNeed;
      }
      
      public function setHasThisNeed(param1:Number = 0, param2:Boolean = false) : void
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:NeedVo = null;
         if(!(_loc7_ && param2))
         {
            if(param1 != 0)
            {
               if(!(_loc7_ && Boolean(param1)))
               {
                  this._hasThisNeed = false;
               }
            }
            else
            {
               this._hasThisNeed = false;
               if(_loc6_ || Boolean(this))
               {
                  this._shopRollOver = false;
               }
            }
            §§goto(addr115);
         }
         for each(_loc3_ in this._residentialNeeds)
         {
            if(!(_loc7_ && Boolean(param1)))
            {
               if(_loc3_.shopConfigIds.indexOf(param1) != -1)
               {
                  if(_loc6_ || Boolean(this))
                  {
                     this._hasThisNeed = true;
                     if(_loc7_ && Boolean(param1))
                     {
                     }
                  }
                  addr96:
                  break;
               }
               continue;
            }
            this._shopRollOver = param2;
            §§goto(addr96);
         }
         addr115:
      }
      
      public function get shopRollOver() : Boolean
      {
         return this._shopRollOver;
      }
      
      public function get currentResidentType() : String
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc6_)
               {
                  break;
               }
               if(_loc1_.config.phaseType == ServerPhaseTypes.RESIDENT)
               {
                  if(_loc5_ || Boolean(_loc2_))
                  {
                     break;
                  }
               }
            }
            return this._currentResidents;
         }
         return this._currentResidents = _loc1_.config.listEntryOutputs[0].resourceConfig.type;
      }
      
      public function set currentResidents(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._currentResidents = param1;
         }
      }
      
      public function get currentResidents() : String
      {
         return this._currentResidents;
      }
      
      override public function get percentageOfRemainingTimer() : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(!_loc7_)
         {
            §§push(isConnectedToStreet);
            if(_loc6_ || Boolean(_loc3_))
            {
               §§goto(addr64);
            }
            §§pop();
            if(_loc7_ && Boolean(_loc3_))
            {
            }
            §§goto(addr65);
         }
         §§push(!isUnderConstruction());
         if(_loc6_)
         {
            §§goto(addr55);
         }
         addr64:
         §§push(§§pop());
         if(!(_loc7_ && Boolean(_loc3_)))
         {
            if(§§pop())
            {
               if(_loc7_)
               {
               }
            }
            addr55:
            §§push(§§pop());
         }
         if(§§pop())
         {
            if(_loc6_)
            {
               §§pop();
               addr65:
               if(_loc6_)
               {
                  §§push(!isHarvestReady);
               }
               var _loc4_:int = 0;
               var _loc5_:* = activePhases;
               while(true)
               {
                  for each(_loc1_ in _loc5_)
                  {
                     if(_loc7_ && Boolean(_loc2_))
                     {
                        break;
                     }
                     if(_loc1_.config.phaseType == ServerPhaseTypes.RESIDENTIAL)
                     {
                        if(!(_loc6_ || Boolean(_loc2_)))
                        {
                           §§push(_loc2_);
                           if(_loc6_)
                           {
                              §§push(§§pop() / _loc1_.config.durationConfig.duration);
                              if(_loc6_ || Boolean(_loc3_))
                              {
                                 §§push(§§pop());
                                 if(_loc6_ || Boolean(this))
                                 {
                                 }
                              }
                              §§goto(addr153);
                           }
                        }
                        §§push(_loc1_.expirationTime);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(§§pop() - currentTimeStamp);
                           if(_loc6_)
                           {
                              §§push(§§pop());
                              if(_loc6_)
                              {
                                 _loc2_ = §§pop();
                                 if(_loc7_)
                                 {
                                 }
                                 break;
                              }
                           }
                        }
                        addr153:
                        _loc3_ = §§pop();
                        if(_loc6_)
                        {
                           break;
                        }
                        continue;
                        §§goto(addr157);
                     }
                  }
                  §§goto(addr162);
               }
               addr157:
               return §§pop();
               §§push(_loc3_);
            }
         }
         if(§§pop())
         {
            §§goto(addr65);
         }
         addr162:
         return super.percentageOfRemainingTimer;
      }
      
      public function get currentEventLocaleId() : String
      {
         return this._currentEventLocaleId;
      }
      
      public function set currentEventLocaleId(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._currentEventLocaleId = param1;
         }
      }
      
      public function get numFreeImprovementSlots() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc2_)
         {
            if(this.currentImprovements)
            {
               if(_loc2_)
               {
               }
            }
            return 0;
         }
         return buildingDTO.improvementSlotIds.length - this.currentImprovements.length;
      }
      
      public function get currentImprovements() : Vector.<ImprovementVo>
      {
         return this._currentImprovements;
      }
      
      public function set currentImprovements(param1:Vector.<ImprovementVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._currentImprovements = param1;
         }
      }
      
      public function get freeImprovementSlots() : Vector.<ConfigPlayfieldItemImprovementSlotDTO>
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc2_:Number = NaN;
         var _loc3_:ImprovementVo = null;
         var _loc4_:ConfigPlayfieldItemImprovementSlotDTO = null;
         var _loc5_:ConfigPlayfieldItemImprovementSlotDTO = null;
         var _loc1_:Vector.<ConfigPlayfieldItemImprovementSlotDTO> = new Vector.<ConfigPlayfieldItemImprovementSlotDTO>();
         var _loc6_:int = 0;
         var _loc7_:* = buildingDTO.improvementSlotIds;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(!_loc10_)
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  if(!(_loc10_ && Boolean(_loc1_)))
                  {
                     var _loc8_:int = 0;
                     if(!(_loc10_ && Boolean(_loc2_)))
                     {
                        for each(_loc4_ in configPlayfieldItemVo.improvementSlots)
                        {
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              if(_loc2_ != _loc4_.id)
                              {
                                 continue;
                              }
                              if(!(_loc11_ || Boolean(_loc3_)))
                              {
                                 continue;
                              }
                           }
                           _loc1_.push(_loc4_);
                        }
                     }
                  }
                  continue;
               }
               if(_loc11_ || Boolean(_loc2_))
               {
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     if(_loc11_)
                     {
                        _loc6_ = 0;
                        if(_loc11_)
                        {
                        }
                        addr200:
                        if(_loc11_)
                        {
                           _loc1_.sort(this.sortSlotsByOrderId);
                        }
                     }
                     return _loc1_;
                  }
                  _loc7_ = this.currentImprovements;
                  while(true)
                  {
                     §§push(§§hasnext(_loc7_,_loc6_));
                     break loop0;
                  }
               }
               §§goto(addr200);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc6_,_loc7_);
               if(_loc11_ || Boolean(_loc2_))
               {
                  _loc8_ = 0;
                  if(!_loc10_)
                  {
                     for each(_loc5_ in _loc1_)
                     {
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           if(_loc3_.currentSlotId == _loc5_.id)
                           {
                              if(_loc11_ || Boolean(_loc2_))
                              {
                                 _loc1_.splice(_loc1_.indexOf(_loc5_),1);
                              }
                           }
                        }
                     }
                  }
               }
               continue;
            }
            §§goto(addr199);
         }
      }
      
      public function get currentActiveImprovements() : Vector.<ImprovementVo>
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ImprovementVo = null;
         var _loc1_:Vector.<ImprovementVo> = new Vector.<ImprovementVo>();
         var _loc3_:int = 0;
         for each(_loc2_ in this.currentImprovements)
         {
            if(_loc6_)
            {
               §§push(_loc2_.expirationTime);
               if(!_loc5_)
               {
                  §§push(§§pop() > currentTimeStamp);
                  if(!_loc5_)
                  {
                     if(!§§pop())
                     {
                        if(!(_loc5_ && Boolean(this)))
                        {
                           §§pop();
                           if(_loc5_ && Boolean(_loc3_))
                           {
                              continue;
                           }
                        }
                     }
                  }
                  addr81:
                  if(§§pop())
                  {
                     if(_loc6_)
                     {
                        _loc1_.push(_loc2_);
                     }
                  }
                  continue;
               }
               addr79:
               §§goto(addr81);
               §§push(§§pop() == -1);
            }
            §§goto(addr79);
            §§push(_loc2_.runtime);
         }
         return _loc1_;
      }
      
      private function sortSlotsByOrderId(param1:ConfigPlayfieldItemImprovementSlotDTO, param2:ConfigPlayfieldItemImprovementSlotDTO) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            §§push(param1.orderId);
            if(_loc3_ || Boolean(this))
            {
               §§push(param2.orderId);
               if(_loc3_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§push(-1);
                        if(!_loc4_)
                        {
                           return §§pop();
                        }
                     }
                     else
                     {
                        addr80:
                        §§push(1);
                        if(_loc3_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(param1.orderId);
                     if(_loc3_)
                     {
                        §§push(param2.orderId);
                     }
                  }
                  §§goto(addr85);
               }
               if(§§pop() > §§pop())
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr80);
                  }
                  §§goto(addr85);
               }
            }
            return §§pop();
         }
         addr85:
         0;
         return §§pop();
      }
   }
}

