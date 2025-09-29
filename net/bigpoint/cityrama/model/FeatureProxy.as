package net.bigpoint.cityrama.model
{
   import net.bigpoint.cityrama.constants.ServerFeatureConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigFeatureDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigFeatureRequirementDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigResourceDTO;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class FeatureProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "FeatureProxy";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_ || FeatureProxy)
      {
         NAME = "FeatureProxy";
      }
      
      private var _flVarP:FlashVarsProxy;
      
      private var _pResP:PlayerResourceProxy;
      
      private var _plP:PlayerProxy;
      
      private var _gCP:GameConfigProxy;
      
      private var _cP:CityProxy;
      
      public function FeatureProxy(param1:String = "FeatureProxy", param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
         }
      }
      
      public function get improvementFeatureUnlocked() : Boolean
      {
         return this.playerResourceProxy.userLevel >= this.improvementFeatureUnlockLevel;
      }
      
      public function get improvementFeatureUnlockLevel() : int
      {
         return this.flashVarsProxy.improvementLevel;
      }
      
      public function get marketplaceFeatureUnlocked() : Boolean
      {
         return this.playerResourceProxy.userLevel >= this.marketplaceFeatureUnlockLevel;
      }
      
      public function get marketplaceFeatureUnlockLevel() : int
      {
         return this.flashVarsProxy.marketLevel;
      }
      
      public function get boosterPackFeatureUnlocked() : Boolean
      {
         return this.playerResourceProxy.userLevel >= this.boosterPackFeatureUnlockLevel;
      }
      
      public function get boosterPackFeatureUnlockLevel() : int
      {
         return this.flashVarsProxy.boosterPackLevel;
      }
      
      public function get masteryFeatureUnlockLevel() : int
      {
         var _loc1_:Vector.<ConfigFeatureRequirementDTO> = this.getFeatureEnableRequirements(ServerFeatureConstants.BUILDING_MASTERY);
         return _loc1_[0].configUserLevel.level;
      }
      
      public function isResourceUnlocked(param1:String) : Boolean
      {
         var _loc2_:ConfigResourceDTO = this.configProxy.config.resources[this.configProxy.config.resourceIds[param1]];
         return this.playerResourceProxy.userLevel >= this.configProxy.getLevelById(_loc2_.levelId).level;
      }
      
      public function isFeatureEnabled(param1:String) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         §§push(this.playerProxy.player.enabledFeatures.indexOf(param1) == -1);
         if(!(_loc3_ && Boolean(this)))
         {
            §§push(!§§pop());
         }
         return §§pop();
      }
      
      public function getFeatureEnableRequirements(param1:String) : Vector.<ConfigFeatureRequirementDTO>
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         var _loc2_:ConfigFeatureDTO = this.configProxy.config.features[param1];
         if(!(_loc4_ && Boolean(param1)))
         {
            this.setCorrespondingRequirementConfig(_loc2_);
         }
         return _loc2_.requirements;
      }
      
      private function setCorrespondingRequirementConfig(param1:ConfigFeatureDTO) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigFeatureRequirementDTO = null;
         var _loc3_:int = 0;
         for each(_loc2_ in param1.requirements)
         {
            if(!(_loc5_ && Boolean(param1)))
            {
               §§push(_loc2_.type);
               if(_loc6_)
               {
                  §§push(ServerFeatureConstants.FEATURE_REQUIRED_TYPE_LEVEL);
                  if(_loc6_)
                  {
                     §§push(§§pop() == §§pop());
                     if(_loc6_)
                     {
                        §§push(§§pop());
                        if(_loc6_)
                        {
                           if(§§pop())
                           {
                              if(!_loc5_)
                              {
                                 §§pop();
                                 if(_loc5_ && Boolean(_loc2_))
                                 {
                                    continue;
                                 }
                                 §§push(!_loc2_.configUserLevel);
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                 }
                                 addr110:
                                 §§push(§§pop());
                              }
                              addr132:
                              if(§§pop())
                              {
                                 if(_loc6_ || Boolean(_loc3_))
                                 {
                                    _loc2_.configQuest = this.configProxy.config.quests[_loc2_.correspondingConfigId];
                                 }
                              }
                              continue;
                           }
                           if(§§pop())
                           {
                              if(!_loc6_)
                              {
                                 continue;
                              }
                           }
                           addr98:
                           §§push(_loc2_.type);
                        }
                        if(§§pop())
                        {
                           if(_loc5_)
                           {
                           }
                        }
                        §§goto(addr132);
                     }
                     §§pop();
                     if(_loc5_ && Boolean(param1))
                     {
                        continue;
                     }
                     §§goto(addr132);
                     §§push(!_loc2_.configQuest);
                  }
                  addr102:
                  §§push(§§pop() == §§pop());
                  if(!(_loc5_ && Boolean(_loc3_)))
                  {
                     §§goto(addr110);
                  }
                  §§goto(addr132);
               }
               §§goto(addr102);
               §§push(ServerFeatureConstants.FEATURE_REQUIRED_TYPE_QUEST);
            }
            _loc2_.configUserLevel = this.configProxy.config.levels[_loc2_.correspondingConfigId];
            if(_loc5_ && Boolean(_loc2_))
            {
               continue;
            }
            §§goto(addr98);
         }
      }
      
      private function get flashVarsProxy() : FlashVarsProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._flVarP);
            if(!_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                     this._flVarP = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
                  }
               }
            }
            §§goto(addr40);
         }
         addr40:
         this._flVarP;
         return §§pop();
      }
      
      private function get playerResourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._pResP);
            if(!(_loc1_ && _loc1_))
            {
               if(§§pop() == null)
               {
                  if(!(_loc1_ && _loc2_))
                  {
                     this._pResP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
                  }
               }
            }
            §§goto(addr51);
         }
         addr51:
         this._pResP;
         return §§pop();
      }
      
      private function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._plP);
            if(!(_loc2_ && _loc2_))
            {
               if(§§pop() == null)
               {
                  if(_loc1_ || Boolean(this))
                  {
                  }
               }
               addr48:
               §§push(this._plP);
            }
            return §§pop();
         }
         this._plP = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
         §§goto(addr48);
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._gCP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                  }
               }
               addr39:
               §§push(this._gCP);
            }
            return §§pop();
         }
         this._gCP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr39);
      }
      
      private function get cityProxy() : CityProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._cP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_ || _loc1_)
                  {
                  }
               }
               addr49:
               §§push(this._cP);
            }
            return §§pop();
         }
         this._cP = facade.retrieveProxy(CityProxy.NAME) as CityProxy;
         §§goto(addr49);
      }
      
      public function get residentChangeUnlockLevel() : int
      {
         var _loc1_:ConfigResourceDTO = this.configProxy.config.resources[this.configProxy.config.resourceIds[ServerResConst.RESOURCE_RICHMEN]];
         return this.configProxy.getLevelById(_loc1_.levelId).level;
      }
      
      public function get residentChangeUnlocked() : Boolean
      {
         return this.isResourceUnlocked(ServerResConst.RESOURCE_RICHMEN);
      }
      
      public function get expansionBuyUnlockLevel() : int
      {
         var _loc1_:Vector.<ConfigFeatureRequirementDTO> = this.getFeatureEnableRequirements(ServerFeatureConstants.EXPANSION);
         return _loc1_[0].configUserLevel.level;
      }
      
      public function get isMoreThanOnePlayfieldEnabled() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:* = 0;
         if(_loc3_)
         {
            if(this.cityProxy.city.playfields.length > 1)
            {
               if(!(_loc2_ && _loc3_))
               {
                  §§push(1);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     _loc1_ = §§pop();
                     if(_loc2_ && Boolean(this))
                     {
                     }
                     addr69:
                     §§push(_loc1_);
                     if(_loc3_)
                     {
                     }
                     §§goto(addr95);
                  }
                  §§push(§§pop() + 1);
                  if(_loc3_ || _loc3_)
                  {
                     §§push(§§pop());
                     if(_loc3_ || _loc2_)
                     {
                        addr95:
                        _loc1_ = §§pop();
                        if(!_loc2_)
                        {
                           addr98:
                           §§push(this.isFeatureEnabled(ServerFeatureConstants.SUBURBAN_PLAYFIELD_SWITCH));
                           if(_loc3_ || Boolean(this))
                           {
                              if(§§pop())
                              {
                                 if(_loc3_)
                                 {
                                    §§push(_loc1_);
                                    if(!_loc2_)
                                    {
                                       §§push(§§pop() + 1);
                                       if(_loc3_)
                                       {
                                          §§push(§§pop());
                                          if(_loc3_ || _loc3_)
                                          {
                                             addr126:
                                             _loc1_ = §§pop();
                                             if(_loc2_)
                                             {
                                             }
                                          }
                                          addr157:
                                          _loc1_ = §§pop();
                                          if(_loc2_ && _loc3_)
                                          {
                                          }
                                       }
                                       addr154:
                                       §§push(§§pop());
                                       if(!_loc2_)
                                       {
                                          §§goto(addr157);
                                       }
                                    }
                                    addr166:
                                    §§push(§§pop() > 1);
                                    if(_loc3_ || Boolean(_loc1_))
                                    {
                                       return §§pop();
                                    }
                                 }
                              }
                           }
                           §§goto(addr177);
                        }
                        §§push(this.isFeatureEnabled(ServerFeatureConstants.MOUNTAIN_PLAYFIELD_SWITCH));
                        if(_loc3_)
                        {
                           addr135:
                           if(§§pop())
                           {
                              if(!(_loc2_ && _loc2_))
                              {
                                 §§push(_loc1_);
                                 if(_loc3_)
                                 {
                                    §§goto(addr154);
                                    §§push(§§pop() + 1);
                                 }
                                 §§goto(addr157);
                              }
                           }
                        }
                        addr177:
                        return §§pop();
                     }
                     §§goto(addr126);
                  }
                  §§goto(addr154);
               }
               §§push(this.isFeatureEnabled(ServerFeatureConstants.COASTAL_PLAYFIELD_SWITCH));
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc3_ || _loc3_)
                     {
                        §§goto(addr69);
                     }
                  }
                  §§goto(addr98);
               }
               §§goto(addr135);
            }
            §§goto(addr98);
            §§push(false);
         }
         §§goto(addr166);
         §§push(_loc1_);
      }
   }
}

