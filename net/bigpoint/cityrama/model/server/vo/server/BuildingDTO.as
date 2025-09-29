package net.bigpoint.cityrama.model.server.vo.server
{
   import net.bigpoint.cityrama.model.server.interfaces.ILoggableObject;
   import net.bigpoint.cityrama.model.vo.ConfigFactory;
   
   public class BuildingDTO implements ILoggableObject
   {
      private var _id:Number;
      
      private var _configId:Number;
      
      private var _posX:Number;
      
      private var _posY:Number;
      
      private var _created:Number;
      
      private var _buildingLevel:Number;
      
      private var _condition:Number;
      
      private var _dirty:Number;
      
      private var _active:Boolean;
      
      private var _upgradeCount:int;
      
      private var _activePhases:Vector.<PhaseDTO>;
      
      private var _needProductStock:Vector.<NeedStackDTO>;
      
      private var _emergencyDTO:EmergencyDTO;
      
      private var _professionals:Vector.<ProfessionalDTO>;
      
      private var _improvementSlotIds:Vector.<Number>;
      
      private var _improvements:Vector.<ImprovementDTO>;
      
      private var _lastUpdatedTimeStamp:Number;
      
      private var _config:ConfigPlayfieldItemDTO;
      
      private var _isCorrupt:Boolean = false;
      
      private var _corruptServerObject:Object;
      
      private var _currentMasteryChallenge:MasteryChallengeDTO;
      
      private var _currentMasteryBonus:MasteryBonusDTO;
      
      public function BuildingDTO(param1:Object, param2:ConfigPlayfieldItemDTO)
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Number = NaN;
         var _loc7_:Object = null;
         if(!_loc10_)
         {
            super();
            if(!_loc10_)
            {
               this._id = param1.id;
               if(_loc11_ || Boolean(param2))
               {
                  this._configId = param1.c;
                  if(_loc11_ || Boolean(this))
                  {
                  }
                  addr158:
                  this._activePhases = new Vector.<PhaseDTO>();
                  if(!_loc10_)
                  {
                     addr166:
                     if(!param1.ph)
                     {
                     }
                     §§goto(addr257);
                  }
                  addr169:
                  var _loc8_:* = 0;
                  var _loc9_:* = param1.ph;
                  while(true)
                  {
                     §§push(§§hasnext(_loc9_,_loc8_));
                     if(_loc11_)
                     {
                        if(!§§pop())
                        {
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              if(_loc11_ || Boolean(_loc3_))
                              {
                                 if(!(_loc10_ && Boolean(param2)))
                                 {
                                    addr257:
                                    this._needProductStock = new Vector.<NeedStackDTO>();
                                    if(!_loc10_)
                                    {
                                       if(param1.n)
                                       {
                                          if(!_loc10_)
                                          {
                                             §§push(0);
                                             if(!_loc10_)
                                             {
                                                _loc8_ = §§pop();
                                                if(_loc11_ || Boolean(this))
                                                {
                                                   _loc9_ = param1.n;
                                                   while(true)
                                                   {
                                                      §§push(§§hasnext(_loc9_,_loc8_));
                                                      if(!(_loc10_ && Boolean(param1)))
                                                      {
                                                         if(§§pop())
                                                         {
                                                            _loc4_ = §§nextvalue(_loc8_,_loc9_);
                                                            if(!(_loc10_ && Boolean(this)))
                                                            {
                                                               this._needProductStock.push(new NeedStackDTO(_loc4_));
                                                            }
                                                            continue;
                                                         }
                                                         if(_loc11_ || Boolean(this))
                                                         {
                                                            if(!_loc10_)
                                                            {
                                                               if(_loc10_)
                                                               {
                                                               }
                                                               addr543:
                                                               addr492:
                                                               if(param1.imp)
                                                               {
                                                                  if(!(_loc10_ && Boolean(param2)))
                                                                  {
                                                                     addr502:
                                                                     §§push(0);
                                                                     if(_loc11_ || Boolean(param1))
                                                                     {
                                                                        addr510:
                                                                        _loc8_ = §§pop();
                                                                        if(!_loc10_)
                                                                        {
                                                                           addr513:
                                                                           _loc9_ = param1.imp;
                                                                           loop1:
                                                                           while(true)
                                                                           {
                                                                              §§push(§§hasnext(_loc9_,_loc8_));
                                                                              addr538:
                                                                              while(true)
                                                                              {
                                                                                 if(!§§pop())
                                                                                 {
                                                                                    break loop1;
                                                                                 }
                                                                                 _loc7_ = §§nextvalue(_loc8_,_loc9_);
                                                                                 if(_loc11_ || Boolean(param2))
                                                                                 {
                                                                                    this._improvements.push(new ImprovementDTO(_loc7_));
                                                                                 }
                                                                                 continue loop1;
                                                                              }
                                                                           }
                                                                        }
                                                                        if(_loc11_)
                                                                        {
                                                                        }
                                                                        addr576:
                                                                        if(param1.m)
                                                                        {
                                                                           addr611:
                                                                           if(_loc11_)
                                                                           {
                                                                              §§push(this._currentMasteryBonus);
                                                                              if(!_loc10_)
                                                                              {
                                                                                 §§push(§§pop() == null);
                                                                                 if(_loc11_)
                                                                                 {
                                                                                    if(!§§pop())
                                                                                    {
                                                                                       if(_loc11_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    addr608:
                                                                                    if(§§pop())
                                                                                    {
                                                                                       if(_loc11_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                 }
                                                                                 §§pop();
                                                                                 if(_loc11_)
                                                                                 {
                                                                                    §§push(this._currentMasteryBonus);
                                                                                 }
                                                                              }
                                                                              §§push(§§pop().highestUnlockedBonusGroup);
                                                                           }
                                                                           this.currentMasteryChallenge = new MasteryChallengeDTO(param1.m);
                                                                        }
                                                                     }
                                                                     §§goto(addr608);
                                                                     §§push(§§pop() < 5);
                                                                  }
                                                               }
                                                               if(param1.mb)
                                                               {
                                                                  if(!(_loc10_ && Boolean(param1)))
                                                                  {
                                                                     this._currentMasteryBonus = ConfigFactory.getMasterBonusDTO(param1.mb);
                                                                     if(_loc11_ || Boolean(param2))
                                                                     {
                                                                     }
                                                                     §§goto(addr576);
                                                                  }
                                                                  §§goto(addr611);
                                                               }
                                                               this._config = param2;
                                                               if(_loc11_ || Boolean(param2))
                                                               {
                                                                  §§goto(addr576);
                                                               }
                                                            }
                                                            addr368:
                                                            _loc9_ = param1.pr;
                                                            loop2:
                                                            while(true)
                                                            {
                                                               §§push(§§hasnext(_loc9_,_loc8_));
                                                               if(_loc11_ || Boolean(this))
                                                               {
                                                                  while(true)
                                                                  {
                                                                     if(§§pop())
                                                                     {
                                                                        _loc5_ = §§nextvalue(_loc8_,_loc9_);
                                                                        if(_loc11_ || Boolean(param2))
                                                                        {
                                                                           this._professionals.push(ConfigFactory.buildProfessionalDTO(_loc5_));
                                                                        }
                                                                        continue loop2;
                                                                     }
                                                                     if(!_loc10_)
                                                                     {
                                                                        if(_loc11_)
                                                                        {
                                                                           if(_loc11_)
                                                                           {
                                                                              addr409:
                                                                              this._improvementSlotIds = new Vector.<Number>();
                                                                              if(_loc11_ || Boolean(param1))
                                                                              {
                                                                                 if(param1.sl)
                                                                                 {
                                                                                    if(!_loc10_)
                                                                                    {
                                                                                       addr427:
                                                                                       §§push(0);
                                                                                       if(_loc10_)
                                                                                       {
                                                                                       }
                                                                                       §§goto(addr510);
                                                                                    }
                                                                                    §§goto(addr543);
                                                                                 }
                                                                                 addr479:
                                                                                 this._improvements = new Vector.<ImprovementDTO>();
                                                                                 if(_loc11_ || Boolean(param2))
                                                                                 {
                                                                                    §§goto(addr492);
                                                                                 }
                                                                                 §§goto(addr502);
                                                                              }
                                                                              §§goto(addr543);
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  addr400:
                                                               }
                                                               break;
                                                            }
                                                            §§goto(addr538);
                                                         }
                                                         if(_loc11_ || Boolean(param2))
                                                         {
                                                            if(!_loc10_)
                                                            {
                                                               §§goto(addr479);
                                                            }
                                                            §§goto(addr611);
                                                         }
                                                         §§goto(addr513);
                                                      }
                                                      break;
                                                   }
                                                   loop4:
                                                   while(true)
                                                   {
                                                      if(!§§pop())
                                                      {
                                                         if(_loc11_)
                                                         {
                                                            §§goto(addr468);
                                                         }
                                                         §§goto(addr513);
                                                      }
                                                      else
                                                      {
                                                         _loc6_ = §§nextvalue(_loc8_,_loc9_);
                                                         if(_loc11_ || Boolean(this))
                                                         {
                                                            this._improvementSlotIds.push(_loc6_);
                                                         }
                                                         while(true)
                                                         {
                                                            §§push(§§hasnext(_loc9_,_loc8_));
                                                            if(_loc11_)
                                                            {
                                                               continue loop4;
                                                            }
                                                         }
                                                         addr462:
                                                      }
                                                      §§goto(addr538);
                                                   }
                                                }
                                                addr433:
                                                _loc9_ = param1.sl;
                                                if(_loc10_ && Boolean(param2))
                                                {
                                                }
                                                §§goto(addr462);
                                             }
                                             _loc8_ = §§pop();
                                             if(!_loc10_)
                                             {
                                                §§goto(addr433);
                                             }
                                             §§goto(addr513);
                                          }
                                          addr342:
                                          if(param1.pr)
                                          {
                                             if(_loc11_ || Boolean(this))
                                             {
                                                §§push(0);
                                                if(_loc11_ || Boolean(this))
                                                {
                                                   _loc8_ = §§pop();
                                                   if(_loc11_ || Boolean(param1))
                                                   {
                                                      §§goto(addr368);
                                                   }
                                                   §§goto(addr513);
                                                }
                                             }
                                             §§goto(addr502);
                                          }
                                          §§goto(addr409);
                                       }
                                       this._professionals = new Vector.<ProfessionalDTO>();
                                       if(!_loc10_)
                                       {
                                          §§goto(addr342);
                                       }
                                    }
                                    return;
                                 }
                                 §§goto(addr427);
                              }
                              §§goto(addr368);
                           }
                           §§goto(addr513);
                        }
                        else
                        {
                           _loc3_ = §§nextvalue(_loc8_,_loc9_);
                           if(!(_loc10_ && Boolean(_loc3_)))
                           {
                              if(ConfigFactory.buildPhaseDTOForConfigPlayfieldItem(_loc3_,param2) == null)
                              {
                                 if(_loc10_ && Boolean(param1))
                                 {
                                 }
                                 addr222:
                              }
                              else
                              {
                                 this._activePhases.push(ConfigFactory.buildPhaseDTOForConfigPlayfieldItem(_loc3_,param2));
                              }
                              continue;
                           }
                           this._isCorrupt = true;
                           if(!(_loc10_ && Boolean(param1)))
                           {
                              this._corruptServerObject = param1;
                              if(_loc10_ && Boolean(param2))
                              {
                                 continue;
                              }
                           }
                           §§goto(addr222);
                        }
                     }
                     break;
                  }
                  §§goto(addr400);
               }
               addr89:
               this._buildingLevel = param1.l;
               if(!(_loc10_ && Boolean(param1)))
               {
                  this._condition = param1.co;
                  if(_loc11_)
                  {
                  }
                  §§goto(addr169);
               }
               this._dirty = param1.d;
               if(_loc11_ || Boolean(this))
               {
                  this._active = param1.a;
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     this._upgradeCount = param1.upc;
                     if(_loc11_)
                     {
                     }
                     addr150:
                     this._emergencyDTO = ConfigFactory.buildEmergencyDTO(param1.e);
                     if(!_loc10_)
                     {
                        §§goto(addr158);
                     }
                  }
                  §§goto(addr166);
               }
               if(param1.e)
               {
                  if(_loc11_ || Boolean(param1))
                  {
                     §§goto(addr150);
                  }
               }
               §§goto(addr158);
            }
            this._posX = param1.x;
            if(_loc11_ || Boolean(_loc3_))
            {
               this._posY = param1.y;
               if(_loc10_ && Boolean(param2))
               {
               }
               §§goto(addr158);
            }
            this._created = param1.cr;
            if(_loc10_ && Boolean(param2))
            {
            }
            §§goto(addr89);
         }
         this._lastUpdatedTimeStamp = param1.lu;
         if(!_loc10_)
         {
            §§goto(addr89);
         }
         §§goto(addr158);
      }
      
      public function get config() : ConfigPlayfieldItemDTO
      {
         return this._config;
      }
      
      public function set config(param1:ConfigPlayfieldItemDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._config = param1;
         }
      }
      
      public function get id() : Number
      {
         return this._id;
      }
      
      public function set id(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._id = param1;
         }
      }
      
      public function get posY() : Number
      {
         return this._posY;
      }
      
      public function set posY(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            this._posY = param1;
         }
      }
      
      public function get posX() : Number
      {
         return this._posX;
      }
      
      public function set posX(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(this)))
         {
            this._posX = param1;
         }
      }
      
      public function get configId() : Number
      {
         return this._configId;
      }
      
      public function set configId(param1:Number) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._configId = param1;
         }
      }
      
      public function log(param1:int, param2:int) : void
      {
      }
      
      public function get active() : Boolean
      {
         return this._active;
      }
      
      public function get activePhases() : Vector.<PhaseDTO>
      {
         return this._activePhases;
      }
      
      public function set activePhases(param1:Vector.<PhaseDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._activePhases = param1;
         }
      }
      
      public function get upgradeCount() : int
      {
         return this._upgradeCount;
      }
      
      public function get buildingLevel() : Number
      {
         return this._buildingLevel;
      }
      
      public function set upgradeCount(param1:int) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || Boolean(param1))
         {
            this._upgradeCount = param1;
         }
      }
      
      public function get needProductStock() : Vector.<NeedStackDTO>
      {
         return this._needProductStock;
      }
      
      public function get isCorrupt() : Boolean
      {
         return this._isCorrupt;
      }
      
      public function get corruptServerObject() : Object
      {
         return this._corruptServerObject;
      }
      
      public function get emergencyDTO() : EmergencyDTO
      {
         return this._emergencyDTO;
      }
      
      public function set emergencyDTO(param1:EmergencyDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!(_loc3_ && Boolean(this)))
         {
            this._emergencyDTO = param1;
         }
      }
      
      public function get professionals() : Vector.<ProfessionalDTO>
      {
         return this._professionals;
      }
      
      public function get improvementSlotIds() : Vector.<Number>
      {
         return this._improvementSlotIds;
      }
      
      public function get improvements() : Vector.<ImprovementDTO>
      {
         return this._improvements;
      }
      
      public function set improvements(param1:Vector.<ImprovementDTO>) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            this._improvements = param1;
         }
      }
      
      public function get lastUpdatedTimeStamp() : Number
      {
         return this._lastUpdatedTimeStamp;
      }
      
      public function get currentMasteryChallenge() : MasteryChallengeDTO
      {
         return this._currentMasteryChallenge;
      }
      
      public function set currentMasteryChallenge(param1:MasteryChallengeDTO) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || Boolean(this))
         {
            this._currentMasteryChallenge = param1;
            if(_loc3_)
            {
               §§push(this._currentMasteryChallenge);
               if(!(_loc2_ && _loc3_))
               {
                  if(§§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr66);
               }
               §§goto(addr59);
            }
         }
         addr59:
         §§pop().config = ConfigFactory.getConfigMasteryChallenge(this._currentMasteryChallenge,this._config);
         addr66:
         this._currentMasteryChallenge;
      }
      
      public function get currentMasteryBonus() : MasteryBonusDTO
      {
         return this._currentMasteryBonus;
      }
      
      public function set currentMasteryBonus(param1:MasteryBonusDTO) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_ || _loc3_)
         {
            this._currentMasteryBonus = param1;
         }
      }
      
      public function get indexOfCurrentMasteryChallenge() : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(this)))
         {
            if(this.currentMasteryChallenge == null)
            {
               if(_loc3_ || Boolean(this))
               {
               }
               §§goto(addr48);
            }
            addr48:
            var _loc1_:* = §§pop();
            var _loc2_:ConfigMasteryChallengeDTO = this.config.configMasteryChallengeDTO;
            while(true)
            {
               if(_loc2_ == null)
               {
                  break;
               }
               if(_loc2_.id == this.currentMasteryChallenge.id)
               {
                  if(_loc3_)
                  {
                     §§push(_loc1_);
                     if(_loc3_ || _loc1_)
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
               _loc2_ = _loc2_.nextChallenge;
               if(!_loc4_)
               {
                  _loc1_++;
               }
            }
            return §§pop();
            §§push(0);
         }
         §§push(-1);
         if(_loc3_ || Boolean(_loc2_))
         {
            return §§pop();
         }
         §§goto(addr48);
      }
   }
}

