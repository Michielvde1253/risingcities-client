package net.bigpoint.cityrama.model.server.vo.server
{
   import flash.errors.IllegalOperationError;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerPhaseTypes;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentVo;
   import net.bigpoint.cityrama.model.server.interfaces.ILoggableObject;
   import net.bigpoint.util.RandomUtilities;
   
   public class ConfigPlayfieldItemDTO implements ILoggableObject
   {
      private var _id:Number;
      
      private var _gfxId:Number;
      
      private var _buildMode:Number;
      
      private var _itemType:Number;
      
      private var _preload:Boolean;
      
      private var _levelId:Number;
      
      private var _sellable:Boolean;
      
      private var _buyable:Boolean;
      
      private var _giftable:Boolean;
      
      private var _walkable:Boolean;
      
      private var _driveable:Boolean;
      
      private var _moveable:Boolean;
      
      private var _destroyable:Boolean;
      
      private var _sizeX:Number;
      
      private var _sizeY:Number;
      
      private var _zLevels:Vector.<Number>;
      
      private var _constructionPhases:Vector.<ConfigPhaseDTO>;
      
      private var _activePhases:Vector.<ConfigPhaseDTO>;
      
      private var _globalBuffs:Vector.<ConfigOutputDTO>;
      
      private var _upgradeConfig:ConfigUpgradeVo;
      
      private var _needShopConfigs:Vector.<ConfigNeedDTO>;
      
      private var _destructionPhases:Vector.<ConfigPhaseDTO>;
      
      private var _animatedSwfName:String;
      
      private var _animatedSwfPath:String;
      
      private var _unlockLevel:Number;
      
      private var _upgradeable:Boolean;
      
      private var _maxHarvestCount:int;
      
      private var _nextConfigId:Number;
      
      private var _permissionConfigId:Number;
      
      private var _permissionConfig:ConfigPlayfieldItemPermissionDTO;
      
      private var _playfieldRestrictions:Vector.<ConfigPlayfieldItemPlayfieldRestrictionDTO>;
      
      private var _needRequireConfigs:Vector.<ConfigNeedRequireDTO>;
      
      private var _tagIds:Vector.<Number>;
      
      private var _localeId:String;
      
      private var _specialHighlighting:Boolean;
      
      private var _isPremium:Boolean;
      
      private var _maxResidents:Number;
      
      private var _residents:Vector.<ResidentVo>;
      
      private var _configSecurityGrades:Vector.<ConfigSecurityGradeDTO>;
      
      private var _maxProfessionalAmount:int;
      
      private var _isUpgrade:Boolean = false;
      
      private var _upgradeLevel:int = -1;
      
      private var _virtualObjectOverride:String;
      
      private var _educationSteps:Vector.<ConfigEducationStepDTO>;
      
      private var _tags:Vector.<String>;
      
      private var _educationBasicTime:uint;
      
      private var _configInventoryBagId:int;
      
      private var _improvementSlots:Vector.<ConfigPlayfieldItemImprovementSlotDTO>;
      
      private var _configMasteryChallengeDTO:ConfigMasteryChallengeDTO;
      
      private var _mysteryOutputPossiblities:Vector.<ConfigOutputDTO>;
      
      public function ConfigPlayfieldItemDTO(param1:Object = null)
      {
         var _loc17_:Boolean = true;
         var _loc18_:Boolean = false;
         var _loc2_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:Object = null;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:Number = NaN;
         var _loc11_:Object = null;
         var _loc12_:Object = null;
         var _loc13_:Object = null;
         var _loc14_:Object = null;
         if(!(_loc18_ && Boolean(param1)))
         {
            super();
            if(_loc17_)
            {
               if(param1 == null)
               {
                  if(_loc17_)
                  {
                     return;
                  }
               }
               else
               {
                  this._id = param1.id;
                  if(_loc17_)
                  {
                     this._gfxId = param1.gf;
                     if(!(_loc18_ && Boolean(this)))
                     {
                        this._buildMode = param1.bm;
                        if(_loc18_ && Boolean(this))
                        {
                        }
                        addr266:
                        var _loc15_:* = 0;
                        var _loc16_:* = param1.csg;
                        loop0:
                        while(true)
                        {
                           §§push(§§hasnext(_loc16_,_loc15_));
                           if(_loc17_ || Boolean(param1))
                           {
                              if(§§pop())
                              {
                                 _loc2_ = §§nextvalue(_loc15_,_loc16_);
                                 if(_loc17_)
                                 {
                                    this._configSecurityGrades.push(new ConfigSecurityGradeDTO(_loc2_));
                                 }
                                 continue;
                              }
                              if(_loc17_ || Boolean(param1))
                              {
                                 if(_loc17_ || Boolean(_loc2_))
                                 {
                                    if(!_loc18_)
                                    {
                                       this._zLevels = new Vector.<Number>();
                                       if(!(_loc18_ && Boolean(this)))
                                       {
                                          §§push(0);
                                          if(_loc17_ || Boolean(_loc2_))
                                          {
                                             _loc15_ = §§pop();
                                             if(!_loc18_)
                                             {
                                                _loc16_ = param1.z;
                                                if(!(_loc18_ && Boolean(param1)))
                                                {
                                                   loop1:
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc16_,_loc15_));
                                                      if(!_loc18_)
                                                      {
                                                         if(!§§pop())
                                                         {
                                                            if(_loc17_)
                                                            {
                                                               if(_loc17_)
                                                               {
                                                                  if(!(_loc18_ && Boolean(_loc3_)))
                                                                  {
                                                                     this._constructionPhases = new Vector.<ConfigPhaseDTO>();
                                                                     if(!(_loc18_ && Boolean(_loc3_)))
                                                                     {
                                                                        if(param1.cph != null)
                                                                        {
                                                                           if(!(_loc18_ && Boolean(param1)))
                                                                           {
                                                                              addr626:
                                                                              §§push(0);
                                                                              if(_loc17_)
                                                                              {
                                                                                 _loc15_ = §§pop();
                                                                                 if(_loc17_)
                                                                                 {
                                                                                 }
                                                                                 addr1049:
                                                                                 if(_loc17_ || Boolean(this))
                                                                                 {
                                                                                    addr1057:
                                                                                    this._improvementSlots.sort(this.sortOrder);
                                                                                    if(_loc17_ || Boolean(_loc2_))
                                                                                    {
                                                                                       addr1069:
                                                                                       this._playfieldRestrictions = new Vector.<ConfigPlayfieldItemPlayfieldRestrictionDTO>();
                                                                                       if(_loc17_ || Boolean(_loc3_))
                                                                                       {
                                                                                          addr1082:
                                                                                          if(param1.cpr)
                                                                                          {
                                                                                             if(!_loc18_)
                                                                                             {
                                                                                                addr1087:
                                                                                                §§push(0);
                                                                                                if(_loc18_)
                                                                                                {
                                                                                                }
                                                                                                addr1161:
                                                                                                _loc15_ = §§pop();
                                                                                                if(_loc17_)
                                                                                                {
                                                                                                   addr1171:
                                                                                                   _loc16_ = param1.myst;
                                                                                                   loop2:
                                                                                                   while(true)
                                                                                                   {
                                                                                                      §§push(§§hasnext(_loc16_,_loc15_));
                                                                                                      addr1191:
                                                                                                      while(true)
                                                                                                      {
                                                                                                         if(!§§pop())
                                                                                                         {
                                                                                                            break loop2;
                                                                                                         }
                                                                                                         _loc14_ = §§nextvalue(_loc15_,_loc16_);
                                                                                                         if(_loc17_)
                                                                                                         {
                                                                                                            this._mysteryOutputPossiblities.push(new ConfigOutputDTO(_loc14_));
                                                                                                         }
                                                                                                         continue loop2;
                                                                                                      }
                                                                                                   }
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1194);
                                                                                          }
                                                                                       }
                                                                                       addr1129:
                                                                                       if(param1.ma)
                                                                                       {
                                                                                          if(!_loc18_)
                                                                                          {
                                                                                             addr1134:
                                                                                             this._configMasteryChallengeDTO = new ConfigMasteryChallengeDTO(param1.ma);
                                                                                             if(_loc18_)
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1150);
                                                                                       }
                                                                                       this._mysteryOutputPossiblities = new Vector.<ConfigOutputDTO>();
                                                                                       if(!_loc18_)
                                                                                       {
                                                                                          §§goto(addr1150);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1161);
                                                                                 §§push(0);
                                                                              }
                                                                              _loc15_ = §§pop();
                                                                              if(_loc17_ || Boolean(param1))
                                                                              {
                                                                                 _loc16_ = param1.gbu;
                                                                                 loop3:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§hasnext(_loc16_,_loc15_));
                                                                                    if(_loc17_)
                                                                                    {
                                                                                       while(true)
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             _loc7_ = §§nextvalue(_loc15_,_loc16_);
                                                                                             if(_loc17_)
                                                                                             {
                                                                                                this._globalBuffs.push(new ConfigOutputDTO(_loc7_));
                                                                                             }
                                                                                             continue loop3;
                                                                                          }
                                                                                          if(!_loc18_)
                                                                                          {
                                                                                             if(!(_loc18_ && Boolean(this)))
                                                                                             {
                                                                                                addr667:
                                                                                                if(!_loc18_)
                                                                                                {
                                                                                                   addr670:
                                                                                                   this._upgradeConfig = new ConfigUpgradeVo(param1.ug);
                                                                                                   if(_loc18_)
                                                                                                   {
                                                                                                   }
                                                                                                   addr1010:
                                                                                                   §§push(0);
                                                                                                   if(_loc17_)
                                                                                                   {
                                                                                                      _loc15_ = §§pop();
                                                                                                      if(_loc18_)
                                                                                                      {
                                                                                                      }
                                                                                                      §§goto(addr1171);
                                                                                                   }
                                                                                                }
                                                                                                §§goto(addr1069);
                                                                                             }
                                                                                             _loc16_ = param1.sl;
                                                                                             loop4:
                                                                                             while(true)
                                                                                             {
                                                                                                §§push(§§hasnext(_loc16_,_loc15_));
                                                                                                if(!_loc18_)
                                                                                                {
                                                                                                   while(true)
                                                                                                   {
                                                                                                      if(§§pop())
                                                                                                      {
                                                                                                         _loc12_ = §§nextvalue(_loc15_,_loc16_);
                                                                                                         if(!_loc18_)
                                                                                                         {
                                                                                                            this._improvementSlots.push(new ConfigPlayfieldItemImprovementSlotDTO(_loc12_));
                                                                                                         }
                                                                                                         continue loop4;
                                                                                                      }
                                                                                                      if(_loc17_ || Boolean(_loc3_))
                                                                                                      {
                                                                                                         addr1046:
                                                                                                         if(_loc17_)
                                                                                                         {
                                                                                                            §§goto(addr1049);
                                                                                                         }
                                                                                                         _loc16_ = param1.cpr;
                                                                                                         while(true)
                                                                                                         {
                                                                                                            §§push(§§hasnext(_loc16_,_loc15_));
                                                                                                            if(!_loc18_)
                                                                                                            {
                                                                                                               break loop1;
                                                                                                            }
                                                                                                            break loop3;
                                                                                                         }
                                                                                                         addr1117:
                                                                                                      }
                                                                                                      §§goto(addr1171);
                                                                                                   }
                                                                                                   addr1038:
                                                                                                }
                                                                                                break loop1;
                                                                                             }
                                                                                          }
                                                                                          if(_loc17_ || Boolean(_loc2_))
                                                                                          {
                                                                                             if(_loc17_ || Boolean(_loc2_))
                                                                                             {
                                                                                                addr825:
                                                                                                this._tags = new Vector.<String>();
                                                                                                if(!_loc18_)
                                                                                                {
                                                                                                   this._tagIds = new Vector.<Number>();
                                                                                                   if(_loc18_ && Boolean(_loc2_))
                                                                                                   {
                                                                                                   }
                                                                                                   §§goto(addr1129);
                                                                                                }
                                                                                                this._configInventoryBagId = param1.cibi;
                                                                                                if(_loc17_)
                                                                                                {
                                                                                                }
                                                                                                §§goto(addr1069);
                                                                                             }
                                                                                             addr997:
                                                                                             this._improvementSlots = new Vector.<ConfigPlayfieldItemImprovementSlotDTO>();
                                                                                             if(_loc17_)
                                                                                             {
                                                                                                if(param1.sl)
                                                                                                {
                                                                                                   if(!_loc18_)
                                                                                                   {
                                                                                                      §§goto(addr1010);
                                                                                                   }
                                                                                                   addr1150:
                                                                                                   if(param1.myst)
                                                                                                   {
                                                                                                      if(_loc18_ && Boolean(_loc3_))
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                   addr1194:
                                                                                                   return;
                                                                                                }
                                                                                                §§goto(addr1069);
                                                                                             }
                                                                                             §§goto(addr1049);
                                                                                          }
                                                                                          §§goto(addr1171);
                                                                                       }
                                                                                       addr656:
                                                                                    }
                                                                                    break;
                                                                                 }
                                                                                 §§goto(addr1191);
                                                                              }
                                                                              §§goto(addr1161);
                                                                           }
                                                                           addr678:
                                                                           this._needShopConfigs = new Vector.<ConfigNeedDTO>();
                                                                           if(!_loc18_)
                                                                           {
                                                                              if(param1.nd != null)
                                                                              {
                                                                                 if(_loc17_ || Boolean(this))
                                                                                 {
                                                                                 }
                                                                                 §§goto(addr1069);
                                                                              }
                                                                              addr744:
                                                                              this._needRequireConfigs = new Vector.<ConfigNeedRequireDTO>();
                                                                              if(!(_loc18_ && Boolean(this)))
                                                                              {
                                                                                 if(param1.nq != null)
                                                                                 {
                                                                                    if(_loc18_ && Boolean(param1))
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr1069);
                                                                                 }
                                                                                 §§goto(addr825);
                                                                              }
                                                                              addr768:
                                                                              §§push(0);
                                                                              if(!_loc18_)
                                                                              {
                                                                                 addr771:
                                                                                 _loc15_ = §§pop();
                                                                                 if(_loc17_ || Boolean(param1))
                                                                                 {
                                                                                    _loc16_ = param1.nq;
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§hasnext(_loc16_,_loc15_));
                                                                                       if(!(_loc18_ && Boolean(this)))
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             _loc9_ = §§nextvalue(_loc15_,_loc16_);
                                                                                             if(!_loc18_)
                                                                                             {
                                                                                                this._needRequireConfigs.push(new ConfigNeedRequireDTO(_loc9_));
                                                                                             }
                                                                                             continue;
                                                                                          }
                                                                                          if(_loc17_)
                                                                                          {
                                                                                             §§goto(addr809);
                                                                                          }
                                                                                          §§goto(addr1171);
                                                                                       }
                                                                                       break loop1;
                                                                                    }
                                                                                 }
                                                                                 addr906:
                                                                                 if(_loc17_)
                                                                                 {
                                                                                    addr909:
                                                                                    this._maxResidents = this.getMaxResidents();
                                                                                    if(!(_loc18_ && Boolean(param1)))
                                                                                    {
                                                                                       if(param1.edc)
                                                                                       {
                                                                                          if(_loc17_)
                                                                                          {
                                                                                             this._educationSteps = new Vector.<ConfigEducationStepDTO>();
                                                                                             if(!_loc18_)
                                                                                             {
                                                                                                §§push(0);
                                                                                                if(_loc18_ && Boolean(_loc3_))
                                                                                                {
                                                                                                }
                                                                                             }
                                                                                             §§goto(addr1082);
                                                                                          }
                                                                                          §§goto(addr1087);
                                                                                       }
                                                                                       addr985:
                                                                                       this._educationBasicTime = param1.et;
                                                                                       if(_loc17_)
                                                                                       {
                                                                                          §§goto(addr825);
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§goto(addr1010);
                                                                              }
                                                                              _loc15_ = §§pop();
                                                                              if(_loc17_)
                                                                              {
                                                                                 _loc16_ = param1.edc;
                                                                                 loop9:
                                                                                 while(true)
                                                                                 {
                                                                                    §§push(§§hasnext(_loc16_,_loc15_));
                                                                                    if(_loc17_)
                                                                                    {
                                                                                       while(true)
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             _loc11_ = §§nextvalue(_loc15_,_loc16_);
                                                                                             if(_loc17_ || Boolean(param1))
                                                                                             {
                                                                                                this._educationSteps.push(new ConfigEducationStepDTO(_loc11_));
                                                                                             }
                                                                                             continue loop9;
                                                                                          }
                                                                                          if(_loc18_)
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr1171);
                                                                                       }
                                                                                       addr971:
                                                                                    }
                                                                                    §§goto(addr1191);
                                                                                 }
                                                                              }
                                                                           }
                                                                           §§goto(addr1069);
                                                                        }
                                                                        addr445:
                                                                        this._activePhases = new Vector.<ConfigPhaseDTO>();
                                                                        if(_loc17_)
                                                                        {
                                                                           if(param1.aph != null)
                                                                           {
                                                                              if(!(_loc18_ && Boolean(_loc2_)))
                                                                              {
                                                                                 §§push(0);
                                                                                 if(!(_loc18_ && Boolean(_loc3_)))
                                                                                 {
                                                                                    _loc15_ = §§pop();
                                                                                    if(_loc17_)
                                                                                    {
                                                                                       _loc16_ = param1.aph;
                                                                                       while(true)
                                                                                       {
                                                                                          §§push(§§hasnext(_loc16_,_loc15_));
                                                                                          if(!_loc18_)
                                                                                          {
                                                                                             if(§§pop())
                                                                                             {
                                                                                                _loc5_ = §§nextvalue(_loc15_,_loc16_);
                                                                                                if(_loc17_ || Boolean(_loc3_))
                                                                                                {
                                                                                                   this._activePhases.push(new ConfigPhaseDTO(_loc5_));
                                                                                                }
                                                                                                continue;
                                                                                             }
                                                                                             if(_loc17_ || Boolean(_loc3_))
                                                                                             {
                                                                                                if(!(_loc18_ && Boolean(_loc2_)))
                                                                                                {
                                                                                                   if(_loc17_ || Boolean(param1))
                                                                                                   {
                                                                                                   }
                                                                                                }
                                                                                                addr601:
                                                                                                if(_loc17_)
                                                                                                {
                                                                                                   addr604:
                                                                                                   this._globalBuffs = new Vector.<ConfigOutputDTO>();
                                                                                                   if(!_loc18_)
                                                                                                   {
                                                                                                      addr612:
                                                                                                      if(param1.gbu != null)
                                                                                                      {
                                                                                                         if(!_loc18_)
                                                                                                         {
                                                                                                            §§push(0);
                                                                                                            if(_loc17_ || Boolean(param1))
                                                                                                            {
                                                                                                               §§goto(addr626);
                                                                                                            }
                                                                                                         }
                                                                                                         §§goto(addr1069);
                                                                                                      }
                                                                                                      §§goto(addr670);
                                                                                                   }
                                                                                                   §§goto(addr768);
                                                                                                }
                                                                                                §§goto(addr678);
                                                                                             }
                                                                                          }
                                                                                          break;
                                                                                       }
                                                                                       §§goto(addr971);
                                                                                    }
                                                                                    addr708:
                                                                                    _loc16_ = param1.nd;
                                                                                    while(true)
                                                                                    {
                                                                                       §§push(§§hasnext(_loc16_,_loc15_));
                                                                                       if(!(_loc18_ && Boolean(_loc2_)))
                                                                                       {
                                                                                          if(§§pop())
                                                                                          {
                                                                                             _loc8_ = §§nextvalue(_loc15_,_loc16_);
                                                                                             if(!_loc18_)
                                                                                             {
                                                                                                this._needShopConfigs.push(new ConfigNeedDTO(_loc8_));
                                                                                             }
                                                                                             continue;
                                                                                          }
                                                                                          if(_loc17_)
                                                                                          {
                                                                                             if(_loc17_)
                                                                                             {
                                                                                                addr741:
                                                                                                if(_loc17_)
                                                                                                {
                                                                                                   §§goto(addr744);
                                                                                                }
                                                                                                §§goto(addr997);
                                                                                             }
                                                                                             addr868:
                                                                                             _loc16_ = param1.tag;
                                                                                             if(_loc17_ || Boolean(_loc2_))
                                                                                             {
                                                                                                while(true)
                                                                                                {
                                                                                                   §§push(§§hasnext(_loc16_,_loc15_));
                                                                                                   if(!(_loc18_ && Boolean(_loc3_)))
                                                                                                   {
                                                                                                      if(!§§pop())
                                                                                                      {
                                                                                                         if(!_loc18_)
                                                                                                         {
                                                                                                            if(_loc17_)
                                                                                                            {
                                                                                                               §§goto(addr906);
                                                                                                            }
                                                                                                         }
                                                                                                      }
                                                                                                      else
                                                                                                      {
                                                                                                         _loc10_ = §§nextvalue(_loc15_,_loc16_);
                                                                                                         if(_loc18_)
                                                                                                         {
                                                                                                            continue;
                                                                                                         }
                                                                                                      }
                                                                                                   }
                                                                                                   break;
                                                                                                }
                                                                                                §§goto(addr1038);
                                                                                                addr892:
                                                                                             }
                                                                                             while(true)
                                                                                             {
                                                                                                this._tagIds.push(_loc10_);
                                                                                                §§goto(addr892);
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr1046);
                                                                                       }
                                                                                       break loop1;
                                                                                    }
                                                                                 }
                                                                                 addr860:
                                                                                 _loc15_ = §§pop();
                                                                                 if(!(_loc18_ && Boolean(param1)))
                                                                                 {
                                                                                    §§goto(addr868);
                                                                                 }
                                                                                 §§goto(addr1087);
                                                                              }
                                                                              §§goto(addr1134);
                                                                           }
                                                                           this._destructionPhases = new Vector.<ConfigPhaseDTO>();
                                                                           if(_loc17_)
                                                                           {
                                                                           }
                                                                           §§goto(addr1057);
                                                                        }
                                                                        §§goto(addr670);
                                                                     }
                                                                     addr545:
                                                                     §§push(0);
                                                                     if(!(_loc18_ && Boolean(this)))
                                                                     {
                                                                        _loc15_ = §§pop();
                                                                        if(!(_loc18_ && Boolean(this)))
                                                                        {
                                                                           _loc16_ = param1.dph;
                                                                           while(true)
                                                                           {
                                                                              §§push(§§hasnext(_loc16_,_loc15_));
                                                                              if(!_loc18_)
                                                                              {
                                                                                 break loop0;
                                                                              }
                                                                              §§goto(addr1191);
                                                                           }
                                                                           addr580:
                                                                        }
                                                                     }
                                                                     §§goto(addr860);
                                                                  }
                                                                  if(param1.tag != null)
                                                                  {
                                                                     if(!(_loc18_ && Boolean(this)))
                                                                     {
                                                                        addr857:
                                                                        §§push(0);
                                                                        if(!_loc18_)
                                                                        {
                                                                           §§goto(addr860);
                                                                        }
                                                                        §§goto(addr1087);
                                                                     }
                                                                     §§goto(addr1069);
                                                                  }
                                                                  §§goto(addr909);
                                                               }
                                                               addr442:
                                                               if(_loc17_)
                                                               {
                                                                  §§goto(addr445);
                                                               }
                                                               §§goto(addr857);
                                                            }
                                                            addr974:
                                                            if(_loc18_ && Boolean(param1))
                                                            {
                                                            }
                                                            §§goto(addr1049);
                                                         }
                                                         else
                                                         {
                                                            _loc3_ = §§nextvalue(_loc15_,_loc16_);
                                                            if(_loc18_ && Boolean(param1))
                                                            {
                                                               continue;
                                                            }
                                                         }
                                                      }
                                                      break;
                                                   }
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc17_)
                                                         {
                                                            if(_loc17_)
                                                            {
                                                               if(_loc18_)
                                                               {
                                                               }
                                                               §§goto(addr1069);
                                                            }
                                                            §§goto(addr1087);
                                                         }
                                                         §§goto(addr1171);
                                                      }
                                                      else
                                                      {
                                                         _loc13_ = §§nextvalue(_loc15_,_loc16_);
                                                         if(_loc17_)
                                                         {
                                                            this._playfieldRestrictions.push(new ConfigPlayfieldItemPlayfieldRestrictionDTO(_loc13_));
                                                         }
                                                         §§goto(addr1117);
                                                      }
                                                   }
                                                   addr367:
                                                }
                                                while(true)
                                                {
                                                   this._zLevels.push(_loc3_);
                                                   §§goto(addr367);
                                                }
                                             }
                                             _loc16_ = param1.cph;
                                             while(true)
                                             {
                                                §§push(§§hasnext(_loc16_,_loc15_));
                                                if(_loc17_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      _loc4_ = §§nextvalue(_loc15_,_loc16_);
                                                      if(!_loc18_)
                                                      {
                                                         this._constructionPhases.push(new ConfigPhaseDTO(_loc4_));
                                                      }
                                                      continue;
                                                   }
                                                   if(_loc17_)
                                                   {
                                                      if(!_loc18_)
                                                      {
                                                         §§goto(addr442);
                                                      }
                                                      §§goto(addr1049);
                                                   }
                                                   §§goto(addr974);
                                                }
                                                break;
                                             }
                                             §§goto(addr656);
                                          }
                                          _loc15_ = §§pop();
                                          if(!(_loc18_ && Boolean(this)))
                                          {
                                             §§goto(addr1046);
                                          }
                                          §§goto(addr1171);
                                       }
                                       if(param1.dph != null)
                                       {
                                          if(_loc17_ || Boolean(_loc3_))
                                          {
                                             §§goto(addr545);
                                          }
                                          §§goto(addr612);
                                       }
                                       §§goto(addr604);
                                    }
                                    §§push(0);
                                    if(!(_loc18_ && Boolean(_loc2_)))
                                    {
                                       _loc15_ = §§pop();
                                       if(_loc17_)
                                       {
                                          §§goto(addr708);
                                       }
                                       §§goto(addr741);
                                    }
                                    §§goto(addr771);
                                 }
                                 if(!_loc18_)
                                 {
                                    §§goto(addr985);
                                 }
                                 §§goto(addr1082);
                              }
                              if(!(_loc18_ && Boolean(param1)))
                              {
                                 §§goto(addr601);
                              }
                              §§goto(addr667);
                           }
                           break;
                        }
                        while(true)
                        {
                           if(!§§pop())
                           {
                              if(!_loc18_)
                              {
                                 §§goto(addr586);
                              }
                              §§goto(addr974);
                           }
                           else
                           {
                              _loc6_ = §§nextvalue(_loc15_,_loc16_);
                              if(!_loc18_)
                              {
                                 this._destructionPhases.push(new ConfigPhaseDTO(_loc6_));
                              }
                              §§goto(addr580);
                           }
                        }
                     }
                     this._itemType = param1.it;
                     if(!(_loc18_ && Boolean(param1)))
                     {
                        this._preload = param1.fp;
                        if(_loc18_ && Boolean(param1))
                        {
                        }
                     }
                     addr141:
                     this._buyable = param1.b;
                     if(_loc17_)
                     {
                        this._giftable = param1.g;
                        if(!_loc18_)
                        {
                           this._moveable = param1.m;
                           if(_loc17_ || Boolean(_loc2_))
                           {
                              addr164:
                              this._localeId = param1.fl;
                              if(_loc17_)
                              {
                              }
                              addr226:
                              this._sizeX = param1.x;
                              if(!(_loc18_ && Boolean(this)))
                              {
                                 addr237:
                                 this._sizeY = param1.y;
                                 if(_loc18_ && Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr266);
                              }
                           }
                           addr181:
                           this._nextConfigId = param1.uic;
                           if(!(_loc18_ && Boolean(_loc2_)))
                           {
                              this._upgradeable = param1.up;
                              if(!(_loc18_ && Boolean(_loc2_)))
                              {
                                 addr203:
                                 this._destroyable = param1.d;
                                 if(!_loc18_)
                                 {
                                    this._walkable = param1.w;
                                    if(_loc18_)
                                    {
                                    }
                                    §§goto(addr226);
                                 }
                                 §§goto(addr237);
                              }
                           }
                           this._driveable = param1.dr;
                           if(!(_loc18_ && Boolean(param1)))
                           {
                              §§goto(addr226);
                           }
                        }
                     }
                     this._maxHarvestCount = param1.upc;
                     if(_loc17_ || Boolean(_loc2_))
                     {
                        §§goto(addr181);
                     }
                     §§goto(addr203);
                  }
                  this._permissionConfigId = param1.cpi;
                  if(_loc17_)
                  {
                     this._maxProfessionalAmount = param1.ps;
                     if(_loc18_)
                     {
                     }
                     §§goto(addr266);
                  }
               }
            }
            this._levelId = param1.l;
            if(_loc17_ || Boolean(param1))
            {
               this._sellable = param1.s;
               if(!_loc18_)
               {
                  §§goto(addr141);
               }
               §§goto(addr164);
            }
         }
         this._configSecurityGrades = new Vector.<ConfigSecurityGradeDTO>();
         §§goto(addr266);
      }
      
      private function getMaxResidents() : Number
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         var _loc1_:Vector.<ConfigPhaseDTO> = this.getAllPhasesByType(ServerPhaseTypes.RESIDENT);
         if(_loc2_ || _loc2_)
         {
            §§push(_loc1_ == null);
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(!§§pop());
               if(_loc2_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ && Boolean(this))
                     {
                     }
                  }
               }
               §§pop();
               §§goto(addr91);
            }
            if(§§pop())
            {
               if(_loc3_)
               {
               }
            }
            §§goto(addr99);
         }
         if(_loc1_[0].listEntryOutputs[0])
         {
            if(_loc2_ || _loc3_)
            {
               addr91:
               if(_loc2_ || _loc3_)
               {
                  §§push(_loc1_.length > 0);
               }
               return _loc1_[0].listEntryOutputs[0].outputAmount;
            }
         }
         addr99:
         return 0;
      }
      
      private function sortOrder(param1:ConfigPlayfieldItemImprovementSlotDTO, param2:ConfigPlayfieldItemImprovementSlotDTO) : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!_loc3_)
         {
            §§goto(addr81);
         }
         §§push(param1.orderId);
         if(_loc4_ || Boolean(param2))
         {
            §§goto(addr66);
         }
         addr81:
         §§push(param1.orderId);
         if(_loc4_)
         {
            §§push(param2.orderId);
            if(_loc4_)
            {
               if(§§pop() > §§pop())
               {
                  addr71:
                  if(_loc4_)
                  {
                     §§push(1);
                     if(!(_loc3_ && _loc3_))
                     {
                        return §§pop();
                     }
                     addr66:
                     §§push(param2.orderId);
                  }
                  §§push(-1);
                  if(!(_loc3_ && Boolean(param2)))
                  {
                     return §§pop();
                  }
               }
            }
            if(§§pop() < §§pop())
            {
               if(!_loc3_)
               {
                  §§goto(addr71);
               }
            }
            §§push(0);
         }
         return §§pop();
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function set id(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._id = param1;
         }
      }
      
      public function get gfxId() : Number
      {
         return this._gfxId;
      }
      
      public function set gfxId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._gfxId = param1;
         }
      }
      
      public function get itemType() : Number
      {
         throw new IllegalOperationError("Deprecated use class or tags instead");
      }
      
      public function set itemType(param1:Number) : void
      {
         throw new IllegalOperationError("Deprecated use class or tags instead");
      }
      
      public function get preload() : Boolean
      {
         return this._preload;
      }
      
      public function set preload(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc2_))
         {
            this._preload = param1;
         }
      }
      
      public function get buildMode() : Number
      {
         return this._buildMode;
      }
      
      public function set buildMode(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._buildMode = param1;
         }
      }
      
      public function get levelId() : Number
      {
         return this._levelId;
      }
      
      public function set levelId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(this))
         {
            this._levelId = param1;
         }
      }
      
      public function get sellable() : Boolean
      {
         return this._sellable;
      }
      
      public function set sellable(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc2_))
         {
            this._sellable = param1;
         }
      }
      
      public function get buyable() : Boolean
      {
         return this._buyable;
      }
      
      public function set buyable(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._buyable = param1;
         }
      }
      
      public function get giftable() : Boolean
      {
         return this._giftable;
      }
      
      public function set giftable(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._giftable = param1;
         }
      }
      
      public function get moveable() : Boolean
      {
         return this._moveable;
      }
      
      public function set moveable(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._moveable = param1;
         }
      }
      
      public function get destroyable() : Boolean
      {
         return this._destroyable;
      }
      
      public function set destroyable(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._destroyable = param1;
         }
      }
      
      public function get walkable() : Boolean
      {
         return this._walkable;
      }
      
      public function set walkable(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._walkable = param1;
         }
      }
      
      public function get driveable() : Boolean
      {
         return this._driveable;
      }
      
      public function set driveable(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            this._driveable = param1;
         }
      }
      
      public function get sizeX() : Number
      {
         return this._sizeX;
      }
      
      public function set sizeX(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._sizeX = param1;
         }
      }
      
      public function get sizeY() : Number
      {
         return this._sizeY;
      }
      
      public function set sizeY(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._sizeY = param1;
         }
      }
      
      public function get zLevels() : Vector.<Number>
      {
         return this._zLevels;
      }
      
      public function set zLevels(param1:Vector.<Number>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._zLevels = param1;
         }
      }
      
      public function log(param1:int, param2:int) : void
      {
      }
      
      public function get destructionPhases() : Vector.<ConfigPhaseDTO>
      {
         return this._destructionPhases;
      }
      
      public function get needShopConfigs() : Vector.<ConfigNeedDTO>
      {
         return this._needShopConfigs;
      }
      
      public function get upgradeConfig() : ConfigUpgradeVo
      {
         return this._upgradeConfig;
      }
      
      public function get globalBuffs() : Vector.<ConfigOutputDTO>
      {
         var _loc16_:Boolean = false;
         var _loc17_:Boolean = true;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc4_:ConfigOutputDTO = null;
         var _loc5_:Boolean = false;
         var _loc6_:ConfigOutputDTO = null;
         var _loc7_:ConfigOutputDTO = null;
         var _loc8_:* = false;
         var _loc9_:ConfigOutputDTO = null;
         var _loc1_:Vector.<ConfigOutputDTO> = new Vector.<ConfigOutputDTO>();
         var _loc10_:int = 0;
         var _loc11_:* = this.constructionPhases;
         while(true)
         {
            §§push(§§hasnext(_loc11_,_loc10_));
            if(!(_loc16_ && Boolean(_loc2_)))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc10_,_loc11_);
                  if(!_loc16_)
                  {
                     var _loc12_:int = 0;
                     if(!(_loc16_ && Boolean(_loc2_)))
                     {
                        loop1:
                        for each(_loc4_ in _loc2_.listEntryOutputs)
                        {
                           §§push(_loc4_.resourceConfig);
                           if(!(_loc16_ && Boolean(_loc1_)))
                           {
                              if(§§pop() != null)
                              {
                                 if(_loc17_)
                                 {
                                    §§push(_loc4_.resourceConfig);
                                 }
                                 loop2:
                                 while(true)
                                 {
                                    §§push(0);
                                    if(!_loc16_)
                                    {
                                       break;
                                    }
                                    addr242:
                                    while(true)
                                    {
                                       switch(§§pop())
                                       {
                                          case 0:
                                          case 1:
                                          case 2:
                                          case 3:
                                          case 4:
                                             _loc5_ = false;
                                             if(_loc16_)
                                             {
                                                continue loop1;
                                                break;
                                             }
                                             continue loop2;
                                          default:
                                             continue loop1;
                                       }
                                    }
                                 }
                                 for each(_loc6_ in _loc1_)
                                 {
                                    if(_loc6_.configId == _loc4_.configId)
                                    {
                                       if(_loc17_)
                                       {
                                          _loc5_ = true;
                                       }
                                       break;
                                    }
                                 }
                                 if(_loc17_)
                                 {
                                    if(_loc5_)
                                    {
                                       if(!_loc16_)
                                       {
                                          continue;
                                       }
                                    }
                                    else
                                    {
                                       _loc1_.push(_loc4_);
                                    }
                                 }
                              }
                              continue;
                           }
                           var _loc14_:* = §§pop().type;
                           if(!_loc16_)
                           {
                              §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                              if(_loc17_)
                              {
                                 §§push(_loc14_);
                                 if(_loc17_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc17_ || Boolean(_loc2_))
                                       {
                                       }
                                       addr241:
                                       §§goto(addr242);
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                       if(!_loc16_)
                                       {
                                          §§push(_loc14_);
                                          if(_loc16_ && Boolean(_loc2_))
                                          {
                                          }
                                          addr217:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc16_)
                                             {
                                                addr220:
                                                §§push(3);
                                                if(_loc17_)
                                                {
                                                   addr223:
                                                }
                                                else
                                                {
                                                   addr236:
                                                }
                                             }
                                             §§goto(addr241);
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_POPULATION);
                                          }
                                       }
                                       addr214:
                                       §§push(_loc14_);
                                       if(!_loc16_)
                                       {
                                          §§goto(addr217);
                                       }
                                       addr227:
                                       if(§§pop() !== §§pop())
                                       {
                                          §§push(5);
                                       }
                                       §§goto(addr241);
                                    }
                                    §§goto(addr241);
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc17_)
                                    {
                                       §§push(1);
                                       if(_loc17_ || Boolean(_loc1_))
                                       {
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr220);
                                    }
                                    §§goto(addr236);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                    if(_loc17_)
                                    {
                                       §§push(_loc14_);
                                       if(_loc17_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc17_ || Boolean(_loc1_))
                                             {
                                                §§push(2);
                                                if(_loc17_)
                                                {
                                                   addr204:
                                                }
                                             }
                                             else
                                             {
                                                §§goto(addr220);
                                             }
                                             §§goto(addr223);
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                             if(_loc16_ && Boolean(_loc1_))
                                             {
                                             }
                                          }
                                       }
                                       §§goto(addr227);
                                    }
                                    §§goto(addr214);
                                 }
                              }
                              §§goto(addr214);
                              §§push(_loc14_);
                           }
                           §§push(0);
                           if(!_loc17_)
                           {
                              §§goto(addr204);
                           }
                           §§goto(addr241);
                        }
                     }
                  }
                  continue;
               }
               if(!(_loc16_ && Boolean(_loc1_)))
               {
                  if(!_loc16_)
                  {
                     if(_loc17_ || Boolean(_loc1_))
                     {
                        _loc10_ = 0;
                        if(_loc17_)
                        {
                        }
                        addr525:
                     }
                     return _loc1_;
                  }
                  _loc11_ = this.activePhases;
                  §§push(§§hasnext(_loc11_,_loc10_));
                  break;
               }
               §§goto(addr525);
            }
            break;
         }
         while(§§pop())
         {
            _loc3_ = §§nextvalue(_loc10_,_loc11_);
            if(_loc17_)
            {
               if(_loc3_.phaseType == ServerPhaseTypes.ACTIVATION)
               {
                  if(!_loc16_)
                  {
                     _loc12_ = 0;
                     if(!_loc16_)
                     {
                        loop6:
                        for each(_loc7_ in _loc3_.listEntryOutputs)
                        {
                           §§push(_loc7_.resourceConfig);
                           if(_loc17_)
                           {
                              if(§§pop() == null)
                              {
                                 continue;
                              }
                              if(_loc16_ && Boolean(this))
                              {
                                 continue;
                              }
                              §§push(_loc7_.resourceConfig);
                           }
                           _loc14_ = §§pop().type;
                           if(_loc17_)
                           {
                              §§push(ServerResConst.RESOURCE_ENERGY_NEGATIVE);
                              if(!(_loc16_ && Boolean(this)))
                              {
                                 §§push(_loc14_);
                                 if(!_loc16_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!_loc16_)
                                       {
                                          §§push(0);
                                          if(_loc16_)
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr488:
                                          §§push(3);
                                          if(_loc16_ && Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       addr511:
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_ENERGY_POSITIVE);
                                       if(_loc16_ && Boolean(_loc2_))
                                       {
                                       }
                                       addr477:
                                       §§push(_loc14_);
                                       if(!_loc16_)
                                       {
                                          addr480:
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc17_ || Boolean(_loc2_))
                                             {
                                                §§goto(addr488);
                                             }
                                          }
                                          else
                                          {
                                             addr506:
                                             §§push(ServerResConst.RESOURCE_POPULATION);
                                             §§push(_loc14_);
                                          }
                                          addr508:
                                          §§push(4);
                                          if(_loc17_)
                                          {
                                             §§goto(addr511);
                                          }
                                       }
                                       if(§§pop() === §§pop())
                                       {
                                          §§goto(addr508);
                                       }
                                       else
                                       {
                                          §§push(5);
                                       }
                                    }
                                    addr516:
                                    while(true)
                                    {
                                       switch(§§pop())
                                       {
                                          case 0:
                                          case 1:
                                          case 2:
                                          case 3:
                                          case 4:
                                             §§push(0);
                                             if(!_loc16_)
                                             {
                                                for each(_loc9_ in _loc1_)
                                                {
                                                   if(_loc17_)
                                                   {
                                                      §§push(RandomUtilities.isEqual(_loc9_,_loc7_));
                                                      if(_loc17_)
                                                      {
                                                         if(§§pop())
                                                         {
                                                            if(_loc16_ && Boolean(this))
                                                            {
                                                               continue;
                                                            }
                                                            §§push(true);
                                                            if(_loc16_ && Boolean(_loc1_))
                                                            {
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(false);
                                                         }
                                                         _loc8_ = §§pop();
                                                         continue;
                                                      }
                                                      _loc8_ = §§pop();
                                                      if(!_loc16_)
                                                      {
                                                         break;
                                                      }
                                                   }
                                                }
                                                if(_loc17_)
                                                {
                                                   if(!_loc8_)
                                                   {
                                                      if(_loc17_)
                                                      {
                                                      }
                                                   }
                                                   break;
                                                }
                                                _loc1_.push(_loc7_);
                                                break;
                                             }
                                             continue;
                                       }
                                       continue loop6;
                                    }
                                 }
                                 addr456:
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc16_)
                                    {
                                    }
                                    §§goto(addr516);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_HAPPINESS_POSITIVE);
                                    if(_loc17_ || Boolean(_loc1_))
                                    {
                                       §§goto(addr477);
                                    }
                                    §§goto(addr506);
                                 }
                              }
                              §§push(_loc14_);
                              if(_loc17_ || Boolean(_loc2_))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc17_ || Boolean(_loc1_))
                                    {
                                       §§push(1);
                                       if(!_loc17_)
                                       {
                                          §§goto(addr511);
                                       }
                                    }
                                    §§goto(addr516);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_HAPPINESS_NEGATIVE);
                                    if(!_loc16_)
                                    {
                                       §§push(_loc14_);
                                       if(!_loc16_)
                                       {
                                          §§goto(addr456);
                                       }
                                       §§goto(addr480);
                                    }
                                    §§goto(addr506);
                                 }
                              }
                              §§goto(addr477);
                           }
                           §§push(2);
                           if(_loc16_ && Boolean(this))
                           {
                              §§goto(addr511);
                           }
                           §§goto(addr516);
                        }
                     }
                  }
               }
            }
         }
         §§goto(addr524);
      }
      
      public function get activePhases() : Vector.<ConfigPhaseDTO>
      {
         return this._activePhases;
      }
      
      public function getActivePhaseByOrderId(param1:int) : ConfigPhaseDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:int = 0;
         var _loc4_:* = this._activePhases;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(_loc5_)
               {
                  break;
               }
               if(_loc2_.phaseOrderId == param1)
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
      
      public function get constructionPhases() : Vector.<ConfigPhaseDTO>
      {
         return this._constructionPhases;
      }
      
      public function getConstructionPhaseByOrderId(param1:int) : ConfigPhaseDTO
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:int = 0;
         for each(_loc2_ in this._constructionPhases)
         {
            if(_loc5_ || Boolean(_loc3_))
            {
               if(_loc2_.phaseOrderId == param1)
               {
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function set animatedSwfPath(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._animatedSwfPath = param1;
         }
      }
      
      public function get animatedSwfPath() : String
      {
         return this._animatedSwfPath;
      }
      
      public function get animatedSwfName() : String
      {
         return this._animatedSwfName;
      }
      
      public function set animatedSwfName(param1:String) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._animatedSwfName = param1;
         }
      }
      
      public function set unlockLevel(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(param1)))
         {
            this._unlockLevel = param1;
         }
      }
      
      public function get unlockLevel() : Number
      {
         return this._unlockLevel;
      }
      
      public function getFirstPhaseByType(param1:String) : ConfigPhaseDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigPhaseDTO = null;
         var _loc3_:* = 0;
         var _loc4_:* = this._activePhases;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(_loc6_)
            {
               if(!§§pop())
               {
                  if(_loc6_)
                  {
                     §§goto(addr168);
                  }
                  addr168:
                  if(_loc6_)
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(_loc6_)
                        {
                           _loc3_ = §§pop();
                           if(_loc6_ || Boolean(_loc3_))
                           {
                              _loc4_ = this._constructionPhases;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc4_,_loc3_));
                                 if(!_loc5_)
                                 {
                                    if(§§pop())
                                    {
                                       _loc2_ = §§nextvalue(_loc3_,_loc4_);
                                       if(!_loc5_)
                                       {
                                          if(_loc2_.phaseType == param1)
                                          {
                                             if(!_loc5_)
                                             {
                                                break;
                                             }
                                          }
                                       }
                                       continue;
                                    }
                                    if(!(_loc5_ && Boolean(_loc3_)))
                                    {
                                       if(_loc5_)
                                       {
                                       }
                                       addr127:
                                       _loc4_ = this._destructionPhases;
                                       while(true)
                                       {
                                          §§push(§§hasnext(_loc4_,_loc3_));
                                          break loop0;
                                       }
                                    }
                                 }
                                 break loop0;
                              }
                              return _loc2_;
                           }
                           if(_loc6_)
                           {
                           }
                           §§goto(addr169);
                        }
                        addr119:
                        _loc3_ = §§pop();
                        if(!(_loc5_ && Boolean(param1)))
                        {
                           §§goto(addr127);
                        }
                     }
                     §§goto(addr119);
                     §§push(0);
                  }
                  addr169:
               }
               _loc2_ = §§nextvalue(_loc3_,_loc4_);
               if(_loc6_ || Boolean(_loc2_))
               {
                  if(_loc2_.phaseType == param1)
                  {
                     if(!_loc5_)
                     {
                        return _loc2_;
                     }
                  }
               }
               continue;
               return null;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc2_ = §§nextvalue(_loc3_,_loc4_);
               if(!(_loc5_ && Boolean(this)))
               {
                  if(_loc2_.phaseType == param1)
                  {
                     if(!(_loc5_ && Boolean(_loc2_)))
                     {
                        return _loc2_;
                     }
                  }
               }
               continue;
            }
            §§goto(addr167);
         }
      }
      
      public function getAllPhasesByType(param1:String) : Vector.<ConfigPhaseDTO>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigPhaseDTO = null;
         var _loc2_:Vector.<ConfigPhaseDTO> = new Vector.<ConfigPhaseDTO>();
         var _loc4_:* = 0;
         var _loc5_:* = this._activePhases;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc5_,_loc4_));
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               if(§§pop())
               {
                  _loc3_ = §§nextvalue(_loc4_,_loc5_);
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     if(_loc3_.phaseType == param1)
                     {
                        if(_loc7_)
                        {
                           _loc2_.push(_loc3_);
                        }
                     }
                  }
                  continue;
               }
               if(!(_loc6_ && Boolean(this)))
               {
                  if(_loc7_)
                  {
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        §§push(0);
                        if(!_loc6_)
                        {
                           _loc4_ = §§pop();
                           if(_loc6_)
                           {
                           }
                           addr133:
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(0);
                           }
                        }
                        _loc4_ = §§pop();
                        if(_loc7_ || Boolean(this))
                        {
                           _loc5_ = this._destructionPhases;
                           while(true)
                           {
                              §§push(§§hasnext(_loc5_,_loc4_));
                              break loop0;
                           }
                        }
                        addr187:
                     }
                     return _loc2_;
                  }
                  _loc5_ = this._constructionPhases;
                  while(true)
                  {
                     §§push(§§hasnext(_loc5_,_loc4_));
                     if(_loc7_)
                     {
                        if(§§pop())
                        {
                           _loc3_ = §§nextvalue(_loc4_,_loc5_);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              if(_loc3_.phaseType == param1)
                              {
                                 if(!_loc6_)
                                 {
                                    _loc2_.push(_loc3_);
                                 }
                              }
                           }
                           continue;
                        }
                        if(_loc7_)
                        {
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              §§goto(addr133);
                           }
                           §§goto(addr187);
                        }
                     }
                     break loop0;
                  }
               }
               §§goto(addr187);
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc3_ = §§nextvalue(_loc4_,_loc5_);
               if(!(_loc6_ && Boolean(param1)))
               {
                  if(_loc3_.phaseType != param1)
                  {
                     continue;
                  }
                  if(_loc6_)
                  {
                     continue;
                  }
               }
               _loc2_.push(_loc3_);
               continue;
            }
            §§goto(addr186);
         }
      }
      
      public function get upgradeable() : Boolean
      {
         return this._upgradeable;
      }
      
      public function get maxHarvestCount() : int
      {
         return this._maxHarvestCount;
      }
      
      public function get permissionConfigId() : Number
      {
         return this._permissionConfigId;
      }
      
      public function get nextConfigId() : Number
      {
         return this._nextConfigId;
      }
      
      public function set nextConfigId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._nextConfigId = param1;
         }
      }
      
      public function get needRequireConfigs() : Vector.<ConfigNeedRequireDTO>
      {
         return this._needRequireConfigs;
      }
      
      public function set needRequireConfigs(param1:Vector.<ConfigNeedRequireDTO>) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._needRequireConfigs = param1;
         }
      }
      
      public function get tagIds() : Vector.<Number>
      {
         return this._tagIds;
      }
      
      public function get tags() : Vector.<String>
      {
         return this._tags;
      }
      
      public function set tags(param1:Vector.<String>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && _loc3_))
         {
            this._tags = param1;
         }
      }
      
      public function get localeId() : String
      {
         return this._localeId;
      }
      
      public function get permissionConfig() : ConfigPlayfieldItemPermissionDTO
      {
         return this._permissionConfig;
      }
      
      public function set permissionConfig(param1:ConfigPlayfieldItemPermissionDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._permissionConfig = param1;
         }
      }
      
      public function get specialHighlighting() : Boolean
      {
         return this._specialHighlighting;
      }
      
      public function set specialHighlighting(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._specialHighlighting = param1;
         }
      }
      
      public function get isPremium() : Boolean
      {
         return this._isPremium;
      }
      
      public function set isPremium(param1:Boolean) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._isPremium = param1;
         }
      }
      
      public function get maxResidents() : Number
      {
         return this._maxResidents;
      }
      
      public function get residents() : Vector.<ResidentVo>
      {
         return this._residents;
      }
      
      public function set residents(param1:Vector.<ResidentVo>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._residents = param1;
         }
      }
      
      public function get isUpgrade() : Boolean
      {
         return this._isUpgrade;
      }
      
      public function set isUpgrade(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._isUpgrade = param1;
         }
      }
      
      public function get configSecurityGrades() : Vector.<ConfigSecurityGradeDTO>
      {
         return this._configSecurityGrades;
      }
      
      public function get maxProfessionalAmount() : int
      {
         return this._maxProfessionalAmount;
      }
      
      public function get virtualObjectOverride() : String
      {
         return this._virtualObjectOverride;
      }
      
      public function set virtualObjectOverride(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && _loc3_))
         {
            this._virtualObjectOverride = param1;
         }
      }
      
      public function get educationSteps() : Vector.<ConfigEducationStepDTO>
      {
         return this._educationSteps;
      }
      
      public function get educationBasicTime() : uint
      {
         return this._educationBasicTime;
      }
      
      public function get configInventoryBagId() : int
      {
         return this._configInventoryBagId;
      }
      
      public function get improvementSlots() : Vector.<ConfigPlayfieldItemImprovementSlotDTO>
      {
         return this._improvementSlots;
      }
      
      public function get playfieldRestrictions() : Vector.<ConfigPlayfieldItemPlayfieldRestrictionDTO>
      {
         return this._playfieldRestrictions;
      }
      
      public function get configMasteryChallengeDTO() : ConfigMasteryChallengeDTO
      {
         return this._configMasteryChallengeDTO;
      }
      
      public function get mysteryOutputPossiblities() : Vector.<ConfigOutputDTO>
      {
         return this._mysteryOutputPossiblities;
      }
      
      public function get upgradeLevel() : int
      {
         return this._upgradeLevel;
      }
      
      public function set upgradeLevel(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._upgradeLevel = param1;
         }
      }
      
      public function get baseValueForRCConstructionCost() : Number
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ConfigOutputDTO = null;
         var _loc1_:Vector.<ConfigPhaseDTO> = this.getAllPhasesByType(ServerPhaseTypes.CREATE_PLACE_PERMISSION);
         if(!_loc4_)
         {
            §§push(_loc1_ == null);
            if(_loc3_)
            {
               §§push(!§§pop());
               if(_loc3_ || _loc3_)
               {
               }
               addr53:
               §§pop();
               if(_loc3_)
               {
                  §§goto(addr60);
               }
            }
            if(§§pop())
            {
               if(!(_loc4_ && Boolean(_loc2_)))
               {
                  §§goto(addr53);
               }
            }
            §§goto(addr60);
         }
         _loc2_ = _loc1_[0].getListEntryOutputByType(ServerOutputConstants.RESOURCE,ServerResConst.RESOURCE_REALCURRENCY);
         if(!_loc4_)
         {
            if(_loc2_ != null)
            {
               if(_loc3_ || Boolean(_loc1_))
               {
               }
            }
            addr60:
            if(_loc1_.length > 0)
            {
            }
            return -1;
         }
         return _loc2_.outputAmount;
      }
   }
}

