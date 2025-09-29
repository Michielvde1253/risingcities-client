package net.bigpoint.cityrama.model
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.detailViews.vo.DropInfoVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.level.vo.LevelUpVo;
   import net.bigpoint.cityrama.model.rewards.RewardLayerProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigUserLevelDTO;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class UserLevelProxy extends Proxy
   {
      public static const NAME:String = "UserLevelProxy";
      
      public static const NO_NEXT_SUBLEVEL:int = -666;
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(_loc1_)
      {
         NAME = "UserLevelProxy";
         if(_loc1_ || _loc2_)
         {
            NO_NEXT_SUBLEVEL = -666;
         }
      }
      
      private var _configProxy:GameConfigProxy;
      
      private var _currentLevelId:Number;
      
      public function UserLevelProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            super(param1,param2);
            if(_loc3_ || Boolean(this))
            {
            }
            §§goto(addr41);
         }
         this._configProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         addr41:
      }
      
      private static function hidePlayfieldItem(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_)
         {
            if(param1.tags.indexOf(ServerTagConstants.CLIENT_HIDE_LEVELUP) != -1)
            {
               if(_loc3_ || UserLevelProxy)
               {
                  §§push(true);
                  if(!_loc2_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr42);
            }
         }
         addr42:
         false;
         return §§pop();
      }
      
      private static function hideGood(param1:ConfigGoodDTO) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§goto(addr64);
         }
         §§push(true);
         if(!(_loc2_ && _loc2_))
         {
            return §§pop();
         }
         addr64:
         §§push(param1.isTaggedGoodByTagName(ServerTagConstants.CLIENT_HIDE_LEVELUP));
         if(_loc3_ || _loc2_)
         {
            if(§§pop())
            {
               if(_loc3_ || _loc2_)
               {
               }
            }
            §§push(false);
         }
         return §§pop();
      }
      
      public function get userIsMaxlevel() : Boolean
      {
         return this.getNextFullLevel(this.currentLevelId) == null;
      }
      
      public function getConfigByLevelId(param1:Number) : ConfigUserLevelDTO
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigUserLevelDTO = null;
         for each(_loc2_ in this._configProxy.config.levels)
         {
            if(_loc6_)
            {
               if(_loc2_.id == param1)
               {
                  if(!(_loc5_ && Boolean(this)))
                  {
                     return _loc2_;
                  }
               }
            }
         }
         return null;
      }
      
      public function get levelsForQuestSlots() : Vector.<Number>
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigUserLevelDTO = null;
         var _loc1_:Vector.<Number> = new Vector.<Number>();
         var _loc2_:* = 0;
         for each(_loc3_ in this._configProxy.config.levels)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               §§push(_loc3_.availableQuestSlots);
               if(!_loc6_)
               {
                  if(§§pop() <= _loc2_)
                  {
                     continue;
                  }
                  if(_loc6_ && Boolean(_loc1_))
                  {
                  }
                  addr85:
                  §§push(_loc3_.availableQuestSlots);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push(§§pop());
                  }
               }
               _loc2_ = §§pop();
               continue;
            }
            _loc1_.push(_loc3_.level);
            if(!(_loc7_ || Boolean(_loc3_)))
            {
               continue;
            }
            §§goto(addr85);
         }
         return _loc1_;
      }
      
      public function isSubLevel(param1:Number) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc2_:ConfigUserLevelDTO = this.getConfigByLevelId(param1);
         var _loc3_:ConfigUserLevelDTO = this.getConfigByLevelId(_loc2_.previousLevelId);
         if(!_loc4_)
         {
            §§push(_loc3_ == null);
            if(!_loc4_)
            {
               §§push(!§§pop());
               if(_loc4_)
               {
               }
               §§goto(addr64);
            }
            if(§§pop())
            {
               if(_loc5_ || Boolean(param1))
               {
                  §§pop();
               }
            }
            §§goto(addr64);
         }
         addr64:
         _loc2_.level == _loc3_.level;
         return §§pop();
      }
      
      public function getNextFullLevel(param1:Number) : ConfigUserLevelDTO
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ConfigUserLevelDTO = null;
         var _loc2_:ConfigUserLevelDTO = this.getConfigByLevelId(param1);
         if(!_loc4_)
         {
            if(!_loc2_)
            {
            }
            §§goto(addr67);
         }
         _loc3_ = this.getConfigByLevelId(_loc2_.nextLevelId);
         if(_loc5_)
         {
            if(!_loc3_)
            {
            }
            §§goto(addr67);
         }
         while(this.isSubLevel(_loc3_.id))
         {
            _loc3_ = this.getConfigByLevelId(_loc3_.nextLevelId);
         }
         if(!_loc4_)
         {
            return _loc3_;
         }
         addr67:
         return null;
      }
      
      public function getLastSubLevelCap(param1:Number, param2:Number = 0) : Number
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         var _loc3_:ConfigUserLevelDTO = this.getConfigByLevelId(param1);
         if(!(_loc4_ && Boolean(param2)))
         {
            if(this.isSubLevel(_loc3_.id))
            {
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  §§push(this);
                  §§push(_loc3_.previousLevelId);
                  §§push(_loc3_.xp);
                  if(!(_loc4_ && Boolean(param1)))
                  {
                     §§push(§§pop() + param2);
                  }
                  §§push(§§pop().getLastSubLevelCap(§§pop(),§§pop()));
                  if(_loc5_)
                  {
                     return §§pop();
                  }
               }
               §§goto(addr71);
            }
         }
         addr71:
         param2;
         return §§pop();
      }
      
      public function getNextSubLevelCap(param1:Number) : Number
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         var _loc2_:ConfigUserLevelDTO = this.getConfigByLevelId(param1);
         var _loc3_:ConfigUserLevelDTO = this.getConfigByLevelId(_loc2_.nextLevelId);
         if(!(_loc5_ && Boolean(_loc2_)))
         {
            if(_loc3_)
            {
               if(!(_loc5_ && Boolean(this)))
               {
                  if(this.isSubLevel(_loc3_.id))
                  {
                     if(_loc5_)
                     {
                     }
                  }
               }
               return _loc3_.requiredXP;
            }
         }
         return NO_NEXT_SUBLEVEL;
      }
      
      public function getLevelUpVoById(param1:int, param2:String) : LevelUpVo
      {
         var _loc16_:Boolean = true;
         var _loc17_:Boolean = false;
         var _loc6_:DropInfoVo = null;
         var _loc8_:RewardItemComponentVo = null;
         var _loc9_:ConfigOutputDTO = null;
         var _loc10_:ConfigOutputDTO = null;
         var _loc11_:Object = null;
         var _loc12_:ConfigPlayfieldItemDTO = null;
         var _loc13_:ConfigGoodDTO = null;
         var _loc3_:ConfigUserLevelDTO = this.getConfigByLevelId(param1);
         var _loc4_:LevelUpVo = new LevelUpVo();
         _loc4_.level = _loc3_.level;
         var _loc5_:Vector.<DropInfoVo> = new Vector.<DropInfoVo>();
         var _loc7_:ArrayCollection = new ArrayCollection();
         var _loc14_:int = 0;
         var _loc15_:* = _loc3_.levelOutputs;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc15_,_loc14_));
            if(!_loc17_)
            {
               if(!§§pop())
               {
                  if(_loc16_ || Boolean(this))
                  {
                     if(_loc16_ || Boolean(this))
                     {
                        if(_loc16_)
                        {
                           _loc4_.rewardDrops = _loc5_;
                        }
                        _loc14_ = 0;
                     }
                     _loc15_ = this._configProxy.config.items;
                     while(true)
                     {
                        §§push(§§hasnext(_loc15_,_loc14_));
                        break loop0;
                     }
                  }
                  §§goto(addr305);
               }
               else
               {
                  _loc9_ = §§nextvalue(_loc14_,_loc15_);
                  _loc8_ = null;
                  _loc6_ = null;
                  if(!_loc17_)
                  {
                     if(_loc9_.goodConfig)
                     {
                        if(_loc16_)
                        {
                           §§push(hideGood(_loc9_.goodConfig));
                           if(_loc16_)
                           {
                              if(§§pop())
                              {
                                 if(_loc16_)
                                 {
                                    continue;
                                 }
                              }
                           }
                           addr108:
                           if(§§pop())
                           {
                              addr109:
                              continue;
                           }
                        }
                     }
                     else if(_loc9_.playfieldItemConfig)
                     {
                        if(_loc17_ && Boolean(param2))
                        {
                        }
                        §§goto(addr109);
                     }
                     _loc8_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc9_,param2,false);
                     if(_loc8_)
                     {
                        if(!(_loc17_ && Boolean(param1)))
                        {
                           _loc7_.addItem(_loc8_);
                        }
                        _loc6_ = RewardLayerProxy.generateDropInfo(_loc9_);
                        if(_loc6_)
                        {
                           if(_loc16_ || Boolean(param1))
                           {
                              _loc5_.push(_loc6_);
                           }
                        }
                     }
                     continue;
                  }
                  §§goto(addr108);
                  §§push(hidePlayfieldItem(_loc9_.playfieldItemConfig));
               }
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc12_ = §§nextvalue(_loc14_,_loc15_);
               _loc10_ = null;
               _loc11_ = null;
               if(!_loc17_)
               {
                  §§push(_loc12_.levelId == param1);
                  if(!(_loc17_ && Boolean(param2)))
                  {
                     if(§§pop())
                     {
                        if(_loc17_)
                        {
                        }
                        addr228:
                        §§push(§§pop());
                        if(_loc17_)
                        {
                        }
                        addr243:
                        if(§§pop())
                        {
                           continue;
                        }
                        if(!_loc17_)
                        {
                           addr249:
                           if(!hidePlayfieldItem(_loc12_))
                           {
                              _loc11_ = {};
                              _loc11_.t = ServerOutputConstants.PLAYFIELD_ITEM;
                              if(_loc16_)
                              {
                                 _loc11_.cid = _loc12_.id;
                                 if(!_loc17_)
                                 {
                                    _loc11_.o = _loc12_.permissionConfig.initialPermissions;
                                    if(_loc16_)
                                    {
                                    }
                                    addr276:
                                    _loc10_ = new ConfigOutputDTO(_loc11_);
                                    _loc10_.playfieldItemConfig = _loc12_;
                                    _loc8_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc10_,param2,true);
                                    if(_loc8_)
                                    {
                                       if(!(_loc17_ && Boolean(param1)))
                                       {
                                          _loc7_.addItem(_loc8_);
                                       }
                                    }
                                    continue;
                                 }
                              }
                              _loc11_.m = 0;
                              §§goto(addr276);
                           }
                        }
                     }
                     if(!§§pop())
                     {
                        continue;
                     }
                     if(_loc16_)
                     {
                        addr234:
                        §§push(_loc12_.isUpgrade);
                        if(_loc16_ || Boolean(param1))
                        {
                           §§goto(addr243);
                        }
                        §§goto(addr249);
                     }
                  }
                  §§pop();
                  if(_loc16_)
                  {
                     §§push(_loc12_.buyable);
                     if(_loc17_ && Boolean(param2))
                     {
                     }
                     §§goto(addr228);
                  }
                  §§goto(addr234);
               }
            }
            addr305:
            if(!_loc17_)
            {
               _loc14_ = 0;
            }
            for each(_loc13_ in this._configProxy.config.goods)
            {
               _loc10_ = null;
               _loc11_ = null;
               if(!(_loc17_ && Boolean(this)))
               {
                  if(_loc13_.levelId != param1)
                  {
                     continue;
                  }
                  if(_loc16_ || Boolean(param2))
                  {
                     if(!hideGood(_loc13_))
                     {
                        _loc11_ = {};
                        _loc11_.t = ServerOutputConstants.GOOD;
                        if(!_loc17_)
                        {
                           _loc11_.cid = _loc13_.id;
                           if(!(_loc17_ && Boolean(_loc3_)))
                           {
                              _loc11_.o = 0;
                              if(_loc16_)
                              {
                              }
                              addr381:
                              _loc10_ = new ConfigOutputDTO(_loc11_);
                              _loc10_.goodConfig = _loc13_;
                              _loc8_ = RewardLayerProxy.getRewardVoByOutputDTO(_loc10_,param2,true);
                              if(_loc8_)
                              {
                                 if(!(_loc17_ && Boolean(param2)))
                                 {
                                    _loc7_.addItem(_loc8_);
                                 }
                              }
                              continue;
                           }
                        }
                        _loc11_.m = 0;
                        §§goto(addr381);
                     }
                  }
               }
            }
            if(!_loc17_)
            {
               RewardLayerProxy.sortRewardList(_loc7_);
               if(_loc17_ && Boolean(this))
               {
               }
               §§goto(addr434);
            }
            _loc4_.rewards = _loc7_;
            addr434:
            return _loc4_;
         }
      }
      
      public function get currentLevelId() : Number
      {
         return this._currentLevelId;
      }
      
      public function set currentLevelId(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            this._currentLevelId = param1;
         }
      }
   }
}

