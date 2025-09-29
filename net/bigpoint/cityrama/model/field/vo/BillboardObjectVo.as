package net.bigpoint.cityrama.model.field.vo
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import net.bigpoint.cityrama.constants.EmergencyConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.field.interfaces.IBillboardObjectVo;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.MasteryBonusDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.field.ui.components.buildings.ExpansionFieldObject;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IFloaterObjectVo;
   import net.bigpoint.cityrama.view.field.ui.components.interfaces.IIcondataVo;
   import net.bigpoint.util.LocaUtils;
   import net.bigpoint.util.RandomUtilities;
   
   public class BillboardObjectVo extends GameObjectVo implements IBillboardObjectVo, IFloaterObjectVo, IIcondataVo
   {
      public static const INVALIDATED:String = "INVALIDATED";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         INVALIDATED = "INVALIDATED";
         if(_loc1_ || _loc1_)
         {
         }
         §§goto(addr28);
      }
      
      public static const EMERGENCY_PROGRESS_CHANGED:String = "EMERGENCY_PROGRESS_CHANGED";
      
      addr28:
      
      protected var _currentTimestamp:Number;
      
      protected var _buildingDTO:BuildingDTO;
      
      private var _showPlacementPreview:Boolean;
      
      private var _showFinalAsset:Boolean;
      
      private var _isInBaseMode:Boolean;
      
      private var _isConnectedToStreet:Boolean;
      
      private var _isRestrictedByGround:Boolean;
      
      private var _terrainTypeNeeded:String;
      
      private var _isBlockedByBoulder:Boolean;
      
      private var _isBlockedByObject:Boolean;
      
      private var _informationFloaterPhase:ConfigPhaseDTO;
      
      private var _informationFloaterCustomText:String;
      
      private var _useIcons:Boolean = true;
      
      private var _hideIconsForMoveMode:Boolean;
      
      private var _userInteractionLocked:Boolean;
      
      private var _iconOffset:Point;
      
      private var _baseIconOffset:Point;
      
      private var _constructionIconOffset:Point;
      
      private var _placementIconOffset:Point;
      
      private var _currentApplicationMode:String = "";
      
      private var _emergencyInProgress:Boolean;
      
      private var _emergencyProgressInterval:uint;
      
      private var _happinessModifier:Number = 1;
      
      private var _energyModifier:Number = 1;
      
      private var _doubleBonusDayModifier:Number = 0;
      
      private var _isExpansionObject:Boolean = false;
      
      private var _expansionObject:ExpansionFieldObject;
      
      private var _currentLevel:int = 1;
      
      public function BillboardObjectVo(param1:ConfigPlayfieldItemDTO)
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            super(param1);
            if(_loc2_)
            {
               this._iconOffset = new Point();
               if(_loc2_)
               {
               }
            }
            this._baseIconOffset = new Point();
            if(_loc2_ || _loc3_)
            {
            }
            §§goto(addr57);
         }
         this._constructionIconOffset = new Point();
         if(!_loc3_)
         {
            §§goto(addr57);
         }
         addr57:
         this._placementIconOffset = new Point();
      }
      
      public function get currentLevel() : int
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this.buildingDTO);
            if(_loc1_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || _loc2_)
                  {
                     return this._currentLevel;
                  }
               }
            }
            §§goto(addr52);
         }
         addr52:
         §§push(§§pop().buildingLevel);
         if(!(_loc2_ && _loc2_))
         {
            §§push(§§pop() + 1);
         }
         this.buildingDTO;
         return §§pop();
      }
      
      public function set currentLevel(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._currentLevel = param1;
         }
      }
      
      public function get buildingDTO() : BuildingDTO
      {
         return this._buildingDTO;
      }
      
      public function set buildingDTO(param1:BuildingDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._buildingDTO = param1;
            if(_loc2_ || Boolean(this))
            {
            }
            §§goto(addr44);
         }
         this._isConnectedToStreet = this._buildingDTO.active;
         if(!(_loc3_ && Boolean(this)))
         {
            §§goto(addr44);
         }
         addr44:
         this.invalidate();
      }
      
      public function set currentTimeStamp(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._currentTimestamp = param1;
         }
      }
      
      public function get currentTimeStamp() : Number
      {
         return this._currentTimestamp;
      }
      
      public function get useConstructionAsset() : Boolean
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         var _loc2_:ConfigPhaseDTO = null;
         if(!(_loc5_ && Boolean(this)))
         {
            §§push(this._showPlacementPreview);
            if(_loc6_)
            {
               if(§§pop())
               {
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§push(true);
                     if(_loc6_)
                     {
                        return §§pop();
                     }
                  }
               }
               else
               {
                  §§push(this._showFinalAsset);
                  if(_loc5_)
                  {
                  }
               }
               §§goto(addr63);
            }
            if(§§pop())
            {
               if(!(_loc5_ && _loc3_))
               {
                  addr63:
                  return §§pop();
                  §§push(false);
               }
            }
         }
         if(this._buildingDTO != null)
         {
            var _loc3_:int = 0;
            var _loc4_:* = this._buildingDTO.activePhases;
            while(true)
            {
               §§push(§§hasnext(_loc4_,_loc3_));
               if(_loc6_ || Boolean(_loc1_))
               {
                  if(!§§pop())
                  {
                     if(!(_loc5_ && Boolean(_loc1_)))
                     {
                        if(!_loc5_)
                        {
                           if(_loc6_)
                           {
                              §§push(false);
                              if(!_loc5_)
                              {
                                 return §§pop();
                              }
                           }
                           else
                           {
                              addr325:
                              §§push(this is ScheduledDropFieldObjectVo);
                              if(_loc6_)
                              {
                                 addr330:
                                 if(§§pop())
                                 {
                                    if(!_loc5_)
                                    {
                                       addr333:
                                       §§push(false);
                                       if(_loc6_ || Boolean(_loc1_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       addr442:
                                       §§push(false);
                                       if(_loc6_)
                                       {
                                       }
                                    }
                                    §§goto(addr445);
                                 }
                                 if(configPlayfieldItemVo)
                                 {
                                    if(!(_loc5_ && Boolean(_loc2_)))
                                    {
                                       _loc3_ = 0;
                                       if(_loc5_)
                                       {
                                       }
                                       addr434:
                                       if(_loc6_ || Boolean(this))
                                       {
                                          §§goto(addr442);
                                       }
                                    }
                                 }
                                 §§push(true);
                              }
                           }
                           §§goto(addr447);
                        }
                        _loc4_ = configPlayfieldItemVo.constructionPhases;
                        while(true)
                        {
                           §§push(§§hasnext(_loc4_,_loc3_));
                        }
                        §§goto(addr430);
                     }
                     addr433:
                     §§goto(addr434);
                  }
                  else
                  {
                     _loc1_ = §§nextvalue(_loc3_,_loc4_);
                     if(_loc6_)
                     {
                        if(_loc1_)
                        {
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              addr221:
                              §§push(_loc1_.config);
                              if(_loc6_ || Boolean(this))
                              {
                                 §§push(§§pop().phaseType);
                                 if(!_loc5_)
                                 {
                                    §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(_loc6_ || Boolean(_loc3_))
                                       {
                                          §§push(§§pop());
                                          if(_loc6_)
                                          {
                                             if(!§§pop())
                                             {
                                                if(!(_loc5_ && Boolean(_loc2_)))
                                                {
                                                   §§pop();
                                                   if(_loc6_ || Boolean(_loc2_))
                                                   {
                                                      §§push(_loc1_.config);
                                                      if(!_loc5_)
                                                      {
                                                         §§push(§§pop().phaseType);
                                                         if(!_loc5_)
                                                         {
                                                            §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                                            if(_loc6_)
                                                            {
                                                            }
                                                            addr197:
                                                            §§push(§§pop() == §§pop());
                                                            if(_loc6_)
                                                            {
                                                               addr201:
                                                               addr200:
                                                               if(!§§pop())
                                                               {
                                                                  if(_loc6_)
                                                                  {
                                                                  }
                                                               }
                                                               addr227:
                                                               if(!§§pop())
                                                               {
                                                                  continue;
                                                               }
                                                               if(_loc5_)
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                            break;
                                                         }
                                                         addr188:
                                                         §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                                                         if(_loc6_ || Boolean(this))
                                                         {
                                                            §§goto(addr197);
                                                         }
                                                         §§push(§§pop() == §§pop());
                                                         if(!_loc5_)
                                                         {
                                                            §§goto(addr227);
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   addr176:
                                                   §§push(_loc1_.config);
                                                   if(!_loc5_)
                                                   {
                                                      §§push(§§pop().phaseType);
                                                      if(!(_loc5_ && Boolean(this)))
                                                      {
                                                         §§goto(addr188);
                                                      }
                                                   }
                                                }
                                                addr204:
                                                §§pop();
                                                if(_loc5_ && Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             addr162:
                                             §§push(§§pop());
                                             if(_loc6_ || Boolean(_loc3_))
                                             {
                                             }
                                             §§goto(addr201);
                                          }
                                          if(!§§pop())
                                          {
                                             if(_loc5_)
                                             {
                                             }
                                             §§goto(addr204);
                                          }
                                          §§goto(addr200);
                                       }
                                       §§pop();
                                       if(_loc5_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr176);
                                    }
                                    §§push(§§pop() == §§pop());
                                    if(!_loc5_)
                                    {
                                       §§goto(addr162);
                                    }
                                    §§goto(addr204);
                                 }
                                 addr222:
                                 §§goto(addr188);
                                 §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                              }
                              §§goto(addr222);
                              §§push(§§pop().phaseType);
                           }
                           §§push(true);
                           break;
                        }
                        continue;
                     }
                     §§goto(addr221);
                     §§push(_loc1_.config);
                  }
               }
               while(true)
               {
                  if(!§§pop())
                  {
                     §§goto(addr433);
                  }
                  else
                  {
                     _loc2_ = §§nextvalue(_loc3_,_loc4_);
                     if(_loc6_ || Boolean(_loc2_))
                     {
                        if(!_loc2_)
                        {
                           continue;
                        }
                        if(_loc5_)
                        {
                        }
                        addr429:
                        addr430:
                        return §§pop();
                        §§push(true);
                     }
                     §§push(_loc2_.phaseType);
                     if(_loc6_ || Boolean(this))
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc6_)
                        {
                           §§push(§§pop() == §§pop());
                           if(!_loc5_)
                           {
                              if(!§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§pop();
                                    if(!(_loc6_ || Boolean(_loc3_)))
                                    {
                                       continue;
                                    }
                                    §§push(_loc2_.phaseType);
                                 }
                                 §§goto(addr430);
                              }
                           }
                           addr414:
                           if(!§§pop())
                           {
                              continue;
                           }
                           if(!(_loc6_ || Boolean(_loc2_)))
                           {
                              continue;
                           }
                           §§goto(addr429);
                        }
                        addr411:
                        §§push(§§pop() == §§pop());
                        if(!_loc5_)
                        {
                           §§goto(addr414);
                        }
                        §§goto(addr430);
                     }
                     §§goto(addr411);
                     return ServerPhaseTypes.MYSTERY_CONSTRUCTION;
                  }
               }
            }
            return §§pop();
         }
         §§push(this is DecorationFieldObjectVo);
         if(_loc6_ || Boolean(this))
         {
            §§push(§§pop());
            if(_loc6_)
            {
               if(!§§pop())
               {
                  if(_loc6_)
                  {
                     §§pop();
                     if(_loc6_)
                     {
                        §§push(this is CitySquareFieldObjectVo);
                        if(_loc5_ && Boolean(_loc3_))
                        {
                        }
                        addr445:
                        return §§pop();
                     }
                     §§goto(addr325);
                  }
                  §§goto(addr330);
               }
               §§push(§§pop());
               if(_loc5_)
               {
               }
               addr314:
               if(!§§pop())
               {
                  if(!(_loc5_ && Boolean(_loc1_)))
                  {
                     §§pop();
                     if(_loc6_)
                     {
                        §§goto(addr325);
                     }
                     §§goto(addr333);
                  }
                  §§goto(addr447);
               }
               §§goto(addr330);
            }
            if(!§§pop())
            {
               if(_loc6_)
               {
                  §§pop();
                  if(_loc6_)
                  {
                     §§push(this is CinemaFieldObjectVo);
                     if(_loc5_ && Boolean(_loc1_))
                     {
                     }
                     addr447:
                     return §§pop();
                  }
                  §§goto(addr333);
               }
            }
            §§goto(addr314);
            return §§pop();
         }
      }
      
      public function get openConstructionLayer() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(!(_loc5_ && _loc3_))
         {
            if(this._buildingDTO != null)
            {
            }
            §§goto(addr228);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this._buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_)
               {
                  §§push(_loc1_.config);
                  if(_loc4_)
                  {
                     §§push(§§pop().phaseType);
                     if(_loc4_)
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc4_ || Boolean(this))
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc5_ && Boolean(_loc2_)))
                           {
                              §§push(§§pop());
                              if(_loc4_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_ || Boolean(_loc2_))
                                    {
                                       §§pop();
                                       §§goto(addr211);
                                    }
                                    addr155:
                                    if(§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          continue;
                                       }
                                       §§push(true);
                                       if(!_loc5_)
                                       {
                                          break;
                                       }
                                    }
                                    else
                                    {
                                       §§push(_loc1_.config);
                                    }
                                    §§goto(addr219);
                                 }
                                 §§push(§§pop());
                                 if(_loc5_)
                                 {
                                 }
                                 addr178:
                                 if(§§pop())
                                 {
                                    if(!_loc5_)
                                    {
                                       §§pop();
                                       if(!(_loc5_ && Boolean(_loc1_)))
                                       {
                                          addr189:
                                          §§push(this.isHarvestReady);
                                          if(_loc4_)
                                          {
                                          }
                                       }
                                       §§goto(addr211);
                                    }
                                 }
                                 addr196:
                                 if(§§pop())
                                 {
                                    if(_loc4_ || _loc3_)
                                    {
                                       addr211:
                                       if(!(_loc5_ && Boolean(_loc1_)))
                                       {
                                          §§push(_loc1_.config);
                                          if(_loc4_ || _loc3_)
                                          {
                                             §§push(§§pop().phaseType);
                                             if(!(_loc5_ && Boolean(this)))
                                             {
                                                §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                                if(!_loc5_)
                                                {
                                                   §§push(§§pop() == §§pop());
                                                   if(_loc5_)
                                                   {
                                                   }
                                                   break;
                                                }
                                             }
                                          }
                                          addr135:
                                          §§push(§§pop().phaseType);
                                          if(_loc4_ || _loc3_)
                                          {
                                          }
                                          addr167:
                                          §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                       }
                                       §§push(true);
                                       if(!(_loc5_ && Boolean(_loc2_)))
                                       {
                                          §§goto(addr219);
                                       }
                                    }
                                    §§goto(addr223);
                                 }
                                 addr223:
                                 return §§pop();
                                 §§push(false);
                              }
                              if(!§§pop())
                              {
                                 if(_loc4_ || _loc3_)
                                 {
                                    §§pop();
                                    if(_loc5_)
                                    {
                                    }
                                    §§goto(addr189);
                                 }
                                 §§goto(addr223);
                              }
                              §§goto(addr155);
                           }
                           §§push(!§§pop());
                           if(_loc4_)
                           {
                              §§goto(addr196);
                           }
                           §§goto(addr219);
                        }
                        §§goto(addr169);
                     }
                     §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                     if(_loc4_ || Boolean(_loc1_))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc4_)
                        {
                           §§goto(addr155);
                        }
                        break;
                     }
                     addr169:
                     §§push(§§pop() == §§pop());
                     if(!(_loc5_ && Boolean(this)))
                     {
                        §§goto(addr178);
                        §§push(§§pop());
                     }
                     addr219:
                     return §§pop();
                  }
                  addr166:
                  §§goto(addr167);
                  §§push(§§pop().phaseType);
               }
               §§push(_loc1_.config);
               if(_loc4_)
               {
                  §§goto(addr135);
               }
               §§goto(addr166);
            }
            addr228:
            return false;
         }
         return §§pop();
      }
      
      public function set showPlacementPreview(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._showPlacementPreview = param1;
         }
      }
      
      public function set showFinalAsset(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._showFinalAsset = param1;
         }
      }
      
      public function get currentBuildAsset() : int
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(!(_loc5_ && _loc3_))
         {
            if(this._buildingDTO == null)
            {
               §§push(1);
               if(!_loc5_)
               {
                  return §§pop();
               }
            }
            §§goto(addr300);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this._buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(_loc1_.config);
                  if(!(_loc5_ && Boolean(this)))
                  {
                     §§push(§§pop().phaseType);
                     if(!_loc5_)
                     {
                        §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                        if(!_loc5_)
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              §§push(§§pop());
                              if(!_loc5_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_)
                                    {
                                    }
                                 }
                                 addr110:
                                 §§push(§§pop());
                                 if(!_loc5_)
                                 {
                                    if(§§pop())
                                    {
                                       if(!_loc5_)
                                       {
                                          §§pop();
                                          addr266:
                                          if(!_loc5_)
                                          {
                                             addr239:
                                             §§push(this._buildingDTO);
                                             if(!_loc5_)
                                             {
                                                addr240:
                                                §§push(§§pop().buildingLevel);
                                                if(!_loc5_)
                                                {
                                                   addr241:
                                                   §§push(0);
                                                   if(_loc4_ || _loc3_)
                                                   {
                                                      §§push(§§pop() == §§pop());
                                                      if(_loc4_ || Boolean(this))
                                                      {
                                                      }
                                                      addr225:
                                                      §§push(§§pop());
                                                   }
                                                   §§push(§§pop() > §§pop());
                                                }
                                                §§goto(addr241);
                                                §§push(0);
                                             }
                                             §§goto(addr240);
                                             §§push(§§pop().buildingLevel);
                                          }
                                          if(_loc1_.config.phaseType == ServerPhaseTypes.CREATE_CONSTRUCTION)
                                          {
                                             if(!_loc5_)
                                             {
                                                break;
                                             }
                                          }
                                          continue;
                                       }
                                       addr242:
                                       if(§§pop())
                                       {
                                          if(_loc5_ && Boolean(_loc1_))
                                          {
                                             continue;
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr266);
                                       }
                                    }
                                    if(§§pop())
                                    {
                                       if(_loc4_ || Boolean(_loc1_))
                                       {
                                          §§push(1);
                                          if(!_loc5_)
                                          {
                                             return §§pop();
                                          }
                                       }
                                       else
                                       {
                                          addr206:
                                          §§push(_loc1_.config);
                                          if(_loc5_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       §§goto(addr282);
                                    }
                                    §§push(_loc1_.config);
                                    if(_loc4_ || Boolean(this))
                                    {
                                       §§push(§§pop().phaseType);
                                       if(_loc5_)
                                       {
                                       }
                                       addr218:
                                       §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                                       if(_loc4_)
                                       {
                                          §§push(§§pop() == §§pop());
                                          if(_loc4_)
                                          {
                                             §§goto(addr225);
                                          }
                                          addr229:
                                          §§pop();
                                          if(_loc5_ && Boolean(_loc2_))
                                          {
                                             continue;
                                          }
                                          addr237:
                                          §§goto(addr239);
                                          §§push(this._buildingDTO);
                                       }
                                    }
                                    §§goto(addr266);
                                 }
                              }
                              addr226:
                              if(§§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§goto(addr229);
                                 }
                              }
                              §§goto(addr242);
                           }
                           §§pop();
                           if(!(_loc5_ && Boolean(_loc1_)))
                           {
                              §§push(_loc1_.config);
                              if(_loc4_)
                              {
                                 §§push(§§pop().phaseType);
                                 if(_loc4_ || Boolean(_loc1_))
                                 {
                                    §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                                    if(_loc4_)
                                    {
                                    }
                                 }
                              }
                              §§goto(addr266);
                           }
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc5_ && Boolean(_loc2_)))
                        {
                           §§goto(addr110);
                        }
                        addr198:
                        §§pop();
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr206);
                        }
                        §§goto(addr237);
                     }
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                     if(!_loc5_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc4_)
                        {
                           §§push(§§pop());
                           if(!(_loc5_ && Boolean(this)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc4_)
                                 {
                                    §§goto(addr198);
                                 }
                              }
                              §§goto(addr225);
                           }
                           §§goto(addr226);
                        }
                        §§goto(addr242);
                     }
                     §§goto(addr266);
                  }
                  §§push(§§pop().phaseType);
                  if(!_loc5_)
                  {
                     §§goto(addr218);
                  }
                  §§goto(addr266);
               }
               §§push(2);
               if(!(_loc5_ && Boolean(this)))
               {
                  return §§pop();
               }
               §§goto(addr282);
            }
            if(_loc5_ && Boolean(_loc1_))
            {
            }
            addr300:
            return §§pop();
            §§push(-1);
         }
         addr282:
         2;
         return §§pop();
      }
      
      public function get activePhases() : Vector.<PhaseDTO>
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:Vector.<PhaseDTO> = new Vector.<PhaseDTO>();
         if(_loc3_ || _loc3_)
         {
            §§push(this._buildingDTO);
            if(_loc3_)
            {
               if(!§§pop())
               {
               }
               §§goto(addr44);
            }
            §§goto(addr41);
         }
         addr41:
         _loc1_ = §§pop().activePhases;
         addr44:
         this._buildingDTO;
         return _loc1_;
      }
      
      public function get isInBaseMode() : Boolean
      {
         return this._isInBaseMode;
      }
      
      public function set isInBaseMode(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._isInBaseMode = param1;
         }
      }
      
      public function invalidate() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            dispatchEvent(new Event(INVALIDATED));
         }
      }
      
      public function resetHarvestTimer() : void
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(_loc4_)
         {
            if(!this._buildingDTO)
            {
            }
            §§goto(addr119);
         }
         var _loc2_:int = 0;
         for each(_loc1_ in this._buildingDTO.activePhases)
         {
            if(!_loc5_)
            {
               if(_loc1_)
               {
                  if(_loc5_)
                  {
                  }
                  addr79:
                  if(_loc1_.config.phaseType == ServerPhaseTypes.PRODUCTION)
                  {
                     if(!(_loc5_ && Boolean(this)))
                     {
                        _loc1_.expirationTime = Number.MAX_VALUE;
                        if(!(_loc4_ || Boolean(_loc2_)))
                        {
                           continue;
                        }
                     }
                     addr111:
                     _loc1_.timeLeft = Number.MAX_VALUE;
                  }
               }
               continue;
            }
            §§push(_loc1_.config);
            if(_loc4_)
            {
               §§push(§§pop().phaseType);
               if(!(_loc5_ && Boolean(_loc2_)))
               {
                  §§push(ServerPhaseTypes.RESIDENTIAL);
                  if(_loc4_)
                  {
                     §§push(§§pop() == §§pop());
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        if(!§§pop())
                        {
                           if(!_loc5_)
                           {
                              §§pop();
                              if(_loc4_)
                              {
                                 §§goto(addr79);
                              }
                              §§goto(addr111);
                           }
                        }
                     }
                  }
               }
            }
            §§goto(addr79);
         }
         addr119:
      }
      
      public function get isHarvestReady() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         if(!_loc4_)
         {
            if(!this._buildingDTO)
            {
            }
            §§goto(addr182);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this._buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!_loc4_)
               {
                  if(!_loc1_)
                  {
                     continue;
                  }
                  if(!_loc4_)
                  {
                     addr89:
                     §§push(_loc1_.config);
                     if(!_loc4_)
                     {
                        §§push(§§pop().phaseType);
                        if(!_loc4_)
                        {
                           §§push(ServerPhaseTypes.RESIDENTIAL);
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§pop() == §§pop());
                              if(!_loc4_)
                              {
                                 §§push(§§pop());
                                 if(_loc5_ || Boolean(_loc1_))
                                 {
                                    addr95:
                                    if(!§§pop())
                                    {
                                       if(!(_loc4_ && _loc3_))
                                       {
                                          §§pop();
                                          if(!_loc5_)
                                          {
                                             continue;
                                          }
                                       }
                                       addr137:
                                       §§push(§§pop());
                                    }
                                    if(§§pop())
                                    {
                                       if(!_loc4_)
                                       {
                                          §§push(_loc1_.timeLeft);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§push(§§pop() == 0);
                                             if(!(_loc4_ && Boolean(_loc1_)))
                                             {
                                                §§push(§§pop());
                                                if(_loc5_)
                                                {
                                                   if(!§§pop())
                                                   {
                                                      if(_loc5_)
                                                      {
                                                         addr122:
                                                         §§pop();
                                                         if(_loc5_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                         break;
                                                      }
                                                   }
                                                   addr168:
                                                   if(§§pop())
                                                   {
                                                      if(!(_loc4_ && Boolean(this)))
                                                      {
                                                         break;
                                                      }
                                                   }
                                                   continue;
                                                }
                                             }
                                          }
                                          addr132:
                                          §§push(§§pop() <= this.currentTimeStamp);
                                          if(_loc5_)
                                          {
                                             §§goto(addr137);
                                          }
                                          §§goto(addr177);
                                       }
                                       break;
                                    }
                                    continue;
                                 }
                                 if(§§pop())
                                 {
                                    if(_loc5_ || Boolean(_loc1_))
                                    {
                                    }
                                    §§goto(addr177);
                                 }
                                 §§goto(addr168);
                              }
                              §§pop();
                              if(!(_loc4_ && Boolean(this)))
                              {
                                 §§push(this.isConnectedToStreet);
                                 if(_loc5_)
                                 {
                                    §§push(§§pop());
                                    if(_loc4_)
                                    {
                                    }
                                    addr177:
                                    return §§pop();
                                 }
                                 §§goto(addr168);
                              }
                              break;
                           }
                           addr92:
                           §§push(§§pop() == §§pop());
                           if(!_loc4_)
                           {
                              §§goto(addr95);
                           }
                           §§goto(addr122);
                        }
                        addr90:
                        §§goto(addr92);
                        §§push(ServerPhaseTypes.PRODUCTION);
                     }
                     §§goto(addr90);
                     §§push(§§pop().phaseType);
                  }
                  §§goto(addr132);
                  §§push(_loc1_.expirationTime);
               }
               §§goto(addr89);
               §§push(_loc1_.config);
            }
            addr182:
            return false;
         }
         §§goto(addr132);
         §§push(true);
      }
      
      public function userCanAffordPlacement(param1:ConfigPlayfieldItemDTO, param2:Number, param3:Number, param4:Boolean) : Boolean
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc5_:ConfigOutputDTO = null;
         if(!_loc8_)
         {
            if(param4)
            {
            }
            §§goto(addr90);
         }
         for each(_loc5_ in param1.constructionPhases[0].listEntryOutputs)
         {
            §§push(_loc5_.resourceConfig);
            if(_loc9_)
            {
               if(!§§pop())
               {
                  continue;
               }
               if(!_loc9_)
               {
                  continue;
               }
               §§push(_loc5_.resourceConfig);
            }
            if(§§pop().type == ServerResConst.RESOURCE_VIRTUALCURRENCY)
            {
               if(_loc9_ || Boolean(param2))
               {
                  if(Math.abs(_loc5_.outputAmount) > param2)
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        return false;
                     }
                  }
               }
            }
         }
         addr90:
         return true;
      }
      
      public function set activePhases(param1:Vector.<PhaseDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this.buildingDTO.activePhases = param1;
            if(_loc3_)
            {
            }
            §§goto(addr23);
         }
         this.invalidate();
         addr23:
      }
      
      public function get isConnectedToStreet() : Boolean
      {
         return this._isConnectedToStreet;
      }
      
      public function set isConnectedToStreet(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || param1)
         {
            this._isConnectedToStreet = param1;
            if(_loc3_ || _loc2_)
            {
               this.invalidate();
            }
         }
      }
      
      public function get uprgadePhase() : PhaseDTO
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc5_)
               {
                  break;
               }
               if(_loc1_.config.phaseType == ServerPhaseTypes.UPGRADE)
               {
                  if(_loc4_ || _loc3_)
                  {
                     break;
                  }
               }
            }
            return null;
         }
         return _loc1_;
      }
      
      public function get inaugurationPhase() : ConfigPhaseDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigPhaseDTO = null;
         var _loc3_:* = configPlayfieldItemVo.constructionPhases;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_ || _loc3_)
            {
               if(_loc1_.phaseType == ServerPhaseTypes.CREATE_ACTIVATE)
               {
                  if(_loc5_ || Boolean(_loc1_))
                  {
                     return _loc1_;
                  }
               }
            }
         }
         return null;
      }
      
      public function get isReadyToInaugurate() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(!(_loc5_ && Boolean(_loc1_)))
         {
            if(this.buildingDTO != null)
            {
            }
            §§goto(addr79);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_)
               {
                  if(_loc1_)
                  {
                     if(_loc5_ && Boolean(this))
                     {
                        break;
                     }
                     if(_loc1_.config.phaseType == ServerPhaseTypes.CREATE_ACTIVATE)
                     {
                        if(!_loc5_)
                        {
                           break;
                        }
                     }
                  }
               }
               continue;
            }
            addr79:
            return false;
         }
         return true;
      }
      
      public function isReadyForNextConstructionStep() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:PhaseDTO = null;
         if(!(_loc4_ && _loc2_))
         {
            if(this.buildingDTO != null)
            {
            }
            §§goto(addr394);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(_loc4_)
               {
                  continue;
               }
               if(_loc1_ == null)
               {
                  if(!_loc5_)
                  {
                     §§goto(addr275);
                  }
                  §§push(§§findproperty(RamaCityError));
                  §§push("Phase is null in item id:");
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§push(this.buildingDTO);
                     if(!(_loc4_ && _loc3_))
                     {
                        §§push(§§pop().id);
                        if(!_loc4_)
                        {
                           §§push(§§pop() + §§pop());
                           if(_loc4_ && Boolean(this))
                           {
                           }
                           addr83:
                           §§push(this.buildingDTO);
                           if(_loc5_)
                           {
                              §§push(§§pop().configId);
                              if(_loc5_ || Boolean(_loc2_))
                              {
                              }
                              §§goto(addr123);
                           }
                        }
                        §§push(§§pop() + §§pop());
                        if(!(_loc4_ && Boolean(_loc1_)))
                        {
                           §§push(" gfxid:");
                           if(!(_loc4_ && Boolean(this)))
                           {
                              §§push(§§pop() + §§pop());
                              if(_loc5_ || Boolean(_loc2_))
                              {
                                 §§push(this.buildingDTO);
                              }
                              §§goto(addr140);
                           }
                        }
                        §§goto(addr132);
                     }
                     addr123:
                     §§push(§§pop() + §§pop());
                     if(!(_loc4_ && _loc3_))
                     {
                        addr132:
                        §§push(§§pop() + " localename:");
                        if(!(_loc4_ && _loc3_))
                        {
                           addr140:
                           §§push(LocaUtils);
                           §§push("rcl.playfielditems.name");
                           §§push("rcl.playfielditems.name.");
                           if(!_loc4_)
                           {
                              §§push(§§pop() + this.buildingDTO.config.localeId);
                           }
                           §§push(§§pop() + §§pop().getString(§§pop(),§§pop()));
                        }
                     }
                     throw new §§pop().RamaCityError(§§pop());
                     §§push(§§pop().config.gfxId);
                  }
                  §§push(" cid:");
                  if(!_loc4_)
                  {
                     §§push(§§pop() + §§pop());
                     if(!_loc4_)
                     {
                        §§goto(addr83);
                     }
                  }
                  §§goto(addr132);
               }
               else
               {
                  §§push(_loc1_.config);
                  if(_loc5_)
                  {
                     §§push(§§pop().phaseType);
                     if(_loc5_ || Boolean(_loc1_))
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc5_ || Boolean(_loc1_))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc5_)
                           {
                              §§push(§§pop());
                              if(_loc5_ || _loc3_)
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc5_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr389);
                                 }
                                 addr235:
                                 if(§§pop())
                                 {
                                    if(_loc5_ || _loc3_)
                                    {
                                       §§push(_loc1_.timeLeft);
                                       if(_loc5_ || Boolean(this))
                                       {
                                          §§push(§§pop() == 0);
                                          if(!(_loc4_ && _loc3_))
                                          {
                                             §§push(§§pop());
                                             if(_loc5_)
                                             {
                                                if(!§§pop())
                                                {
                                                   if(_loc5_ || Boolean(_loc2_))
                                                   {
                                                      §§pop();
                                                      if(!_loc4_)
                                                      {
                                                         addr275:
                                                         §§goto(addr277);
                                                      }
                                                      else
                                                      {
                                                         addr354:
                                                         §§push(_loc1_.config);
                                                      }
                                                   }
                                                   §§goto(addr389);
                                                }
                                                §§goto(addr282);
                                             }
                                          }
                                          addr351:
                                          §§pop();
                                          if(!_loc4_)
                                          {
                                             §§goto(addr354);
                                          }
                                          addr389:
                                          return §§pop();
                                          §§push(false);
                                       }
                                       addr277:
                                       §§push(_loc1_.expirationTime <= this.currentTimeStamp);
                                       if(!_loc4_)
                                       {
                                          addr282:
                                          if(§§pop())
                                          {
                                             if(_loc4_)
                                             {
                                                continue;
                                             }
                                             §§push(true);
                                             if(_loc5_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             addr291:
                                             §§push(false);
                                             if(!(_loc4_ && Boolean(this)))
                                             {
                                                §§goto(addr299);
                                             }
                                          }
                                       }
                                       return §§pop();
                                    }
                                    §§goto(addr291);
                                 }
                                 else
                                 {
                                    §§push(_loc1_.config);
                                    if(!(_loc4_ && _loc3_))
                                    {
                                       §§push(§§pop().phaseType);
                                       if(_loc5_ || Boolean(_loc1_))
                                       {
                                          addr325:
                                          §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                          if(_loc4_ && Boolean(this))
                                          {
                                          }
                                          addr359:
                                          §§push(§§pop() == §§pop());
                                          if(_loc4_ && Boolean(_loc2_))
                                          {
                                          }
                                          break;
                                       }
                                    }
                                 }
                              }
                              addr343:
                              if(!§§pop())
                              {
                                 if(!(_loc4_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr351);
                                 }
                                 break;
                              }
                           }
                           §§pop();
                           if(_loc5_)
                           {
                              §§push(_loc1_.config);
                              if(!(_loc4_ && Boolean(_loc1_)))
                              {
                                 §§push(§§pop().phaseType);
                                 if(!_loc4_)
                                 {
                                    §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                    if(_loc5_)
                                    {
                                       §§push(§§pop() == §§pop());
                                       if(!(_loc4_ && Boolean(this)))
                                       {
                                          §§goto(addr235);
                                       }
                                       addr299:
                                       return §§pop();
                                    }
                                    §§goto(addr359);
                                 }
                                 §§goto(addr325);
                              }
                           }
                           §§goto(addr291);
                        }
                        §§push(§§pop() == §§pop());
                        if(!(_loc4_ && _loc3_))
                        {
                           §§goto(addr343);
                           §§push(§§pop());
                        }
                        §§goto(addr389);
                     }
                     addr357:
                     §§goto(addr325);
                     §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                  }
                  §§goto(addr357);
                  §§push(§§pop().phaseType);
               }
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     §§push(true);
                     if(_loc5_)
                     {
                        break;
                     }
                  }
                  §§goto(addr389);
               }
               §§goto(addr351);
            }
            addr394:
            return false;
         }
         return §§pop();
      }
      
      public function get isReadyForMasteryTraitSelection() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:MasteryBonusDTO = null;
         if(!_loc2_)
         {
            §§push(this is ResidentialFieldObjectVo);
            if(!_loc2_)
            {
               addr122:
               if(§§pop())
               {
                  if(_loc3_)
                  {
                  }
                  addr45:
                  if((this as ResidentialFieldObjectVo).currentLevel == (this as ResidentialFieldObjectVo).maxLevel)
                  {
                     addr63:
                     _loc1_ = this.buildingDTO.currentMasteryBonus;
                     addr61:
                     if(!_loc2_)
                     {
                        if(_loc1_)
                        {
                           if(_loc3_ || _loc2_)
                           {
                           }
                        }
                     }
                     §§push(_loc1_.highestUnlockedBonusGroup);
                     if(!_loc2_)
                     {
                        §§push(5);
                        if(!(_loc2_ && Boolean(_loc1_)))
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc2_ && Boolean(this)))
                           {
                              if(§§pop())
                              {
                                 if(!_loc2_)
                                 {
                                    §§pop();
                                    §§goto(addr120);
                                 }
                              }
                           }
                           addr117:
                           if(§§pop())
                           {
                              if(_loc3_)
                              {
                                 §§goto(addr120);
                              }
                           }
                        }
                        §§goto(addr114);
                     }
                     addr114:
                     §§push(§§pop() == §§pop());
                     if(_loc3_)
                     {
                        §§goto(addr117);
                     }
                     addr120:
                     if(!_loc2_)
                     {
                        §§push(_loc1_.selectedBonus);
                     }
                     return true;
                     §§push(0);
                  }
               }
               §§push(false);
            }
            return §§pop();
         }
         §§push(this.buildingDTO);
         if(_loc3_ || Boolean(this))
         {
            if(§§pop() != null)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§goto(addr45);
               }
               §§goto(addr61);
            }
            §§goto(addr122);
         }
         §§goto(addr63);
      }
      
      public function get informationFloaterPhase() : ConfigPhaseDTO
      {
         return this._informationFloaterPhase;
      }
      
      public function set informationFloaterPhase(param1:ConfigPhaseDTO) : void
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc4_:ConfigOutputDTO = null;
         if(_loc9_ || Boolean(_loc3_))
         {
            if(param1 != null)
            {
               if(!(_loc10_ && Boolean(_loc2_)))
               {
                  if(param1.phaseType != ServerPhaseTypes.CREATE_ACTIVATE)
                  {
                     this._informationFloaterPhase = param1;
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        addr169:
                     }
                  }
               }
            }
            else
            {
               this._informationFloaterPhase = null;
            }
            return;
         }
         var _loc5_:int = 0;
         var _loc6_:* = configPlayfieldItemVo.activePhases;
         while(true)
         {
            for each(_loc2_ in _loc6_)
            {
               if(_loc9_ || Boolean(this))
               {
                  if(_loc2_.phaseType != ServerPhaseTypes.ACTIVATION)
                  {
                     continue;
                  }
               }
               _loc3_ = param1.clone();
               if(!_loc10_)
               {
                  var _loc7_:int = 0;
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     for each(_loc4_ in _loc2_.listEntryOutputs)
                     {
                        if(_loc9_)
                        {
                           _loc3_.listEntryOutputs.push(_loc4_);
                        }
                     }
                  }
                  if(_loc10_ && Boolean(_loc3_))
                  {
                  }
                  break;
               }
               this._informationFloaterPhase = _loc3_;
               if(!(_loc10_ && Boolean(this)))
               {
                  break;
               }
               continue;
            }
            if(!(_loc10_ && Boolean(this)))
            {
               this._informationFloaterPhase = param1;
               if(_loc9_ || Boolean(_loc3_))
               {
               }
            }
            §§goto(addr169);
         }
      }
      
      public function get informationFloaterCustomText() : String
      {
         return this._informationFloaterCustomText;
      }
      
      public function set informationFloaterCustomText(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._informationFloaterCustomText = param1;
         }
      }
      
      public function get useIcons() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            §§push(this.buildingDTO);
            if(!_loc2_)
            {
               §§push(§§pop() == null);
               if(_loc1_ || _loc2_)
               {
                  §§push(!§§pop());
                  if(_loc2_)
                  {
                  }
                  addr72:
                  if(§§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§push(false);
                        if(_loc1_ || _loc2_)
                        {
                           §§goto(addr88);
                        }
                     }
                     §§goto(addr91);
                  }
                  addr89:
                  addr91:
                  return §§pop();
                  §§push(this._useIcons);
               }
               if(§§pop())
               {
                  if(!_loc2_)
                  {
                     §§pop();
                     if(_loc2_ && _loc2_)
                     {
                     }
                     §§goto(addr89);
                  }
                  §§goto(addr69);
               }
               §§goto(addr72);
            }
            addr57:
            §§push(§§pop().emergencyDTO == null);
            if(!_loc2_)
            {
               addr69:
               §§push(!§§pop());
               if(_loc1_)
               {
               }
               addr88:
               return §§pop();
            }
            §§goto(addr72);
         }
         §§goto(addr57);
         §§push(this.buildingDTO);
      }
      
      public function set useIcons(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._useIcons = param1;
         }
      }
      
      public function getConstructionInstantFinishCost() : Number
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:int = 0;
         for each(_loc1_ in this.activePhases)
         {
            if(_loc7_)
            {
               §§push(_loc1_.config);
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  §§push(§§pop().phaseType);
                  if(_loc7_)
                  {
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                     if(_loc7_)
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc7_)
                        {
                           §§push(§§pop());
                           if(!_loc8_)
                           {
                              if(!§§pop())
                              {
                                 if(_loc7_ || Boolean(_loc3_))
                                 {
                                    §§pop();
                                    if(_loc7_ || Boolean(this))
                                    {
                                       §§push(_loc1_.config);
                                       if(!(_loc8_ && Boolean(_loc2_)))
                                       {
                                          §§push(§§pop().phaseType);
                                          if(_loc8_ && Boolean(_loc3_))
                                          {
                                          }
                                          addr169:
                                          if(§§pop() != ServerPhaseTypes.MYSTERY_CONSTRUCTION)
                                          {
                                             continue;
                                          }
                                          if(!_loc7_)
                                          {
                                             continue;
                                          }
                                       }
                                    }
                                    var _loc5_:int = 0;
                                    if(_loc7_ || Boolean(this))
                                    {
                                       var _loc6_:* = _loc1_.config.instantFinshOutput;
                                       loop1:
                                       while(true)
                                       {
                                          for each(_loc2_ in _loc6_)
                                          {
                                             if(_loc7_)
                                             {
                                                §§push(_loc2_.resourceConfig);
                                                if(_loc7_)
                                                {
                                                   if(§§pop() == null)
                                                   {
                                                      continue loop1;
                                                   }
                                                   if(!_loc7_)
                                                   {
                                                      continue loop1;
                                                   }
                                                }
                                                addr205:
                                                if(§§pop().type == ServerResConst.RESOURCE_REALCURRENCY)
                                                {
                                                   if(!(_loc8_ && Boolean(_loc3_)))
                                                   {
                                                      break loop1;
                                                   }
                                                }
                                                continue loop1;
                                             }
                                             §§goto(addr205);
                                             §§push(_loc2_.resourceConfig);
                                          }
                                       }
                                       return Math.abs(_loc2_.outputAmount);
                                    }
                                    continue;
                                 }
                                 addr152:
                                 if(!§§pop())
                                 {
                                    if(!_loc8_)
                                    {
                                       addr155:
                                       §§pop();
                                       if(_loc8_ && Boolean(_loc3_))
                                       {
                                          continue;
                                       }
                                    }
                                 }
                                 §§goto(addr169);
                              }
                              addr106:
                              §§push(§§pop());
                              if(_loc8_)
                              {
                              }
                              §§goto(addr152);
                           }
                           if(!§§pop())
                           {
                              if(_loc7_)
                              {
                              }
                              §§goto(addr155);
                           }
                           §§goto(addr152);
                        }
                        §§pop();
                        if(_loc8_ && Boolean(this))
                        {
                           continue;
                        }
                        §§push(_loc1_.config);
                        if(!_loc8_)
                        {
                           §§push(§§pop().phaseType);
                           if(!(_loc8_ && Boolean(_loc2_)))
                           {
                              §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                              if(!_loc8_)
                              {
                                 §§push(§§pop() == §§pop());
                                 if(!(_loc8_ && Boolean(_loc3_)))
                                 {
                                    §§goto(addr152);
                                 }
                                 §§goto(addr155);
                              }
                           }
                           §§goto(addr169);
                        }
                     }
                     addr98:
                     §§push(§§pop() == §§pop());
                     if(!(_loc8_ && Boolean(_loc1_)))
                     {
                        §§goto(addr106);
                     }
                     §§goto(addr155);
                  }
                  §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                  if(_loc7_ || Boolean(this))
                  {
                     §§goto(addr98);
                  }
                  §§goto(addr169);
               }
               addr165:
               §§goto(addr169);
               §§push(§§pop().phaseType);
            }
            §§goto(addr165);
            §§push(_loc1_.config);
         }
         return 0;
      }
      
      public function isUnderConstruction() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:int = 0;
         var _loc3_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(_loc1_.config);
                  if(_loc4_ || Boolean(this))
                  {
                     §§push(§§pop().phaseType);
                     if(_loc4_)
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§pop());
                              if(_loc4_ || Boolean(_loc2_))
                              {
                                 if(!§§pop())
                                 {
                                    addr121:
                                    if(_loc4_)
                                    {
                                       §§pop();
                                       if(_loc5_ && _loc3_)
                                       {
                                       }
                                       addr124:
                                       §§push(_loc1_.config);
                                       if(!_loc5_)
                                       {
                                          addr128:
                                          §§push(§§pop().phaseType);
                                          if(_loc4_ || Boolean(_loc1_))
                                          {
                                          }
                                          addr189:
                                          §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                                          if(!(_loc5_ && _loc3_))
                                          {
                                             addr223:
                                             §§push(§§pop() == §§pop());
                                             if(_loc4_)
                                             {
                                                addr202:
                                                if(!§§pop())
                                                {
                                                   if(_loc4_)
                                                   {
                                                      addr205:
                                                      §§pop();
                                                      addr231:
                                                      if(_loc4_)
                                                      {
                                                         addr215:
                                                         §§push(_loc1_.config);
                                                      }
                                                      §§push(true);
                                                      break;
                                                   }
                                                }
                                             }
                                             if(!§§pop())
                                             {
                                                continue;
                                             }
                                             if(_loc5_ && Boolean(_loc2_))
                                             {
                                                continue;
                                             }
                                             §§goto(addr231);
                                          }
                                          addr220:
                                          §§push(§§pop() == §§pop());
                                          if(_loc4_)
                                          {
                                             §§goto(addr223);
                                          }
                                          break;
                                       }
                                       §§goto(addr220);
                                       §§push(§§pop().phaseType);
                                       §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                                    }
                                    §§pop();
                                    if(!_loc5_)
                                    {
                                       §§goto(addr124);
                                    }
                                    §§goto(addr215);
                                 }
                                 addr108:
                                 §§push(§§pop());
                                 if(_loc4_)
                                 {
                                 }
                                 §§goto(addr202);
                              }
                              if(!§§pop())
                              {
                                 if(!_loc5_)
                                 {
                                    §§goto(addr121);
                                 }
                              }
                              addr148:
                              §§push(§§pop());
                              if(!(_loc5_ && _loc3_))
                              {
                                 if(!§§pop())
                                 {
                                    if(_loc4_ || Boolean(_loc1_))
                                    {
                                    }
                                    §§goto(addr205);
                                 }
                              }
                              §§goto(addr202);
                           }
                           addr164:
                           §§pop();
                           if(_loc5_ && Boolean(_loc1_))
                           {
                              continue;
                           }
                           §§push(_loc1_.config);
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§pop().phaseType);
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§goto(addr189);
                              }
                           }
                           §§goto(addr124);
                        }
                        addr145:
                        §§push(§§pop() == §§pop());
                        if(_loc4_)
                        {
                           §§goto(addr148);
                        }
                        §§goto(addr223);
                     }
                     §§push(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
                     if(_loc4_ || Boolean(this))
                     {
                        §§goto(addr145);
                     }
                     §§goto(addr189);
                  }
                  addr88:
                  §§push(§§pop().phaseType);
                  if(_loc4_)
                  {
                     §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        §§push(§§pop() == §§pop());
                        if(_loc4_ || Boolean(this))
                        {
                           §§goto(addr108);
                        }
                        §§goto(addr164);
                     }
                     §§goto(addr223);
                  }
                  §§goto(addr189);
               }
               §§push(_loc1_.config);
               if(!_loc5_)
               {
                  §§goto(addr88);
               }
               §§goto(addr128);
            }
            return false;
         }
         return §§pop();
      }
      
      public function set hideIconsForMoveMode(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._hideIconsForMoveMode = param1;
         }
      }
      
      public function get currentMode() : String
      {
         return this._currentApplicationMode;
      }
      
      public function get hideIconsForMoveMode() : Boolean
      {
         return this._hideIconsForMoveMode;
      }
      
      public function get userInteractionLocked() : Boolean
      {
         return this._userInteractionLocked;
      }
      
      public function set userInteractionLocked(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._userInteractionLocked = param1;
         }
      }
      
      public function set iconOffset(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._iconOffset = param1;
         }
      }
      
      public function get iconOffset() : Point
      {
         return this._iconOffset;
      }
      
      public function set baseIconOffset(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._baseIconOffset = param1;
         }
      }
      
      public function get baseIconOffset() : Point
      {
         return this._baseIconOffset;
      }
      
      public function set constructionIconOffset(param1:Point) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._constructionIconOffset = param1;
         }
      }
      
      public function get constructionIconOffset() : Point
      {
         return this._constructionIconOffset;
      }
      
      public function set placementIconOffset(param1:Point) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._placementIconOffset = param1;
         }
      }
      
      public function get placementIconOffset() : Point
      {
         return this._placementIconOffset;
      }
      
      public function get percentageOfRemainingTimer() : Number
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         var _loc2_:* = NaN;
         var _loc3_:* = NaN;
         if(_loc6_)
         {
            §§push(this.isConnectedToStreet);
            if(_loc6_ || Boolean(_loc1_))
            {
               §§push(§§pop());
               if(_loc6_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!_loc7_)
                     {
                        §§pop();
                        if(!_loc7_)
                        {
                           §§push(this.isUnderConstruction());
                           if(_loc7_)
                           {
                           }
                        }
                     }
                  }
               }
               §§goto(addr51);
            }
            addr51:
            if(!§§pop())
            {
            }
            return -1;
            §§push(§§pop());
         }
         var _loc4_:int = 0;
         var _loc5_:* = this.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc5_)
            {
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§push(_loc1_.config);
                  if(_loc6_ || Boolean(this))
                  {
                     addr123:
                     §§push(§§pop().phaseType);
                     if(!(_loc7_ && Boolean(this)))
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc6_ || Boolean(_loc3_))
                        {
                           §§push(§§pop() == §§pop());
                           if(_loc6_ || Boolean(_loc1_))
                           {
                              if(!§§pop())
                              {
                                 if(_loc6_)
                                 {
                                 }
                              }
                              addr126:
                              if(§§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    §§push(_loc1_.expirationTime);
                                    if(_loc6_ || Boolean(_loc3_))
                                    {
                                       addr168:
                                       §§push(this.currentTimeStamp);
                                       if(!_loc7_)
                                       {
                                          §§push(§§pop() - §§pop());
                                          if(!(_loc7_ && Boolean(_loc1_)))
                                          {
                                             §§push(§§pop());
                                             if(!(_loc7_ && Boolean(_loc1_)))
                                             {
                                                _loc2_ = §§pop();
                                                if(_loc6_)
                                                {
                                                }
                                                addr199:
                                                §§push(_loc3_);
                                                break;
                                             }
                                          }
                                          break;
                                       }
                                       §§push(§§pop() / §§pop());
                                       if(_loc6_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr191:
                                       _loc3_ = §§pop();
                                       if(_loc7_ && Boolean(this))
                                       {
                                          continue;
                                       }
                                       §§goto(addr199);
                                    }
                                    §§push(§§pop());
                                    if(!(_loc7_ && Boolean(_loc1_)))
                                    {
                                       §§goto(addr191);
                                    }
                                    break;
                                 }
                              }
                              continue;
                           }
                           §§pop();
                           if(!_loc7_)
                           {
                              §§push(_loc1_.config);
                           }
                           §§goto(addr199);
                        }
                        addr125:
                        §§goto(addr126);
                        §§push(§§pop() == §§pop());
                     }
                     §§goto(addr125);
                     §§push(ServerPhaseTypes.MYSTERY_CONSTRUCTION);
                  }
                  §§goto(addr123);
                  §§push(§§pop().phaseType);
               }
               §§push(_loc2_);
               if(_loc6_)
               {
                  §§goto(addr168);
                  §§push(_loc1_.config.durationConfig.duration);
               }
               break;
            }
            §§goto(addr51);
         }
         return §§pop();
      }
      
      public function set currentApplicationMode(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._currentApplicationMode = param1;
         }
      }
      
      public function get emergencyState() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || _loc1_)
         {
            §§push(this.buildingDTO);
            if(_loc1_ || _loc2_)
            {
               if(§§pop())
               {
                  if(_loc1_)
                  {
                     §§push(this.buildingDTO);
                     if(_loc2_)
                     {
                     }
                     §§goto(addr65);
                  }
               }
               §§goto(addr67);
            }
            §§push(§§pop().emergencyDTO);
            if(!_loc2_)
            {
               if(§§pop() != null)
               {
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               addr67:
               return null;
            }
            §§goto(addr65);
         }
         addr65:
         this.buildingDTO;
         return §§pop().emergencyDTO.status;
      }
      
      public function get emergencyInProgress() : Boolean
      {
         return this._emergencyInProgress;
      }
      
      public function set emergencyInProgress(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && param1))
         {
            clearInterval(this._emergencyProgressInterval);
            if(!_loc2_)
            {
               §§push(RandomUtilities.isEqual(param1,this._emergencyInProgress));
               if(!_loc2_)
               {
                  if(!§§pop())
                  {
                     if(_loc3_)
                     {
                        this._emergencyInProgress = param1;
                        if(_loc2_)
                        {
                        }
                     }
                     dispatchEvent(new Event(EMERGENCY_PROGRESS_CHANGED));
                     if(_loc2_)
                     {
                     }
                  }
               }
               addr65:
               if(§§pop())
               {
                  if(!(_loc2_ && param1))
                  {
                     this._emergencyProgressInterval = setInterval(this.onEmergencyProgressDone,10000);
                  }
               }
            }
            return;
         }
         §§goto(addr65);
         §§push(this._emergencyInProgress);
      }
      
      private function onEmergencyProgressDone() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && Boolean(this)))
         {
            this.emergencyInProgress = false;
         }
      }
      
      public function hasEmergency() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         §§push(this.emergencyState == null);
         if(!_loc1_)
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function interactionBlockedByEmergency() : Boolean
      {
         return this.emergencyState == EmergencyConstants.EMERGENCY_STATUS_STARTED;
      }
      
      public function get isRestrictedByGround() : Boolean
      {
         return this._isRestrictedByGround;
      }
      
      public function set isRestrictedByGround(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._isRestrictedByGround = param1;
         }
      }
      
      public function get isBlockedByBoulder() : Boolean
      {
         return this._isBlockedByBoulder;
      }
      
      public function set isBlockedByBoulder(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && param1))
         {
            this._isBlockedByBoulder = param1;
         }
      }
      
      public function get isBlockedByObject() : Boolean
      {
         return this._isBlockedByObject;
      }
      
      public function set isBlockedByObject(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._isBlockedByObject = param1;
         }
      }
      
      public function get terrainTypeNeeded() : String
      {
         return this._terrainTypeNeeded;
      }
      
      public function set terrainTypeNeeded(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._terrainTypeNeeded = param1;
         }
      }
      
      public function get happinessModifier() : Number
      {
         return this._happinessModifier;
      }
      
      public function set happinessModifier(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._happinessModifier = param1;
         }
      }
      
      public function get energyModifier() : Number
      {
         return this._energyModifier;
      }
      
      public function set energyModifier(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._energyModifier = param1;
         }
      }
      
      public function get doubleBonusDayModifier() : Number
      {
         return this._doubleBonusDayModifier;
      }
      
      public function set doubleBonusDayModifier(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._doubleBonusDayModifier = param1;
         }
      }
      
      public function get isExpansionObject() : Boolean
      {
         return this._isExpansionObject;
      }
      
      public function set isExpansionObject(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._isExpansionObject = param1;
         }
      }
      
      public function set expansionObject(param1:ExpansionFieldObject) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._expansionObject = param1;
         }
      }
      
      public function get expansionObject() : ExpansionFieldObject
      {
         return this._expansionObject;
      }
   }
}

