package net.bigpoint.cityrama.model.storage
{
   import mx.collections.ArrayCollection;
   import net.bigpoint.cityrama.constants.ServerImprovementConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.improvement.vo.InventoryImprovementVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.storage.vo.StorageObjectVo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class StorageProxy extends Proxy
   {
      public static const NAME:String = "StorageProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "StorageProxy";
      }
      
      private var _stockProxy:PlayerGoodsStockProxy;
      
      private var _eventProxy:EventProxy;
      
      private var _featureProxy:FeatureProxy;
      
      private var _resourceProxy:PlayerResourceProxy;
      
      public function StorageProxy(param1:String, param2:Object = null)
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param1)))
         {
            super(param1,param2);
         }
      }
      
      override public function onRegister() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!(_loc2_ && _loc2_))
         {
            super.onRegister();
            if(_loc2_ && _loc1_)
            {
            }
            addr84:
            this._featureProxy = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
            §§goto(addr92);
         }
         this._resourceProxy = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         if(!(_loc2_ && Boolean(this)))
         {
            this._stockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
            if(_loc2_ && _loc1_)
            {
            }
            addr92:
            return;
         }
         this._eventProxy = super.facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         if(_loc1_)
         {
         }
         §§goto(addr84);
      }
      
      public function getStorageData(param1:String) : ArrayCollection
      {
         var _loc18_:Boolean = true;
         var _loc19_:Boolean = false;
         var _loc4_:GoodObjectVo = null;
         var _loc5_:Array = null;
         var _loc6_:* = 0;
         var _loc7_:GoodObjectVo = null;
         var _loc8_:StorageObjectVo = null;
         var _loc11_:Object = null;
         var _loc12_:* = NaN;
         var _loc13_:InventoryImprovementVo = null;
         var _loc2_:ArrayCollection = new ArrayCollection();
         var _loc3_:Vector.<GoodObjectVo> = new Vector.<GoodObjectVo>();
         for each(_loc4_ in this._stockProxy.getAllGoodsByTag(param1))
         {
            if(_loc18_)
            {
               if(this.addGoodToCollection(_loc4_))
               {
                  if(!(_loc19_ && Boolean(this)))
                  {
                     _loc3_.push(_loc4_);
                  }
               }
            }
         }
         _loc5_ = [];
         if(_loc18_ || Boolean(_loc3_))
         {
            §§push(0);
            if(_loc18_)
            {
               var _loc14_:* = §§pop();
               if(!(_loc19_ && Boolean(_loc2_)))
               {
                  var _loc15_:* = _loc3_;
                  while(true)
                  {
                     §§push(§§hasnext(_loc15_,_loc14_));
                     if(!_loc19_)
                     {
                        if(!§§pop())
                        {
                           if(_loc18_)
                           {
                              if(_loc18_ || Boolean(_loc3_))
                              {
                                 if(!_loc19_)
                                 {
                                    _loc5_.sort(this.sortByLevelAndMedal);
                                    if(_loc19_)
                                    {
                                    }
                                 }
                                 if(param1 == ServerImprovementConstants.IMPROVEMENT)
                                 {
                                    if(_loc19_)
                                    {
                                    }
                                 }
                                 addr298:
                                 §§push(this._eventProxy.currentRunningEventQuestGfxId);
                                 if(_loc18_)
                                 {
                                    §§push(§§pop());
                                 }
                                 var _loc9_:* = §§pop();
                                 §§push(this._eventProxy.currentRunningEventQuestLocaleId);
                                 if(_loc18_ || Boolean(this))
                                 {
                                    §§push(§§pop().toString());
                                 }
                                 var _loc10_:* = §§pop();
                                 if(!(_loc19_ && Boolean(param1)))
                                 {
                                    _loc14_ = 0;
                                    if(!_loc19_)
                                    {
                                       for each(_loc11_ in _loc5_)
                                       {
                                          _loc8_ = new StorageObjectVo();
                                          if(_loc18_)
                                          {
                                             if(_loc11_ is InventoryImprovementVo)
                                             {
                                                if(!_loc19_)
                                                {
                                                   _loc8_.inventoryImprovementVo = _loc11_ as InventoryImprovementVo;
                                                   if(_loc19_)
                                                   {
                                                      addr372:
                                                      _loc8_.eventGfxId = _loc9_;
                                                      if(!(_loc19_ && Boolean(_loc3_)))
                                                      {
                                                         _loc8_.eventLocaleId = _loc10_;
                                                         if(_loc18_ || Boolean(param1))
                                                         {
                                                         }
                                                      }
                                                   }
                                                }
                                                addr412:
                                                _loc2_.addItem(_loc8_);
                                                continue;
                                             }
                                             if(_loc11_.obj)
                                             {
                                                if(_loc19_)
                                                {
                                                }
                                                addr402:
                                                _loc8_.eventLocaleId = _loc10_;
                                                if(!(_loc18_ || Boolean(_loc2_)))
                                                {
                                                   continue;
                                                }
                                                §§goto(addr412);
                                             }
                                             _loc8_.eventGfxId = _loc9_;
                                             if(!(_loc19_ && Boolean(_loc3_)))
                                             {
                                                §§goto(addr402);
                                             }
                                             §§goto(addr412);
                                          }
                                          _loc8_.goodObjectVo = _loc11_.obj as GoodObjectVo;
                                          if(_loc18_)
                                          {
                                             §§goto(addr372);
                                          }
                                          §§goto(addr412);
                                       }
                                    }
                                    if(_loc18_)
                                    {
                                    }
                                    loop6:
                                    while(true)
                                    {
                                       §§push(_loc2_.length == 0);
                                       loop7:
                                       while(§§pop())
                                       {
                                          _loc8_ = new StorageObjectVo();
                                          if(!_loc19_)
                                          {
                                             _loc2_.addItem(_loc8_);
                                          }
                                          while(true)
                                          {
                                             §§push(_loc2_.length % 10 == 0);
                                             if(_loc18_)
                                             {
                                                §§push(!§§pop());
                                                if(!_loc19_)
                                                {
                                                   if(§§pop())
                                                   {
                                                      continue loop7;
                                                   }
                                                   if(!(_loc18_ || Boolean(_loc2_)))
                                                   {
                                                      continue loop7;
                                                   }
                                                }
                                                §§pop();
                                                if(_loc19_)
                                                {
                                                   break loop7;
                                                }
                                                continue loop6;
                                             }
                                             continue loop7;
                                          }
                                       }
                                       return _loc2_;
                                    }
                                 }
                                 §§goto(addr432);
                              }
                           }
                           addr285:
                        }
                        else
                        {
                           _loc7_ = §§nextvalue(_loc14_,_loc15_);
                           §§push(_loc7_.config);
                           if(_loc18_)
                           {
                              §§push(int(§§pop().userLevelRequired));
                              if(!_loc19_)
                              {
                                 _loc6_ = §§pop();
                                 addr206:
                                 if(_loc18_ || Boolean(this))
                                 {
                                    §§push(_loc7_.config);
                                 }
                                 continue;
                              }
                              addr134:
                              var _loc16_:* = §§pop();
                              if(!_loc19_)
                              {
                                 var _loc17_:* = this._eventProxy.currentListOfAvailableEventQuestGoodIds;
                                 if(_loc18_)
                                 {
                                    for each(_loc16_ in _loc17_)
                                    {
                                       §§push(_loc16_);
                                       if(_loc18_ || Boolean(_loc2_))
                                       {
                                          §§push(§§pop());
                                          if(!(_loc19_ && Boolean(param1)))
                                          {
                                             _loc12_ = §§pop();
                                          }
                                          addr169:
                                          if(§§pop() != §§pop())
                                          {
                                             continue;
                                          }
                                          if(!_loc19_)
                                          {
                                             _loc6_ = -99;
                                             if(!(_loc18_ || Boolean(this)))
                                             {
                                                continue;
                                             }
                                          }
                                       }
                                       §§goto(addr169);
                                       §§push(_loc7_.config.id);
                                    }
                                    addr195:
                                 }
                                 while(true)
                                 {
                                    _loc5_.push({
                                       "obj":_loc7_,
                                       "level":_loc6_,
                                       "isMedal":_loc7_.config.isMedal,
                                       "medalSortOrder":_loc7_.gfxId
                                    });
                                    §§goto(addr195);
                                 }
                              }
                              if(!(_loc18_ || Boolean(_loc3_)))
                              {
                                 continue;
                              }
                              §§goto(addr206);
                           }
                           if(!§§pop().isEventGood)
                           {
                              _loc5_.push({
                                 "obj":_loc7_,
                                 "level":_loc6_,
                                 "isMedal":_loc7_.config.isMedal,
                                 "medalSortOrder":_loc7_.gfxId
                              });
                              continue;
                           }
                           if(_loc19_)
                           {
                              continue;
                           }
                           §§goto(addr134);
                           §§push(0);
                        }
                     }
                     break;
                  }
                  loop4:
                  while(§§pop())
                  {
                     _loc13_ = §§nextvalue(_loc14_,_loc15_);
                     if(_loc18_ || Boolean(_loc3_))
                     {
                        _loc5_.push(_loc13_);
                     }
                     while(true)
                     {
                        continue loop4;
                     }
                  }
                  §§goto(addr285);
               }
               addr286:
               if(_loc18_ || Boolean(param1))
               {
                  _loc5_.sort(this.sortImprovements);
               }
               §§goto(addr298);
            }
            addr258:
            _loc14_ = §§pop();
            if(!_loc19_)
            {
               _loc15_ = this._stockProxy.currentImprovementStock();
               §§goto(addr283);
            }
            §§goto(addr286);
         }
         §§goto(addr258);
         §§push(0);
      }
      
      private function addGoodToCollection(param1:GoodObjectVo) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!(_loc2_ && Boolean(param1)))
         {
            §§push(param1.config.isKey);
            if(_loc3_)
            {
               if(!§§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(this.showGoodIfNotOwned(param1));
                     if(_loc3_ || Boolean(param1))
                     {
                     }
                  }
                  §§goto(addr79);
               }
            }
            return §§pop();
         }
         §§push(this._resourceProxy.moreThanOnePopulationTypeEnabled);
         if(_loc3_ || _loc3_)
         {
            if(§§pop())
            {
               if(!_loc2_)
               {
                  §§push(this.showGoodIfNotOwned(param1));
                  if(_loc3_)
                  {
                  }
               }
               §§goto(addr81);
            }
            addr81:
            return §§pop();
            §§push(false);
         }
         addr79:
         return §§pop();
      }
      
      private function showGoodIfNotOwned(param1:GoodObjectVo) : Boolean
      {
         var _loc5_:Boolean = true;
         var _loc6_:Boolean = false;
         var _loc2_:ConfigTagDTO = null;
         if(!_loc6_)
         {
            §§push(param1.playerStock);
            if(!(_loc6_ && Boolean(this)))
            {
               if(§§pop() <= 0)
               {
               }
               §§goto(addr82);
            }
            §§goto(addr30);
         }
         addr30:
         var _loc3_:* = §§pop();
         var _loc4_:* = param1.config.tagConfigs;
         while(true)
         {
            for each(_loc2_ in _loc4_)
            {
               if(!(_loc5_ || Boolean(_loc2_)))
               {
                  break;
               }
               if(_loc2_.tagName == ServerTagConstants.CLIENT_HIDE_GOOD)
               {
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     break;
                  }
               }
               continue;
            }
            addr82:
            return true;
         }
         0;
         return false;
      }
      
      private function sortByLevelAndMedal(param1:Object, param2:Object) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(param1.level > param2.level)
            {
               if(!(_loc4_ && _loc3_))
               {
                  §§push(1);
                  if(_loc3_ || Boolean(param1))
                  {
                     return §§pop();
                  }
               }
               §§goto(addr161);
            }
            else
            {
               if(param1.level < param2.level)
               {
                  if(_loc3_ || Boolean(this))
                  {
                     §§push(-1);
                     if(_loc3_ || Boolean(param2))
                     {
                        return §§pop();
                     }
                  }
                  else
                  {
                     addr85:
                     §§push(!param2.isMedal);
                     if(_loc3_)
                     {
                        addr90:
                        if(§§pop())
                        {
                           if(_loc3_ || Boolean(param1))
                           {
                              §§push(1);
                              if(!(_loc4_ && Boolean(param2)))
                              {
                                 return §§pop();
                              }
                              §§goto(addr161);
                           }
                           else
                           {
                              addr217:
                              if(param2.medalSortOrder > param2.medalSortOrder)
                              {
                                 if(!_loc4_)
                                 {
                                    §§push(-1);
                                    if(!(_loc4_ && Boolean(param2)))
                                    {
                                       §§goto(addr232);
                                    }
                                 }
                              }
                           }
                        }
                        else
                        {
                           §§push(Boolean(param2.isMedal));
                           if(_loc3_)
                           {
                              §§push(§§pop());
                              if(_loc3_)
                              {
                                 if(§§pop())
                                 {
                                    if(!(_loc4_ && Boolean(param2)))
                                    {
                                       addr132:
                                       §§pop();
                                       if(!(_loc4_ && Boolean(param2)))
                                       {
                                          §§push(!param1.isMedal);
                                          if(_loc3_ || Boolean(param2))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 if(§§pop())
                                 {
                                    if(!_loc4_)
                                    {
                                       §§push(-1);
                                       if(_loc3_ || Boolean(param2))
                                       {
                                          addr161:
                                          return §§pop();
                                       }
                                    }
                                    §§goto(addr214);
                                 }
                                 else
                                 {
                                    §§push(Boolean(param2.isMedal));
                                    if(_loc3_)
                                    {
                                    }
                                    addr184:
                                    if(§§pop())
                                    {
                                       if(_loc3_)
                                       {
                                          addr187:
                                          if(param2.medalSortOrder < param2.medalSortOrder)
                                          {
                                             if(_loc3_ || Boolean(param2))
                                             {
                                             }
                                          }
                                       }
                                       §§goto(addr217);
                                    }
                                 }
                                 §§goto(addr232);
                              }
                              addr170:
                              if(§§pop())
                              {
                                 if(_loc3_ || Boolean(param2))
                                 {
                                 }
                              }
                              §§goto(addr184);
                           }
                           §§goto(addr170);
                           §§push(§§pop());
                        }
                     }
                     §§pop();
                     if(_loc3_)
                     {
                        §§goto(addr184);
                        §§push(Boolean(param1.isMedal));
                     }
                     §§goto(addr187);
                  }
                  §§goto(addr234);
               }
               addr233:
               addr234:
               return §§pop();
               §§push(0);
            }
            §§push(Boolean(param1.isMedal));
            if(_loc3_)
            {
               §§push(§§pop());
               if(_loc3_ || _loc3_)
               {
                  if(§§pop())
                  {
                     if(_loc4_)
                     {
                     }
                     §§goto(addr132);
                  }
                  §§goto(addr90);
               }
               §§goto(addr170);
            }
            §§pop();
            if(!(_loc4_ && Boolean(param2)))
            {
               §§goto(addr85);
            }
            §§goto(addr233);
         }
         §§push(1);
         if(!(_loc4_ && _loc3_))
         {
            addr214:
            return §§pop();
         }
         addr232:
         return §§pop();
      }
      
      private function sortImprovements(param1:Object, param2:Object) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            if(param1.improvementVo.qualityAsInt > param2.improvementVo.qualityAsInt)
            {
               if(_loc3_ || Boolean(this))
               {
               }
            }
            else if(param1.improvementVo.qualityAsInt < param2.improvementVo.qualityAsInt)
            {
               if(_loc3_)
               {
                  §§push(1);
                  if(_loc3_ || Boolean(this))
                  {
                     §§goto(addr71);
                  }
               }
               §§goto(addr73);
            }
            addr73:
            return §§pop();
            §§push(0);
         }
         §§push(-1);
         if(!_loc4_)
         {
            return §§pop();
         }
         addr71:
         return §§pop();
      }
   }
}

