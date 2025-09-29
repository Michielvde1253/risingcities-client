package net.bigpoint.cityrama.model.architecturalBook.vo
{
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.errorHandling.errors.RamaCityError;
   import net.bigpoint.cityrama.model.featuredEvent.FeaturedEventProxy;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPhaseDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   
   public class BlueprintVo implements IBlueprintVo
   {
      public static const STATE_PERMISSION_AVAILABLE:String = "PERMISSION_AVAILABLE";
      
      public static const STATE_FULLY_CONSTRUCTED_AVAILABLE:String = "FULLY_CONSTRUCTED_AVAILABLE";
      
      public static const STATE_BUY_MORE_WITH_RC:String = "BUY_MORE_WITH_RC";
      
      public static const STATE_NOT_AVAILABLE:String = "NOT_AVAILABLE";
      
      public static const STATE_DOESNT_NEED_PERMISSION:String = "STATE_DOESNT_NEED_PERMISSION";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!(_loc1_ && _loc1_))
      {
         STATE_PERMISSION_AVAILABLE = "PERMISSION_AVAILABLE";
         if(_loc2_)
         {
            STATE_FULLY_CONSTRUCTED_AVAILABLE = "FULLY_CONSTRUCTED_AVAILABLE";
            if(!_loc1_)
            {
               STATE_BUY_MORE_WITH_RC = "BUY_MORE_WITH_RC";
               if(_loc2_ || BlueprintVo)
               {
               }
            }
         }
         STATE_NOT_AVAILABLE = "NOT_AVAILABLE";
         if(_loc2_)
         {
            STATE_DOESNT_NEED_PERMISSION = "STATE_DOESNT_NEED_PERMISSION";
         }
      }
      
      private var _isItemNew:Boolean;
      
      private var _config:ConfigPlayfieldItemDTO;
      
      private var _price:Number;
      
      private var _priceRCBase:Number = 0;
      
      private var _buildPermissionAmount:int;
      
      private var _permission:PlayfieldItemPermissionDTO;
      
      private var _permissionBuyable:Boolean;
      
      private var _minOutput:Number;
      
      private var _maxOutput:Number;
      
      private var _runtime:Number;
      
      private var _restrictions:Vector.<ConfigGroundRestrictionDTO>;
      
      private var _material:Vector.<ConfigOutputDTO>;
      
      private var _consequences:Vector.<ConfigOutputDTO>;
      
      private var _products:Vector.<ConfigGoodDTO>;
      
      private var _unlockLvl:Number;
      
      private var _specialHighlighting:Boolean;
      
      private var _locked:Boolean;
      
      private var _userVC:Number;
      
      private var _userRC:Number;
      
      private var _residentsMax:Number;
      
      private var _residents:Vector.<ResidentVo>;
      
      private var _shopProducts:Vector.<ConfigGoodDTO>;
      
      private var _baseOutput:Number;
      
      private var _baseOutputType:String;
      
      private var _permissionLockedByEvent:Boolean;
      
      public function BlueprintVo(param1:ConfigPlayfieldItemDTO, param2:PlayfieldItemPermissionDTO, param3:int, param4:Vector.<ConfigGroundRestrictionDTO>, param5:Number, param6:Number, param7:Vector.<ConfigGoodDTO> = null, param8:Boolean = true)
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         if(_loc10_)
         {
            super();
            if(!_loc9_)
            {
               this._config = param1;
               if(_loc10_)
               {
                  this._permission = param2;
                  if(!_loc9_)
                  {
                     this._buildPermissionAmount = this._permission.permissionsLeft;
                     if(_loc10_)
                     {
                     }
                     §§goto(addr62);
                  }
                  this._restrictions = param4;
                  if(_loc10_)
                  {
                     this._userVC = param5;
                     if(_loc9_ && Boolean(param1))
                     {
                     }
                  }
                  addr62:
                  if(this._config.permissionConfig != null)
                  {
                     if(_loc10_ || Boolean(param3))
                     {
                     }
                  }
                  else
                  {
                     this._permissionBuyable = false;
                     if(_loc9_)
                     {
                     }
                  }
                  §§goto(addr142);
               }
               addr133:
               this.locked = this._config.unlockLevel > param3;
               if(!_loc9_)
               {
                  addr142:
                  this._isItemNew = param8;
                  if(!(_loc9_ && Boolean(param3)))
                  {
                     addr152:
                     this.buildVo();
                  }
                  return;
               }
               §§goto(addr152);
            }
            this._userRC = param6;
            if(_loc10_)
            {
               this._shopProducts = param7;
               if(!_loc9_)
               {
                  §§goto(addr62);
               }
            }
         }
         §§push(this);
         if(_loc10_)
         {
            §§push(this._config.permissionConfig.buyCap > 0);
            if(_loc10_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(_loc10_)
                  {
                  }
               }
               addr112:
               §§pop()._permissionBuyable = §§pop();
               if(!(_loc9_ && Boolean(this)))
               {
                  §§goto(addr133);
               }
               §§goto(addr62);
            }
            §§pop();
         }
         §§push(this._permissionLockedByEvent);
         if(!(_loc9_ && Boolean(param2)))
         {
            §§push(!§§pop());
         }
         §§goto(addr112);
      }
      
      private function buildVo() : void
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc1_:* = null;
         var _loc2_:* = null;
         var _loc3_:Vector.<ConfigPhaseDTO> = null;
         var _loc4_:ConfigOutputDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:ConfigPhaseDTO = null;
         var _loc7_:ConfigPhaseDTO = null;
         var _loc8_:ConfigPhaseDTO = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc10_:ConfigOutputDTO = null;
         if(!(_loc15_ && Boolean(_loc2_)))
         {
            this._unlockLvl = this._config.unlockLevel;
         }
         var _loc11_:* = 0;
         var _loc12_:* = this._config.tags;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc12_,_loc11_));
            if(_loc16_)
            {
               if(!§§pop())
               {
                  if(_loc16_ || Boolean(_loc1_))
                  {
                     if(_loc16_)
                     {
                        if(_loc16_)
                        {
                           §§push(_loc1_);
                           if(!_loc15_)
                           {
                              §§push(ServerTagConstants.GROUND);
                              if(_loc16_ || Boolean(_loc3_))
                              {
                                 if(§§pop() != §§pop())
                                 {
                                    if(!_loc15_)
                                    {
                                       this._price = 0;
                                       if(!(_loc15_ && Boolean(_loc1_)))
                                       {
                                          §§push(this._config);
                                          if(!(_loc15_ && Boolean(_loc3_)))
                                          {
                                             if(§§pop().constructionPhases.length > 0)
                                             {
                                                if(_loc16_ || Boolean(_loc1_))
                                                {
                                                }
                                             }
                                             addr433:
                                             §§push(this._config);
                                             if(_loc15_ && Boolean(this))
                                             {
                                             }
                                             addr462:
                                             addr460:
                                             _loc8_ = §§pop().getAllPhasesByType(ServerPhaseTypes.RESIDENTIAL)[0];
                                             if(_loc8_ != null)
                                             {
                                                if(!(_loc15_ && Boolean(_loc1_)))
                                                {
                                                   _loc11_ = 0;
                                                   if(_loc16_)
                                                   {
                                                      for each(_loc9_ in _loc8_.listEntryOutputs)
                                                      {
                                                         §§push(_loc9_.type);
                                                         if(_loc16_ || Boolean(this))
                                                         {
                                                            §§push(ServerOutputConstants.RESOURCE);
                                                            if(_loc16_)
                                                            {
                                                               if(§§pop() != §§pop())
                                                               {
                                                                  continue;
                                                               }
                                                               if(!(_loc15_ && Boolean(_loc2_)))
                                                               {
                                                                  §§push(_loc9_.resourceConfig);
                                                                  if(_loc16_ || Boolean(_loc1_))
                                                                  {
                                                                     §§push(§§pop() == null);
                                                                     if(_loc16_)
                                                                     {
                                                                        §§push(!§§pop());
                                                                        if(_loc16_)
                                                                        {
                                                                        }
                                                                        addr545:
                                                                        §§pop();
                                                                        if(!_loc16_)
                                                                        {
                                                                           continue;
                                                                        }
                                                                     }
                                                                     addr562:
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc15_ && Boolean(this)))
                                                                        {
                                                                           §§goto(addr545);
                                                                        }
                                                                        addr561:
                                                                        §§push(!§§pop());
                                                                     }
                                                                     if(§§pop())
                                                                     {
                                                                        if(!(_loc15_ && Boolean(_loc3_)))
                                                                        {
                                                                           this._baseOutput = _loc9_.outputAmount;
                                                                           if(!(_loc16_ || Boolean(_loc2_)))
                                                                           {
                                                                              continue;
                                                                           }
                                                                        }
                                                                        this._baseOutputType = _loc9_.resourceConfig.type;
                                                                     }
                                                                     continue;
                                                                  }
                                                                  addr550:
                                                                  §§push(§§pop().type);
                                                               }
                                                               §§goto(addr550);
                                                               §§push(_loc9_.resourceConfig);
                                                            }
                                                            addr553:
                                                            §§push(§§pop() == §§pop());
                                                            if(!(_loc15_ && Boolean(_loc2_)))
                                                            {
                                                               §§goto(addr561);
                                                            }
                                                            §§goto(addr562);
                                                         }
                                                         §§goto(addr553);
                                                         §§push(ServerResConst.RESOURCE_EXPERIENCE);
                                                      }
                                                   }
                                                   if(_loc16_)
                                                   {
                                                   }
                                                   addr634:
                                                   this._material = new Vector.<ConfigOutputDTO>();
                                                   if(_loc16_)
                                                   {
                                                   }
                                                   §§push(_loc1_);
                                                }
                                             }
                                             else if(_loc1_ == ServerTagConstants.PRODUCTION)
                                             {
                                                if(_loc16_)
                                                {
                                                   _loc8_ = this._config.getAllPhasesByType(ServerPhaseTypes.PRODUCTION_START)[0];
                                                   if(_loc8_ != null)
                                                   {
                                                      if(!(_loc15_ && Boolean(_loc3_)))
                                                      {
                                                         this._baseOutput = _loc8_.getListEntryOutputByType(ServerOutputConstants.GOOD).outputAmount;
                                                      }
                                                   }
                                                }
                                                §§goto(addr634);
                                             }
                                             §§push(this);
                                             §§push(_loc8_.durationConfig.duration);
                                             if(!_loc15_)
                                             {
                                                §§push(§§pop() / 1000);
                                             }
                                             §§pop()._runtime = §§pop();
                                             §§goto(addr634);
                                             addr344:
                                          }
                                          addr259:
                                          §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                          if(!(_loc15_ && Boolean(this)))
                                          {
                                             §§push(§§pop().getFirstPhaseByType(§§pop()));
                                             if(!_loc15_)
                                             {
                                                §§push(§§pop().listEntryOutputs.length > 0);
                                                if(!(_loc15_ && Boolean(this)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                   addr314:
                                                   if(§§pop())
                                                   {
                                                      if(_loc16_ || Boolean(_loc2_))
                                                      {
                                                         this._price = this._config.getFirstPhaseByType(ServerPhaseTypes.CREATE_PLACE_NORMAL).getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY).outputAmount;
                                                         if(_loc15_)
                                                         {
                                                         }
                                                         addr933:
                                                         this._residents = this.configObj.residents;
                                                         if(_loc16_)
                                                         {
                                                            addr940:
                                                            this._residentsMax = this.configObj.maxResidents;
                                                            if(_loc16_ || Boolean(_loc2_))
                                                            {
                                                               addr959:
                                                               this._minOutput = Math.abs(Math.ceil(this._baseOutput * 0.25));
                                                               if(_loc15_ && Boolean(_loc3_))
                                                               {
                                                               }
                                                               §§goto(addr982);
                                                            }
                                                         }
                                                         addr976:
                                                         this._maxOutput = Math.abs(this._baseOutput);
                                                         §§goto(addr982);
                                                      }
                                                      addr751:
                                                      this._products = new Vector.<ConfigGoodDTO>();
                                                      if(!(_loc15_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr765);
                                                      }
                                                      §§goto(addr976);
                                                   }
                                                   this._priceRCBase = this._config.baseValueForRCConstructionCost;
                                                   if(_loc16_)
                                                   {
                                                      §§goto(addr344);
                                                   }
                                                }
                                                §§pop();
                                                if(!(_loc15_ && Boolean(this)))
                                                {
                                                   §§push(this._config);
                                                   if(_loc16_)
                                                   {
                                                      §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                                      if(!(_loc15_ && Boolean(_loc2_)))
                                                      {
                                                         §§push(§§pop().getFirstPhaseByType(§§pop()));
                                                      }
                                                      §§goto(addr433);
                                                   }
                                                   else
                                                   {
                                                      addr349:
                                                      §§push(ServerPhaseTypes.CREATE_PLACE_NORMAL);
                                                      if(_loc16_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr462);
                                                }
                                                addr919:
                                                this._consequences = this._config.globalBuffs;
                                                if(_loc16_)
                                                {
                                                }
                                                §§goto(addr959);
                                             }
                                             §§goto(addr314);
                                             §§push(Boolean(§§pop().getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY)));
                                          }
                                          _loc3_ = §§pop().getAllPhasesByType(§§pop());
                                          if(!(_loc15_ && Boolean(_loc2_)))
                                          {
                                             §§push(_loc3_ == null);
                                             if(!(_loc15_ && Boolean(this)))
                                             {
                                                §§push(!§§pop());
                                                if(!(_loc15_ && Boolean(_loc2_)))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc16_)
                                                      {
                                                         §§pop();
                                                         if(_loc16_ || Boolean(_loc3_))
                                                         {
                                                            §§push(_loc3_.length > 0);
                                                         }
                                                      }
                                                   }
                                                }
                                             }
                                             if(!§§pop())
                                             {
                                             }
                                             §§goto(addr433);
                                          }
                                          _loc4_ = _loc3_[0].getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                          if(_loc4_ != null)
                                          {
                                             if(!(_loc15_ && Boolean(_loc2_)))
                                             {
                                                this._price = _loc4_.outputAmount;
                                                if(_loc15_ && Boolean(_loc1_))
                                                {
                                                }
                                             }
                                          }
                                          else
                                          {
                                             this._price = 0;
                                          }
                                          §§goto(addr433);
                                       }
                                       §§push(0);
                                       if(!_loc15_)
                                       {
                                          _loc11_ = §§pop();
                                          if(_loc16_)
                                          {
                                          }
                                          addr748:
                                          if(_loc16_)
                                          {
                                             §§goto(addr751);
                                          }
                                          §§goto(addr940);
                                       }
                                       §§goto(addr765);
                                    }
                                    §§push(this._config);
                                    if(!_loc15_)
                                    {
                                       §§goto(addr259);
                                    }
                                 }
                                 else
                                 {
                                    §§push(this._config);
                                    if(_loc16_)
                                    {
                                       §§goto(addr349);
                                    }
                                 }
                                 if(§§pop().activePhases.length != 0)
                                 {
                                    if(!_loc15_)
                                    {
                                       §§push(_loc1_);
                                       if(_loc16_)
                                       {
                                          §§push(ServerTagConstants.RESIDENTIAL);
                                          if(_loc16_)
                                          {
                                             if(§§pop() == §§pop())
                                             {
                                                if(_loc16_)
                                                {
                                                }
                                                §§goto(addr959);
                                             }
                                          }
                                       }
                                    }
                                    §§goto(addr460);
                                    §§push(this._config);
                                 }
                                 §§goto(addr634);
                              }
                              addr881:
                              if(§§pop() == §§pop())
                              {
                                 if(_loc16_ || Boolean(this))
                                 {
                                    if(this._shopProducts != null)
                                    {
                                       if(!_loc15_)
                                       {
                                          this._products = this._shopProducts;
                                          if(_loc15_ && Boolean(_loc3_))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr959);
                              }
                              this._consequences = new Vector.<ConfigOutputDTO>();
                              if(!(_loc15_ && Boolean(_loc1_)))
                              {
                                 §§goto(addr919);
                              }
                              §§goto(addr959);
                           }
                           §§goto(addr881);
                           §§push(ServerTagConstants.SHOP);
                        }
                        this._specialHighlighting = this._config.specialHighlighting;
                        if(!_loc15_)
                        {
                           §§goto(addr933);
                        }
                        §§goto(addr940);
                     }
                     §§push(this._config);
                     if(_loc16_)
                     {
                        _loc12_ = §§pop().constructionPhases;
                        while(true)
                        {
                           §§push(§§hasnext(_loc12_,_loc11_));
                           if(_loc16_ || Boolean(_loc1_))
                           {
                              if(§§pop())
                              {
                                 _loc6_ = §§nextvalue(_loc11_,_loc12_);
                                 if(_loc16_ || Boolean(_loc1_))
                                 {
                                    var _loc13_:* = 0;
                                    if(!_loc15_)
                                    {
                                       for each(_loc5_ in _loc6_.listEntryOutputs)
                                       {
                                          §§push(_loc5_.goodConfig == null);
                                          if(_loc16_)
                                          {
                                             §§push(!§§pop());
                                             if(_loc16_ || Boolean(this))
                                             {
                                             }
                                             addr713:
                                             if(§§pop())
                                             {
                                                if(_loc16_)
                                                {
                                                   addr716:
                                                   this._material.push(_loc5_);
                                                }
                                             }
                                             continue;
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc15_)
                                             {
                                                §§pop();
                                                if(_loc16_ || Boolean(_loc3_))
                                                {
                                                   §§push(Boolean(_loc5_.outputAmount));
                                                }
                                                §§goto(addr716);
                                             }
                                          }
                                          §§goto(addr713);
                                       }
                                    }
                                 }
                                 continue;
                              }
                              if(!(_loc15_ && Boolean(_loc1_)))
                              {
                                 if(!(_loc15_ && Boolean(_loc1_)))
                                 {
                                    §§goto(addr748);
                                 }
                                 §§goto(addr765);
                              }
                           }
                           break loop0;
                        }
                     }
                     §§goto(addr775);
                  }
                  §§goto(addr869);
               }
               else
               {
                  §§push(§§nextvalue(_loc11_,_loc12_));
                  if(!_loc15_)
                  {
                     _loc2_ = §§pop();
                     addr100:
                     if(_loc16_ || Boolean(_loc1_))
                     {
                        §§push(_loc2_);
                     }
                     continue;
                  }
                  loop1:
                  while(true)
                  {
                     _loc13_ = §§pop();
                     if(_loc16_ || Boolean(_loc1_))
                     {
                        §§push(ServerTagConstants.SHOP);
                        if(!_loc15_)
                        {
                           §§push(_loc13_);
                           if(_loc16_ || Boolean(this))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc16_)
                                 {
                                    §§push(0);
                                    if(_loc15_)
                                    {
                                    }
                                 }
                                 else
                                 {
                                    addr170:
                                    §§push(2);
                                    if(_loc16_)
                                    {
                                       addr173:
                                    }
                                    else
                                    {
                                       addr186:
                                    }
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.RESIDENTIAL);
                                 if(_loc16_)
                                 {
                                    §§push(_loc13_);
                                    if(!_loc15_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc16_ || Boolean(_loc1_))
                                          {
                                             §§push(1);
                                             if(_loc15_)
                                             {
                                                §§goto(addr173);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.PRODUCTION);
                                          if(_loc15_ && Boolean(_loc3_))
                                          {
                                          }
                                       }
                                    }
                                    addr162:
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc15_ && Boolean(this)))
                                       {
                                          §§goto(addr170);
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.GROUND);
                                    }
                                 }
                                 §§push(_loc13_);
                                 if(!_loc15_)
                                 {
                                    §§goto(addr162);
                                 }
                              }
                              addr191:
                              switch(§§pop())
                              {
                                 case 0:
                                 case 1:
                                 case 2:
                                 case 3:
                                    §§push(_loc2_);
                                    if(!(_loc15_ && Boolean(_loc3_)))
                                    {
                                       §§push(§§pop());
                                       if(_loc16_)
                                       {
                                          break loop1;
                                       }
                                    }
                                    break;
                                 default:
                                    continue loop0;
                              }
                           }
                           addr177:
                           if(§§pop() !== §§pop())
                           {
                              §§push(4);
                           }
                           §§goto(addr191);
                        }
                        §§goto(addr177);
                        §§push(_loc13_);
                     }
                     §§push(3);
                     if(!(_loc15_ && Boolean(this)))
                     {
                        §§goto(addr186);
                     }
                     §§goto(addr191);
                  }
                  _loc1_ = §§pop();
                  if(!(_loc16_ || Boolean(this)))
                  {
                     continue;
                  }
                  §§goto(addr100);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               addr869:
               addr765:
               _loc11_ = 0;
               if(_loc16_ || Boolean(_loc2_))
               {
                  addr775:
                  _loc12_ = this._config.activePhases;
                  while(true)
                  {
                     §§push(§§hasnext(_loc12_,_loc11_));
                     break loop0;
                  }
               }
               if(!(_loc15_ && Boolean(_loc2_)))
               {
                  §§goto(addr634);
               }
            }
            _loc7_ = §§nextvalue(_loc11_,_loc12_);
            if(!_loc15_)
            {
               _loc13_ = 0;
               if(_loc16_ || Boolean(this))
               {
                  for each(_loc10_ in _loc7_.listEntryOutputs)
                  {
                     if(_loc16_)
                     {
                        if(_loc7_.phaseType != ServerPhaseTypes.PRODUCTION_START)
                        {
                           if(_loc16_ || Boolean(_loc2_))
                           {
                              §§push(_loc10_.goodConfig);
                              if(_loc16_)
                              {
                                 §§push(§§pop() == null);
                                 if(!_loc15_)
                                 {
                                    §§push(!§§pop());
                                    if(_loc16_ || Boolean(_loc1_))
                                    {
                                    }
                                    addr846:
                                    §§pop();
                                    if(_loc16_)
                                    {
                                    }
                                 }
                                 addr855:
                                 if(§§pop())
                                 {
                                    if(!(_loc15_ && Boolean(this)))
                                    {
                                       §§goto(addr846);
                                    }
                                    addr854:
                                    §§push(!§§pop());
                                 }
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(!_loc16_)
                                 {
                                    continue;
                                 }
                              }
                              addr851:
                              §§push(§§pop().isEventGood);
                              if(_loc16_)
                              {
                                 §§goto(addr854);
                              }
                              §§goto(addr855);
                           }
                           this._products.push(_loc10_.goodConfig);
                        }
                        continue;
                     }
                     §§goto(addr851);
                     §§push(_loc10_.goodConfig);
                  }
               }
            }
            continue;
            addr982:
            return;
         }
      }
      
      public function get configObj() : ConfigPlayfieldItemDTO
      {
         return this._config;
      }
      
      public function get unlockLvl() : int
      {
         return this._unlockLvl;
      }
      
      public function get price() : Number
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            if(this.buyWithRC)
            {
               if(_loc2_ && _loc1_)
               {
               }
               §§goto(addr44);
            }
            addr44:
            return §§pop();
            §§push(this.priceVC);
         }
         §§push(this.priceRC);
         if(!(_loc2_ && _loc1_))
         {
            return §§pop();
         }
         §§goto(addr44);
      }
      
      public function get priceVC() : Number
      {
         return Math.abs(this._price);
      }
      
      public function get priceRC() : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:* = NaN;
         if(!_loc4_)
         {
            if(FeaturedEventProxy.isMysteryBuilding(this.configObj))
            {
               if(_loc4_ && Boolean(this))
               {
               }
            }
            §§push(this._config.unlockLevel);
            if(!(_loc4_ && Boolean(this)))
            {
               §§push(§§pop());
            }
            var _loc2_:* = §§pop();
            §§push(this.permission.permissionsBought + 1);
            if(!_loc4_)
            {
               §§push(§§pop());
            }
            var _loc3_:* = §§pop();
            if(!_loc4_)
            {
               addr151:
               §§push(Math.ceil(12.5 * (100 * Math.pow(2,0.9 * (_loc3_ - 2)) / (Math.pow(2,0.9 * (_loc3_ - 2)) + 20) + 0.01 * _loc3_)) + this._priceRCBase);
               if(!(_loc4_ && Boolean(this)))
               {
                  _loc1_ = §§pop();
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(Math.abs(_loc1_));
                     if(_loc5_)
                     {
                        _loc1_ = §§pop();
                        if(_loc4_)
                        {
                        }
                        addr160:
                        §§push(1);
                        if(_loc5_)
                        {
                           addr164:
                           _loc1_ = §§pop();
                        }
                        §§goto(addr166);
                     }
                  }
                  addr165:
                  addr166:
                  return §§pop();
                  §§push(_loc1_);
               }
               if(§§pop() < 1)
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§goto(addr160);
                  }
               }
               §§goto(addr165);
            }
            §§push(Math.ceil(_loc1_));
            if(_loc5_ || _loc3_)
            {
               _loc1_ = §§pop();
               if(!_loc4_)
               {
                  §§push(_loc1_);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     §§goto(addr151);
                  }
               }
               §§goto(addr165);
            }
            §§goto(addr164);
         }
         return Math.abs(this._priceRCBase);
      }
      
      public function get buildPermissionAmount() : int
      {
         return this._buildPermissionAmount;
      }
      
      public function get output() : Number
      {
         return this._baseOutput;
      }
      
      public function get baseOutPutType() : String
      {
         return this._baseOutputType;
      }
      
      public function get runtime() : Number
      {
         return this._runtime;
      }
      
      public function get restrictions() : Vector.<ConfigGroundRestrictionDTO>
      {
         return this._restrictions;
      }
      
      public function get material() : Vector.<ConfigOutputDTO>
      {
         return this._material;
      }
      
      public function get consequences() : Vector.<ConfigOutputDTO>
      {
         return this._consequences;
      }
      
      public function get products() : Vector.<ConfigGoodDTO>
      {
         return this._products;
      }
      
      public function get specialHighlighting() : Boolean
      {
         return this._specialHighlighting;
      }
      
      public function set specialHighlighting(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._specialHighlighting = param1;
         }
      }
      
      public function get locked() : Boolean
      {
         return this._locked;
      }
      
      public function set locked(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._locked = param1;
         }
      }
      
      public function get permissionBuyable() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._permissionLockedByEvent);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop())
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     §§push(false);
                     if(_loc2_)
                     {
                        return §§pop();
                     }
                  }
               }
            }
            §§goto(addr46);
         }
         addr46:
         this._permissionBuyable;
         return §§pop();
      }
      
      public function get permission() : PlayfieldItemPermissionDTO
      {
         return this._permission;
      }
      
      public function set permission(param1:PlayfieldItemPermissionDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._permission = param1;
            if(!_loc2_)
            {
               this._buildPermissionAmount = this._permission.permissionsLeft;
            }
         }
      }
      
      public function get userCanAfford() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            §§goto(addr58);
         }
         §§push(this._userRC);
         if(_loc2_)
         {
            §§push(this.priceRC);
            if(!_loc1_)
            {
               §§push(§§pop() >= §§pop());
               if(!_loc1_)
               {
                  addr58:
                  §§push(this.buyWithRC);
                  if(_loc2_ || _loc1_)
                  {
                     if(§§pop())
                     {
                        if(_loc2_)
                        {
                        }
                        addr64:
                        return §§pop() >= this.priceVC;
                        addr61:
                     }
                     §§goto(addr61);
                     return this._userVC;
                  }
               }
            }
         }
         §§goto(addr64);
      }
      
      public function get buyWithRC() : Boolean
      {
         return this.state == STATE_BUY_MORE_WITH_RC;
      }
      
      public function get isItemNew() : Boolean
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc1_))
         {
            §§goto(addr47);
         }
         §§push(false);
         if(_loc1_ || _loc2_)
         {
            addr47:
            §§push(this.locked);
            if(_loc1_)
            {
               if(§§pop())
               {
                  if(_loc2_ && Boolean(this))
                  {
                  }
                  §§goto(addr50);
               }
               addr50:
               return §§pop();
               return this._isItemNew;
            }
         }
         §§goto(addr50);
      }
      
      public function set isItemNew(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._isItemNew = param1;
         }
      }
      
      public function get minOutput() : Number
      {
         return this._minOutput;
      }
      
      public function get maxOutput() : Number
      {
         return this._maxOutput;
      }
      
      public function get residents() : Vector.<ResidentVo>
      {
         return this._residents;
      }
      
      public function get residentsMax() : Number
      {
         return this._residentsMax;
      }
      
      public function get permissionLockedByEvent() : Boolean
      {
         return this._permissionLockedByEvent;
      }
      
      public function set permissionLockedByEvent(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._permissionLockedByEvent = param1;
         }
      }
      
      public function get userVC() : Number
      {
         return this._userVC;
      }
      
      public function set userVC(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._userVC = param1;
         }
      }
      
      public function get userRC() : Number
      {
         return this._userRC;
      }
      
      public function set userRC(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._userRC = param1;
         }
      }
      
      public function get state() : String
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._permission);
            if(!(_loc2_ && Boolean(this)))
            {
               addr174:
               §§push(§§pop().config);
               if(_loc1_)
               {
                  §§push(§§pop().initialPermissions);
                  if(_loc1_)
                  {
                     §§goto(addr128);
                  }
                  addr128:
                  §§push(-1);
                  if(_loc1_)
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc2_ && _loc2_))
                        {
                           §§push(STATE_DOESNT_NEED_PERMISSION);
                           if(!(_loc2_ && _loc2_))
                           {
                              return §§pop();
                           }
                           §§goto(addr103);
                        }
                     }
                     else
                     {
                        addr140:
                        §§push(this._permission);
                        if(!_loc2_)
                        {
                           §§push(§§pop().permissionsLeft);
                           if(!(_loc2_ && _loc2_))
                           {
                              §§push(0);
                              if(!_loc2_)
                              {
                                 if(§§pop() > §§pop())
                                 {
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       §§push(this.configObj.isPremium);
                                       if(!(_loc2_ && Boolean(this)))
                                       {
                                          if(§§pop())
                                          {
                                             if(!_loc1_)
                                             {
                                                addr164:
                                                §§push(this._permission);
                                             }
                                          }
                                          else
                                          {
                                             §§push(STATE_PERMISSION_AVAILABLE);
                                             if(!_loc2_)
                                             {
                                                return §§pop();
                                             }
                                          }
                                          §§goto(addr188);
                                       }
                                       else
                                       {
                                          addr152:
                                          if(!§§pop())
                                          {
                                             if(!_loc2_)
                                             {
                                                §§pop();
                                                if(_loc1_ || _loc2_)
                                                {
                                                   §§goto(addr164);
                                                }
                                             }
                                          }
                                       }
                                       §§goto(addr177);
                                    }
                                    §§push(STATE_FULLY_CONSTRUCTED_AVAILABLE);
                                    if(!(_loc2_ && Boolean(this)))
                                    {
                                       addr103:
                                       return §§pop();
                                    }
                                    §§goto(addr188);
                                 }
                                 else
                                 {
                                    §§push(this._permission);
                                    if(_loc1_)
                                    {
                                       §§push(§§pop().permissionsLeft);
                                    }
                                 }
                                 addr176:
                                 addr177:
                                 if(§§pop())
                                 {
                                    if(_loc2_)
                                    {
                                       §§goto(addr193);
                                    }
                                 }
                                 return §§pop();
                                 §§push(§§pop() == -1);
                              }
                           }
                        }
                        §§push(§§pop().permissionsBought);
                        if(!_loc2_)
                        {
                           §§push(this._permission.config.buyCap);
                           if(_loc1_)
                           {
                              §§push(§§pop() < §§pop());
                              if(_loc1_)
                              {
                                 §§goto(addr152);
                              }
                              §§goto(addr177);
                           }
                        }
                        §§goto(addr176);
                     }
                     addr191:
                     §§goto(addr177);
                     §§push(STATE_NOT_AVAILABLE);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(_loc1_ || _loc1_)
                     {
                        §§push(this._permission);
                        if(_loc1_)
                        {
                           §§goto(addr140);
                        }
                     }
                     §§goto(addr191);
                  }
                  addr193:
                  throw new RamaCityError("Unknown State for Blueprint");
                  §§push(0);
               }
               §§goto(addr176);
               §§push(§§pop().buyCap);
            }
            §§goto(addr174);
            §§push(§§pop().config);
         }
         §§push(STATE_BUY_MORE_WITH_RC);
         if(!(_loc2_ && Boolean(this)))
         {
            addr188:
            return §§pop();
         }
         §§goto(addr177);
      }
      
      public function get hasConstructionSteps() : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc1_:ConfigPhaseDTO = null;
         if(!(_loc4_ && Boolean(_loc1_)))
         {
            §§push(this.specialHighlighting);
            if(!_loc4_)
            {
               if(§§pop())
               {
                  if(!_loc4_)
                  {
                     return false;
                  }
               }
            }
         }
         var _loc2_:int = 0;
         for each(_loc1_ in this.configObj.constructionPhases)
         {
            if(!(_loc4_ && Boolean(_loc2_)))
            {
               if(_loc1_.phaseType == ServerPhaseTypes.CREATE_CONSTRUCTION)
               {
                  if(!_loc4_)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
   }
}

