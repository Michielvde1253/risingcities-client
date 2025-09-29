package net.bigpoint.cityrama.model.inventory.vo
{
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.inventory.PlayfieldItemInventoryViewProxy;
   import net.bigpoint.cityrama.model.server.vo.server.BuildingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.DecorationVo;
   import net.bigpoint.cityrama.model.server.vo.server.PhaseDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.RandomUtilities;
   
   public class InventoryPlayfieldItemVo
   {
      public static const BLOCKED_CONSTRUCTION:String = "BLOCKED_CONSTRUCTION";
      
      public static const BLOCKED_EMERGENCY:String = "BLOCKED_EMERGENCY";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc2_))
      {
         BLOCKED_CONSTRUCTION = "BLOCKED_CONSTRUCTION";
         if(!_loc1_)
         {
            BLOCKED_EMERGENCY = "BLOCKED_EMERGENCY";
            if(_loc2_ || InventoryPlayfieldItemVo)
            {
            }
         }
         §§goto(addr46);
      }
      
      public static const BLOCKED_TYPE:String = "BLOCKED_TYPE";
      
      addr46:
      
      private var _buildingDTO:BuildingDTO;
      
      private var _decorationVo:DecorationVo;
      
      private var _improvementVector:Vector.<BriskDynaVo>;
      
      private var _canBePlacedOnCurrentPlayfield:Boolean;
      
      private var _blockedReason:String = "";
      
      public function InventoryPlayfieldItemVo()
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            super();
         }
      }
      
      public function get buildingDTO() : BuildingDTO
      {
         return this._buildingDTO;
      }
      
      public function set buildingDTO(param1:BuildingDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc2_)
         {
            this._buildingDTO = param1;
         }
      }
      
      public function get decorationVo() : DecorationVo
      {
         return this._decorationVo;
      }
      
      public function set decorationVo(param1:DecorationVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._decorationVo = param1;
         }
      }
      
      private function get residentType() : String
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(_loc4_ || _loc2_)
         {
            §§push(this._buildingDTO);
            if(_loc4_ || _loc2_)
            {
               §§goto(addr106);
            }
            if(!§§pop().activePhases)
            {
            }
            §§goto(addr106);
         }
         var _loc2_:int = 0;
         var _loc3_:* = this._buildingDTO.activePhases;
         while(true)
         {
            for each(_loc1_ in _loc3_)
            {
               if(!(_loc5_ && _loc3_))
               {
                  §§push(_loc1_.config);
                  if(_loc5_ && _loc3_)
                  {
                     break;
                  }
                  if(§§pop().phaseType == ServerPhaseTypes.RESIDENT)
                  {
                     if(_loc4_)
                     {
                        §§push(_loc1_.config);
                        break;
                     }
                  }
               }
               continue;
            }
            addr106:
            if(§§pop())
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  §§push(this._buildingDTO);
               }
            }
            return "";
         }
         return §§pop().listEntryOutputs[0].resourceConfig.type;
      }
      
      public function get residentGfx() : BriskDynaVo
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            if(this.residentType != "")
            {
            }
            §§goto(addr138);
         }
         var _loc1_:* = this.residentType;
         if(!(_loc2_ && _loc3_))
         {
            §§push(ServerResConst.RESOURCE_ACADEMICS);
            if(!_loc2_)
            {
               §§push(_loc1_);
               if(_loc3_ || Boolean(_loc1_))
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc2_)
                     {
                        addr120:
                        §§push(1);
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  else
                  {
                     §§push(ServerResConst.RESOURCE_RICHMEN);
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr126:
                     §§push(_loc1_);
                  }
                  addr136:
                  switch(§§pop())
                  {
                     case 0:
                        return new BriskDynaVo("gui_ui_inventory","residents_students");
                     case 1:
                        return new BriskDynaVo("gui_ui_inventory","residents_richmen");
                     case 2:
                        return new BriskDynaVo("gui_ui_inventory","residents_worker");
                     default:
                        addr138:
                        return null;
                  }
               }
               addr127:
               if(§§pop() === §§pop())
               {
                  addr128:
                  §§push(2);
                  if(!_loc2_)
                  {
                     addr131:
                  }
               }
               else
               {
                  §§push(3);
               }
               §§goto(addr136);
            }
            §§push(_loc1_);
            if(!_loc2_)
            {
               if(§§pop() === §§pop())
               {
                  if(_loc3_ || Boolean(_loc1_))
                  {
                     §§goto(addr120);
                  }
                  §§goto(addr136);
               }
               else
               {
                  §§goto(addr126);
                  §§push(ServerResConst.RESOURCE_WORKERS);
               }
               §§goto(addr128);
            }
            §§goto(addr127);
         }
         §§push(0);
         if(!_loc3_)
         {
            §§goto(addr131);
         }
         §§goto(addr136);
      }
      
      public function get bgGfxVo() : BriskDynaVo
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this.configItem);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                  }
                  §§goto(addr59);
               }
               §§goto(addr64);
            }
            addr43:
            if(§§pop().specialHighlighting)
            {
               if(_loc1_)
               {
                  return new BriskDynaVo("gui_ui_inventory","bg_playfieldItem_gold");
               }
               addr64:
               return null;
            }
            addr59:
            return new BriskDynaVo("gui_ui_inventory","bg_playfieldItem_blue");
         }
         §§goto(addr43);
         §§push(this.configItem);
      }
      
      public function get improvementGfx() : Vector.<BriskDynaVo>
      {
         return this._improvementVector;
      }
      
      public function get configItem() : ConfigPlayfieldItemDTO
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._decorationVo);
            if(!(_loc1_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_ || _loc1_)
                  {
                     §§push(this._decorationVo);
                  }
               }
               §§push(this._buildingDTO);
               if(_loc2_ || _loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  return null;
               }
               §§goto(addr77);
            }
            return §§pop().config;
         }
         addr77:
         this._buildingDTO;
         return §§pop().config;
      }
      
      public function set improvementVector(param1:Vector.<BriskDynaVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._improvementVector = param1;
         }
      }
      
      public function get canBePlacedOnCurrentPlayfield() : Boolean
      {
         return this._canBePlacedOnCurrentPlayfield;
      }
      
      public function set canBePlacedOnCurrentPlayfield(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._canBePlacedOnCurrentPlayfield = param1;
         }
      }
      
      public function get itemId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_ || Boolean(this))
         {
            §§push(this.buildingDTO);
            if(_loc1_ || Boolean(this))
            {
               if(§§pop())
               {
                  §§goto(addr79);
               }
            }
            §§push(§§pop().id);
            if(!_loc2_)
            {
               return §§pop();
            }
            §§goto(addr79);
         }
         §§push(this.decorationVo);
         if(_loc1_ || _loc1_)
         {
            if(§§pop())
            {
               if(!(_loc2_ && Boolean(this)))
               {
                  §§push(this.decorationVo);
               }
            }
            return -1;
         }
         addr79:
         if(_loc1_ || Boolean(this))
         {
            §§push(this.buildingDTO);
         }
         §§pop().id;
         return §§pop();
      }
      
      public function get playfieldItemGfxVo() : BriskDynaVo
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            if(this.decorationVo)
            {
               if(_loc2_)
               {
                  §§push(§§findproperty(BriskDynaVo));
                  §§push(RandomUtilities.getLibFromGFx(this.itemGfxId));
                  §§push("FieldItem_");
                  if(_loc2_)
                  {
                     §§push(§§pop() + this.itemGfxId);
                     if(_loc2_ || _loc1_)
                     {
                     }
                     §§goto(addr41);
                  }
                  addr41:
                  return new §§pop().BriskDynaVo(§§pop(),§§pop());
                  §§push(§§pop() + "_level1_big");
               }
            }
         }
         if(this.buildingDTO)
         {
            if(_loc2_)
            {
               §§push(§§findproperty(BriskDynaVo));
               §§push(RandomUtilities.getLibFromGFx(this.itemGfxId));
               §§push("FieldItem_");
               if(_loc2_ || Boolean(this))
               {
                  §§push(this.itemGfxId);
                  if(_loc2_)
                  {
                     §§push(§§pop() + §§pop());
                     if(_loc1_ && _loc2_)
                     {
                     }
                     §§goto(addr117);
                  }
                  §§goto(addr105);
               }
               §§push("_level");
               if(_loc2_)
               {
                  §§push(§§pop() + §§pop());
                  if(!_loc1_)
                  {
                     §§push(this.buildingDTO.buildingLevel);
                     if(!(_loc1_ && _loc1_))
                     {
                        §§goto(addr105);
                     }
                     addr105:
                     §§push(§§pop() + (§§pop() + 1));
                     if(_loc2_ || _loc2_)
                     {
                        addr115:
                        §§push(§§pop() + "_big");
                     }
                     addr117:
                     return new §§pop().BriskDynaVo(§§pop(),§§pop());
                  }
               }
               §§goto(addr115);
            }
         }
         return null;
      }
      
      public function get isBlocked() : Boolean
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc1_:PhaseDTO = null;
         if(_loc4_ || _loc2_)
         {
            if(this.sortCategory == "")
            {
               if(_loc5_)
               {
               }
               addr63:
               this._blockedReason = BLOCKED_EMERGENCY;
               if(_loc4_)
               {
                  §§goto(addr69);
               }
               else
               {
                  §§goto(addr70);
               }
            }
            else
            {
               §§push(this.buildingDTO);
               if(_loc4_ || Boolean(this))
               {
                  if(§§pop())
                  {
                     if(!(_loc5_ && _loc3_))
                     {
                        addr57:
                        §§push(this.buildingDTO);
                     }
                     §§goto(addr70);
                  }
                  §§goto(addr201);
               }
            }
            if(§§pop().emergencyDTO)
            {
               if(!_loc5_)
               {
                  §§goto(addr63);
               }
            }
            addr70:
            var _loc2_:int = 0;
            var _loc3_:* = this.buildingDTO.activePhases;
            while(true)
            {
               for each(_loc1_ in _loc3_)
               {
                  if(!_loc5_)
                  {
                     §§push(_loc1_.config);
                     if(_loc4_)
                     {
                        §§push(§§pop().phaseType);
                        if(_loc4_)
                        {
                           addr179:
                           §§push(ServerPhaseTypes.CREATE_ACTIVATE);
                           if(_loc4_ || Boolean(this))
                           {
                              §§push(§§pop() == §§pop());
                              if(!(_loc5_ && Boolean(this)))
                              {
                                 §§push(§§pop());
                                 if(!_loc5_)
                                 {
                                    if(!§§pop())
                                    {
                                       addr164:
                                       if(_loc4_)
                                       {
                                          §§pop();
                                          if(!_loc5_)
                                          {
                                             §§push(_loc1_.config);
                                             if(_loc5_ && Boolean(this))
                                             {
                                             }
                                             addr169:
                                             §§push(§§pop().phaseType);
                                          }
                                       }
                                       §§pop();
                                       if(!_loc4_)
                                       {
                                          continue;
                                       }
                                    }
                                 }
                                 addr156:
                                 if(!§§pop())
                                 {
                                    if(!(_loc5_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr164);
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!(_loc5_ && Boolean(_loc1_)))
                                    {
                                       this._blockedReason = BLOCKED_CONSTRUCTION;
                                       if(!_loc4_)
                                       {
                                          continue;
                                       }
                                    }
                                    §§push(true);
                                    break;
                                 }
                                 continue;
                              }
                              addr155:
                              §§goto(addr156);
                              §§push(§§pop());
                           }
                           §§push(§§pop() == §§pop());
                           if(_loc4_)
                           {
                              §§goto(addr156);
                           }
                           break;
                        }
                        addr170:
                        §§goto(addr179);
                        §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                     }
                     §§push(§§pop().phaseType);
                     if(!_loc5_)
                     {
                        §§push(ServerPhaseTypes.CREATE_CONSTRUCTION);
                        if(_loc4_ || Boolean(_loc1_))
                        {
                           §§push(§§pop() == §§pop());
                           if(!(_loc5_ && _loc3_))
                           {
                              §§goto(addr155);
                           }
                           §§goto(addr164);
                        }
                        §§goto(addr179);
                     }
                     §§goto(addr170);
                  }
                  §§goto(addr169);
                  §§push(_loc1_.config);
               }
               addr201:
               return false;
            }
            return §§pop();
         }
         this._blockedReason = BLOCKED_TYPE;
         if(!_loc5_)
         {
            §§push(true);
            if(!_loc5_)
            {
               return §§pop();
            }
         }
         else
         {
            §§goto(addr57);
         }
         addr69:
         return true;
      }
      
      public function get sortCategory() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.configItem);
            if(!_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_)
                  {
                     §§push(this.configItem);
                     if(_loc2_ || _loc2_)
                     {
                        if(§§pop().tags.indexOf(ServerTagConstants.RESIDENTIAL) != -1)
                        {
                           if(!_loc1_)
                           {
                              §§push(ServerTagConstants.RESIDENTIAL);
                              if(!(_loc1_ && Boolean(this)))
                              {
                                 return §§pop();
                              }
                           }
                           else
                           {
                              addr305:
                              §§push(this.configItem);
                           }
                           §§goto(addr326);
                        }
                        else
                        {
                           §§push(this.configItem);
                           if(!(_loc1_ && _loc1_))
                           {
                              if(§§pop().tags.indexOf(ServerTagConstants.SHOP) != -1)
                              {
                                 if(_loc2_)
                                 {
                                    §§push(ServerTagConstants.SHOP);
                                    if(_loc2_)
                                    {
                                       return §§pop();
                                    }
                                 }
                                 else
                                 {
                                    addr150:
                                    §§push(ServerTagConstants.DECORATION);
                                    if(_loc1_ && _loc1_)
                                    {
                                    }
                                 }
                                 return §§pop();
                              }
                              §§push(this.configItem);
                              if(_loc1_)
                              {
                              }
                              addr173:
                              §§push(§§pop().tags.indexOf(ServerTagConstants.POLICE_DEPARTMENT) == -1);
                              if(_loc2_ || Boolean(this))
                              {
                                 §§push(!§§pop());
                                 if(_loc2_ || Boolean(this))
                                 {
                                    addr194:
                                    §§push(§§pop());
                                    if(!_loc1_)
                                    {
                                       if(!§§pop())
                                       {
                                          addr263:
                                          if(_loc2_)
                                          {
                                             §§pop();
                                             if(_loc1_)
                                             {
                                             }
                                             addr266:
                                             §§push(this.configItem);
                                             if(_loc2_)
                                             {
                                                addr270:
                                                §§push(§§pop().tags.indexOf(ServerTagConstants.SCHOOL) == -1);
                                                if(!(_loc1_ && _loc1_))
                                                {
                                                   addr295:
                                                   §§push(!§§pop());
                                                   if(!_loc1_)
                                                   {
                                                      addr286:
                                                      §§push(§§pop());
                                                   }
                                                   §§pop();
                                                   if(_loc2_)
                                                   {
                                                      §§goto(addr305);
                                                   }
                                                }
                                                addr320:
                                                §§push(!§§pop());
                                             }
                                          }
                                          §§pop();
                                          if(!_loc1_)
                                          {
                                             §§goto(addr266);
                                          }
                                       }
                                    }
                                    addr287:
                                    if(!§§pop())
                                    {
                                       if(_loc2_ || _loc1_)
                                       {
                                          §§goto(addr295);
                                       }
                                    }
                                 }
                                 addr218:
                                 §§push(§§pop());
                                 if(_loc2_)
                                 {
                                    if(!§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          §§pop();
                                          if(_loc2_)
                                          {
                                             §§push(this.configItem);
                                             if(!_loc1_)
                                             {
                                                addr231:
                                                §§push(§§pop().tags.indexOf(ServerTagConstants.FIRE_DEPARTMENT) == -1);
                                                if(_loc2_ || _loc2_)
                                                {
                                                }
                                             }
                                          }
                                          §§goto(addr305);
                                       }
                                    }
                                    addr252:
                                    §§push(§§pop());
                                    if(_loc1_)
                                    {
                                    }
                                    §§goto(addr287);
                                 }
                                 addr255:
                                 if(!§§pop())
                                 {
                                    if(!(_loc1_ && _loc2_))
                                    {
                                       §§goto(addr263);
                                    }
                                    §§goto(addr295);
                                 }
                                 §§goto(addr286);
                              }
                              §§push(!§§pop());
                              if(!(_loc1_ && _loc2_))
                              {
                                 §§goto(addr252);
                              }
                              §§goto(addr263);
                              §§goto(addr326);
                           }
                           §§push(§§pop().tags.indexOf(ServerTagConstants.DECORATION) == -1);
                           if(!(_loc1_ && Boolean(this)))
                           {
                              §§push(!§§pop());
                              if(_loc2_ || _loc2_)
                              {
                                 §§push(§§pop());
                                 if(!(_loc1_ && _loc1_))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          §§pop();
                                          if(_loc2_)
                                          {
                                          }
                                          §§goto(addr150);
                                       }
                                    }
                                    addr147:
                                    if(§§pop())
                                    {
                                       if(_loc2_)
                                       {
                                          §§goto(addr150);
                                       }
                                       else
                                       {
                                          §§goto(addr305);
                                       }
                                    }
                                    else
                                    {
                                       §§push(this.configItem);
                                       if(_loc2_)
                                       {
                                          §§goto(addr173);
                                       }
                                       §§goto(addr231);
                                    }
                                 }
                                 §§goto(addr255);
                              }
                              §§goto(addr194);
                           }
                           §§goto(addr286);
                        }
                        if(§§pop())
                        {
                           if(!_loc1_)
                           {
                              addr326:
                              return §§pop();
                              §§push(PlayfieldItemInventoryViewProxy.CATEGORY_EMERGENCY_INVENTORY);
                           }
                        }
                     }
                  }
                  §§push(this.configItem);
                  if(_loc2_)
                  {
                     §§push(§§pop().tags.indexOf(ServerTagConstants.HOSPITAL) == -1);
                     if(!_loc1_)
                     {
                        §§push(!§§pop());
                        if(_loc2_)
                        {
                           §§goto(addr218);
                        }
                        §§goto(addr173);
                     }
                     §§goto(addr320);
                  }
               }
               return "";
            }
            §§push(§§pop().tags.indexOf(ServerTagConstants.SECURITY_DEVICE) == -1);
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr320);
            }
            §§goto(addr321);
         }
         §§push(this.configItem);
         if(!(_loc1_ && _loc1_))
         {
            §§push(§§pop().tags.indexOf(ServerTagConstants.SECURITY_DEVICE) == -1);
            if(_loc2_ || _loc1_)
            {
               §§goto(addr147);
            }
            §§goto(addr173);
         }
         §§goto(addr270);
      }
      
      public function get itemGfxId() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§push(this.decorationVo);
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  §§goto(addr76);
               }
               addr74:
               addr76:
               return _loc1_ ? this.decorationVo : this.buildingDTO;
               §§push(§§pop().config.gfxId);
            }
            §§push(§§pop().config.gfxId);
            if(!_loc2_)
            {
               return §§pop();
            }
            §§goto(addr76);
         }
         §§push(this.buildingDTO);
         if(_loc1_ || _loc1_)
         {
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§goto(addr72);
               }
            }
            return 0;
         }
         §§goto(addr74);
      }
      
      public function get itemLocaleId() : String
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc2_)
         {
            §§push(this.decorationVo);
            if(_loc2_)
            {
               §§goto(addr72);
            }
            §§push(§§pop().config.localeId);
            if(_loc2_)
            {
               return §§pop();
            }
            addr72:
            if(§§pop())
            {
               if(!(_loc1_ && _loc1_))
               {
                  return this.decorationVo;
               }
               else
               {
                  §§goto(addr73);
               }
            }
            else
            {
               §§push(this.buildingDTO);
               if(!_loc1_)
               {
                  if(§§pop())
                  {
                     if(_loc1_)
                     {
                     }
                  }
                  addr73:
                  return "";
               }
               addr70:
               return §§pop().config.localeId;
            }
            return §§pop();
         }
         §§goto(addr70);
         §§push(this.buildingDTO);
      }
      
      public function get blockedReason() : String
      {
         return this._blockedReason;
      }
      
      public function get departmentGfx() : BriskDynaVo
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc1_:String = null;
         var _loc2_:ConfigSecurityGradeDTO = null;
         if(!_loc9_)
         {
            if(!this.configItem)
            {
            }
            §§goto(addr278);
         }
         var _loc3_:int = 0;
         var _loc4_:* = this.configItem.tags;
         while(true)
         {
            if(!(§§hasnext(_loc4_,_loc3_)))
            {
               addr278:
               return null;
            }
         }
         return new BriskDynaVo("gui_ui_inventory","emergency_fire");
      }
   }
}

