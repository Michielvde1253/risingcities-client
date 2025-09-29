package net.bigpoint.cityrama.model.architecturalBook
{
   import flash.utils.Dictionary;
   import mx.collections.ArrayCollection;
   import mx.core.FlexGlobals;
   import mx.styles.CSSStyleDeclaration;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerRestrictionConstants;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintImageValueVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintSecuritygradeVO;
   import net.bigpoint.cityrama.model.architecturalBook.vo.BlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.IBlueprintVo;
   import net.bigpoint.cityrama.model.architecturalBook.vo.VerifiedBlueprintVo;
   import net.bigpoint.cityrama.model.detailViews.MainLayerProxy;
   import net.bigpoint.cityrama.model.emergencyLayer.EmergencyLayerProxy;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.field.PlayfieldProxy;
   import net.bigpoint.cityrama.model.field.ground.RestrictionProxy;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.infrastructure.vo.SecurityStatusVo;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.residentSelection.vo.ResidentVo;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGoodDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigGroundRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigNeedStackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPlayfieldItemPlayfieldRestrictionDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigSecurityGradeDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayfieldItemPermissionDTO;
   import net.bigpoint.cityrama.model.serverStorage.ServerStorageProxy;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ArchitecturalBookProxy extends Proxy
   {
      public static const NAME:String = "ArchitecturalBookProxy";
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "ArchitecturalBookProxy";
         if(_loc1_)
         {
         }
         §§goto(addr24);
      }
      
      public static const ITEM_LIB_RANGE:int = 5;
      
      addr24:
      
      private var _verifiedBlueprintVo:VerifiedBlueprintVo;
      
      private var _viewedArchitectureCategory:String;
      
      private var _greenColor:uint;
      
      private var _redColor:uint;
      
      private var _gameConfigProxy:GameConfigProxy;
      
      private var _playerResourceProxy:PlayerResourceProxy;
      
      private var _goodStockProxy:PlayerGoodsStockProxy;
      
      private var _restrictionProxy:RestrictionProxy;
      
      private var _serverStorageProxy:ServerStorageProxy;
      
      private var _eventProxy:EventProxy;
      
      private var _playfieldProxy:PlayfieldProxy;
      
      public function ArchitecturalBookProxy(param1:String = null, param2:Object = null)
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         if(!_loc4_)
         {
            super(param1,param2);
            if(_loc4_)
            {
            }
            addr74:
            this._restrictionProxy = RestrictionProxy(facade.retrieveProxy(RestrictionProxy.NAME));
            if(!_loc4_)
            {
               this._serverStorageProxy = ServerStorageProxy(facade.retrieveProxy(ServerStorageProxy.NAME));
               if(!_loc4_)
               {
                  addr94:
                  this._eventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
                  if(_loc4_)
                  {
                  }
                  §§goto(addr112);
               }
            }
            §§goto(addr104);
         }
         this._gameConfigProxy = GameConfigProxy(facade.retrieveProxy(GameConfigProxy.NAME));
         if(!(_loc4_ && Boolean(this)))
         {
            this._playerResourceProxy = PlayerResourceProxy(facade.retrieveProxy(PlayerResourceProxy.NAME));
            if(_loc5_ || Boolean(_loc3_))
            {
               this._goodStockProxy = PlayerGoodsStockProxy(facade.retrieveProxy(PlayerGoodsStockProxy.NAME));
               if(_loc4_ && Boolean(param1))
               {
               }
               addr104:
               this._playfieldProxy = facade.retrieveProxy(PlayfieldProxy.NAME) as PlayfieldProxy;
               addr112:
               var _loc3_:CSSStyleDeclaration = FlexGlobals.topLevelApplication.styleManager.getStyleDeclaration(".newValueColorFormats");
               if(!(_loc4_ && Boolean(_loc3_)))
               {
                  this._redColor = _loc3_.getStyle("red");
                  if(_loc5_)
                  {
                     this._greenColor = _loc3_.getStyle("green");
                     if(_loc4_)
                     {
                     }
                  }
                  this._verifiedBlueprintVo = new VerifiedBlueprintVo();
               }
               return;
            }
            §§goto(addr74);
         }
         §§goto(addr94);
      }
      
      private static function sortBlueprintsByLevel(param1:IBlueprintVo, param2:IBlueprintVo) : int
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc3_:Number = param1.unlockLvl;
         var _loc4_:Number = param2.unlockLvl;
         §§push(param1.price);
         if(!_loc8_)
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         §§push(param2.price);
         if(!(_loc8_ && Boolean(param1)))
         {
            §§push(§§pop());
         }
         var _loc6_:* = §§pop();
         if(!_loc8_)
         {
            §§push(_loc3_);
            if(_loc7_ || Boolean(param2))
            {
               §§push(_loc4_);
               if(!_loc8_)
               {
                  if(§§pop() > §§pop())
                  {
                     §§goto(addr147);
                  }
                  else
                  {
                     §§push(_loc3_);
                     if(_loc7_)
                     {
                        §§push(_loc4_);
                        if(_loc7_ || Boolean(_loc3_))
                        {
                        }
                        §§goto(addr108);
                     }
                  }
               }
               if(§§pop() < §§pop())
               {
                  if(!(_loc8_ && Boolean(param2)))
                  {
                     §§push(-1);
                     if(!_loc8_)
                     {
                        return §§pop();
                     }
                     §§goto(addr131);
                  }
               }
               else
               {
                  §§push(_loc5_);
                  if(!_loc8_)
                  {
                     §§push(_loc6_);
                     if(!_loc8_)
                     {
                        §§goto(addr108);
                     }
                     addr141:
                     if(§§pop() < §§pop())
                     {
                        if(_loc7_)
                        {
                           §§goto(addr144);
                        }
                        §§goto(addr108);
                     }
                  }
               }
               addr108:
               if(§§pop() > §§pop())
               {
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     §§push(1);
                     if(!(_loc8_ && ArchitecturalBookProxy))
                     {
                        addr131:
                        return §§pop();
                     }
                  }
                  else
                  {
                     addr144:
                     §§push(-1);
                     if(_loc8_)
                     {
                     }
                  }
                  §§goto(addr147);
               }
               else
               {
                  §§goto(addr139);
               }
               §§push(0);
            }
            §§goto(addr141);
            §§push(_loc6_);
         }
         §§push(1);
         if(_loc7_)
         {
            return §§pop();
         }
         addr147:
         if(_loc8_)
         {
            addr139:
            return _loc5_;
         }
      }
      
      private static function isFirstLevelTownHall(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            if(param1.tags.indexOf(ServerTagConstants.BUILDING_TOWNHALL) != -1)
            {
               if(!_loc3_)
               {
                  §§push(param1.isUpgrade);
                  if(!(_loc3_ && ArchitecturalBookProxy))
                  {
                     if(!§§pop())
                     {
                        if(_loc2_ || ArchitecturalBookProxy)
                        {
                           §§push(true);
                           if(!_loc3_)
                           {
                              return §§pop();
                           }
                        }
                     }
                  }
                  §§goto(addr53);
               }
            }
         }
         addr53:
         false;
         return §§pop();
      }
      
      public static function sortResidents(param1:ResidentVo, param2:ResidentVo) : int
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         §§push(param1.type);
         if(_loc6_)
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         §§push(param2.type);
         if(_loc6_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc4_:* = §§pop();
         if(_loc6_ || Boolean(param2))
         {
            §§push(param1.minUserLevel);
            if(_loc6_)
            {
               §§push(param2.minUserLevel);
               if(_loc6_)
               {
                  if(§§pop() < §§pop())
                  {
                     if(!_loc5_)
                     {
                        §§push(-1);
                        if(_loc6_ || Boolean(param2))
                        {
                           return §§pop();
                        }
                        §§goto(addr182);
                     }
                     else
                     {
                        addr197:
                        addr200:
                        addr198:
                        if(_loc4_ == ServerResConst.RESOURCE_ACADEMICS)
                        {
                           if(!(_loc5_ && Boolean(param1)))
                           {
                              §§push(1);
                              if(_loc5_)
                              {
                              }
                           }
                           §§goto(addr213);
                        }
                        addr213:
                        return §§pop();
                        return 0;
                     }
                  }
                  else
                  {
                     §§push(param1.minUserLevel);
                     if(_loc6_ || ArchitecturalBookProxy)
                     {
                     }
                  }
                  return §§pop();
               }
               addr71:
               if(§§pop() > §§pop())
               {
                  if(!(_loc5_ && _loc3_))
                  {
                     §§push(1);
                     if(_loc6_ || Boolean(param2))
                     {
                        return §§pop();
                     }
                     §§goto(addr125);
                  }
                  else
                  {
                     addr143:
                     §§push(1);
                     if(!_loc5_)
                     {
                        return §§pop();
                     }
                  }
               }
               §§goto(addr213);
            }
            §§goto(addr71);
            §§push(param2.minUserLevel);
         }
         §§push(_loc3_);
         if(_loc6_ || _loc3_)
         {
            §§push(ServerResConst.RESOURCE_WORKERS);
            if(_loc6_)
            {
               if(§§pop() == §§pop())
               {
                  if(_loc6_)
                  {
                     §§push(-1);
                     if(!(_loc5_ && _loc3_))
                     {
                        addr125:
                        return §§pop();
                     }
                  }
                  else
                  {
                     §§goto(addr197);
                  }
                  §§goto(addr213);
               }
               else
               {
                  §§push(_loc4_);
                  if(_loc6_ || Boolean(param2))
                  {
                     §§push(ServerResConst.RESOURCE_WORKERS);
                     if(_loc6_)
                     {
                     }
                  }
                  addr157:
                  §§push(ServerResConst.RESOURCE_ACADEMICS);
                  if(_loc6_ || Boolean(param2))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc5_ && _loc3_))
                        {
                           §§push(-1);
                           if(_loc6_ || _loc3_)
                           {
                              addr182:
                              return §§pop();
                           }
                        }
                        §§goto(addr213);
                     }
                     else
                     {
                        §§goto(addr197);
                     }
                  }
               }
               §§goto(addr200);
            }
            if(§§pop() == §§pop())
            {
               if(_loc6_)
               {
                  §§goto(addr143);
               }
               §§goto(addr213);
            }
            §§push(_loc3_);
            if(!_loc5_)
            {
               §§goto(addr157);
            }
         }
         §§goto(addr198);
      }
      
      public static function getItemIconLibByConfigPlayfieldItemDTO(param1:ConfigPlayfieldItemDTO) : String
      {
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = true;
         var _loc2_:uint = param1.gfxId;
         §§push(_loc2_);
         if(!_loc7_)
         {
            §§push(uint(§§pop() % ITEM_LIB_RANGE));
         }
         var _loc3_:* = §§pop();
         §§push(_loc2_);
         if(_loc8_ || Boolean(param1))
         {
            §§push(uint(§§pop() / ITEM_LIB_RANGE));
         }
         var _loc4_:* = §§pop();
         if(!_loc7_)
         {
            addr74:
            §§push(_loc3_);
            if(_loc8_ || ArchitecturalBookProxy)
            {
               addr89:
               §§push(0);
               if(!_loc7_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(_loc7_ && ArchitecturalBookProxy)
                     {
                     }
                  }
                  addr90:
                  §§push(_loc4_);
                  if(_loc8_)
                  {
                     §§push(ITEM_LIB_RANGE);
                  }
                  var _loc5_:* = §§pop();
                  §§push(_loc5_);
                  if(_loc8_ || _loc3_)
                  {
                     §§push(§§pop() + ITEM_LIB_RANGE);
                     if(!(_loc7_ && ArchitecturalBookProxy))
                     {
                        §§push(§§pop() - 1);
                     }
                     §§push(§§pop());
                  }
                  var _loc6_:* = §§pop();
                  §§push("gui_popups_architect_");
                  if(!_loc7_)
                  {
                     §§push(_loc5_);
                     if(_loc8_)
                     {
                        §§push(§§pop() + §§pop());
                        if(_loc8_)
                        {
                           §§push(§§pop() + "_");
                           if(_loc7_)
                           {
                           }
                           §§goto(addr133);
                        }
                     }
                     addr132:
                     addr133:
                     return §§pop();
                     §§push(§§pop() + §§pop());
                  }
                  §§goto(addr132);
                  §§push(_loc6_);
               }
               §§push(§§pop() * §§pop());
               if(!(_loc7_ && Boolean(_loc2_)))
               {
                  §§push(§§pop() + 1);
               }
               §§goto(addr90);
               §§push(§§pop());
            }
            _loc4_ = §§pop();
            §§goto(addr90);
         }
         §§push(_loc4_);
         if(_loc8_)
         {
            §§push(§§pop() - 1);
            if(_loc8_)
            {
               §§push(§§pop());
               if(!_loc7_)
               {
                  §§goto(addr74);
               }
            }
            §§goto(addr89);
         }
         §§goto(addr90);
      }
      
      public function getBlueprintsByGroup(param1:String) : ArrayCollection
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc7_:IBlueprintVo = null;
         var _loc2_:Vector.<String> = new Vector.<String>();
         var _loc3_:Vector.<String> = new Vector.<String>();
         var _loc8_:* = param1;
         if(!_loc10_)
         {
            §§push(BlueprintGroupConstants.BLUEPRINT_POWERPLANT);
            if(!_loc10_)
            {
               §§push(_loc8_);
               if(!_loc10_)
               {
                  if(§§pop() === §§pop())
                  {
                     if(_loc11_)
                     {
                        §§push(0);
                        if(!_loc11_)
                        {
                           addr145:
                        }
                     }
                     else
                     {
                        addr199:
                        §§push(4);
                        if(_loc11_)
                        {
                           addr202:
                        }
                        else
                        {
                           addr238:
                        }
                     }
                  }
                  else
                  {
                     addr219:
                     §§push(BlueprintGroupConstants.BLUEPRINT_PRODUCTION);
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§push(_loc8_);
                        if(!_loc10_)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc11_)
                              {
                                 §§push(1);
                                 if(_loc11_)
                                 {
                                    §§goto(addr145);
                                 }
                                 else
                                 {
                                    addr169:
                                 }
                              }
                           }
                           else
                           {
                              §§push(BlueprintGroupConstants.BLUEPRINT_SHOP);
                              if(_loc10_)
                              {
                              }
                           }
                        }
                        addr242:
                        if(§§pop() !== §§pop())
                        {
                           §§push(7);
                        }
                     }
                     §§push(_loc8_);
                     if(_loc11_ || Boolean(this))
                     {
                        addr227:
                        if(§§pop() === §§pop())
                        {
                           if(_loc11_ || Boolean(_loc2_))
                           {
                              §§push(5);
                              if(_loc11_)
                              {
                                 §§goto(addr238);
                              }
                              else
                              {
                                 addr246:
                              }
                           }
                        }
                        else
                        {
                           addr241:
                           §§push(BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL);
                           §§push(_loc8_);
                        }
                     }
                     §§goto(addr242);
                  }
                  addr251:
                  switch(§§pop())
                  {
                     case 0:
                        _loc2_.push(ServerTagConstants.POWERPLANT);
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           break;
                        }
                        addr98:
                        break;
                     case 1:
                        _loc2_.push(ServerTagConstants.PRODUCTION);
                        if(!_loc10_)
                        {
                           break;
                        }
                        §§goto(addr98);
                        break;
                     case 2:
                        _loc2_.push(ServerTagConstants.SHOP);
                        if(_loc11_ || Boolean(_loc3_))
                        {
                           break;
                        }
                        addr76:
                        _loc3_.push(ServerTagConstants.SPECIAL);
                        if(!_loc10_)
                        {
                           break;
                        }
                        addr107:
                        break;
                     case 3:
                        _loc2_.push(ServerTagConstants.DECORATION);
                        if(!(_loc10_ && Boolean(_loc3_)))
                        {
                           §§goto(addr76);
                        }
                        §§goto(addr107);
                     case 4:
                        _loc2_.push(ServerTagConstants.GROUND);
                        if(!_loc10_)
                        {
                           break;
                        }
                        §§goto(addr98);
                        break;
                     case 5:
                        _loc2_.push(ServerTagConstants.SPECIAL);
                        if(_loc11_)
                        {
                           §§goto(addr98);
                        }
                        else
                        {
                           §§goto(addr107);
                        }
                     case 6:
                     default:
                        _loc2_.push(ServerTagConstants.RESIDENTIAL);
                        if(_loc11_)
                        {
                           §§goto(addr107);
                        }
                  }
                  var _loc4_:ArrayCollection = new ArrayCollection();
                  var _loc5_:Vector.<IBlueprintVo> = this.getBluePrintsByTags(_loc2_,_loc3_);
                  var _loc6_:ArrayCollection = new ArrayCollection();
                  if(!(_loc10_ && Boolean(_loc3_)))
                  {
                     _loc8_ = 0;
                     if(_loc11_ || Boolean(this))
                     {
                        for each(_loc7_ in _loc5_)
                        {
                           if(_loc11_)
                           {
                              §§push(this.itemCanBePlacedOnPlayfield(_loc7_));
                              if(_loc11_ || Boolean(param1))
                              {
                                 §§push(§§pop());
                                 if(!(_loc10_ && Boolean(_loc3_)))
                                 {
                                    if(§§pop())
                                    {
                                       if(_loc11_)
                                       {
                                       }
                                    }
                                    addr333:
                                    if(§§pop())
                                    {
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          addr341:
                                          _loc6_.addItem(_loc7_);
                                       }
                                    }
                                    continue;
                                 }
                                 §§pop();
                                 if(_loc10_)
                                 {
                                 }
                                 §§goto(addr341);
                              }
                              addr332:
                              §§goto(addr333);
                              §§push(!§§pop());
                           }
                           §§push(_loc7_.state == BlueprintVo.STATE_NOT_AVAILABLE);
                           if(!(_loc10_ && Boolean(this)))
                           {
                              §§goto(addr332);
                           }
                           §§goto(addr333);
                        }
                     }
                     if(_loc11_)
                     {
                        _loc6_.source.sort(sortBlueprintsByLevel);
                        if(_loc11_)
                        {
                           _loc6_.refresh();
                           if(_loc11_ || Boolean(_loc3_))
                           {
                           }
                           loop1:
                           do
                           {
                              §§push(_loc6_.length % 10 == 0);
                              if(!(_loc10_ && Boolean(_loc2_)))
                              {
                                 addr426:
                                 §§push(!§§pop());
                                 if(_loc11_ || Boolean(_loc2_))
                                 {
                                 }
                                 while(true)
                                 {
                                    if(!§§pop())
                                    {
                                       addr427:
                                       if(!(_loc10_ && Boolean(param1)))
                                       {
                                          addr434:
                                          _loc4_.addAll(_loc6_);
                                       }
                                       break loop1;
                                    }
                                    continue loop1;
                                 }
                                 addr426:
                              }
                              if(!§§pop())
                              {
                                 if(!(_loc10_ && Boolean(_loc3_)))
                                 {
                                    §§pop();
                                    if(_loc10_ && Boolean(param1))
                                    {
                                    }
                                    §§goto(addr434);
                                 }
                              }
                              §§goto(addr426);
                           }
                           while(_loc6_.addItem(null), !(_loc10_ && Boolean(param1)));
                           
                           return _loc4_;
                           addr377:
                        }
                        §§goto(addr377);
                     }
                  }
                  while(true)
                  {
                     §§goto(addr426);
                  }
                  §§goto(addr427);
               }
               addr196:
               if(§§pop() === §§pop())
               {
                  if(!_loc10_)
                  {
                     §§goto(addr199);
                  }
                  §§goto(addr251);
               }
               else
               {
                  §§push(BlueprintGroupConstants.BLUEPRINT_SPECIAL);
                  if(_loc11_ || Boolean(param1))
                  {
                     §§goto(addr219);
                  }
                  §§goto(addr241);
               }
            }
            §§push(_loc8_);
            if(_loc11_ || Boolean(this))
            {
               if(§§pop() === §§pop())
               {
                  if(_loc11_ || Boolean(_loc2_))
                  {
                     §§push(2);
                     if(!_loc10_)
                     {
                        §§goto(addr169);
                     }
                  }
                  else
                  {
                     §§goto(addr199);
                  }
                  §§goto(addr238);
               }
               else
               {
                  §§push(BlueprintGroupConstants.BLUEPRINT_DECORATION);
                  if(_loc11_)
                  {
                     §§push(_loc8_);
                     if(!_loc10_)
                     {
                        if(§§pop() === §§pop())
                        {
                           if(_loc11_ || Boolean(param1))
                           {
                              §§push(3);
                              if(!_loc11_)
                              {
                                 §§goto(addr202);
                              }
                           }
                        }
                        else
                        {
                           §§push(BlueprintGroupConstants.BLUEPRINT_GROUNDS);
                           if(_loc11_)
                           {
                           }
                           §§goto(addr241);
                        }
                     }
                     §§goto(addr196);
                  }
                  §§push(_loc8_);
                  if(_loc11_)
                  {
                     §§goto(addr196);
                  }
                  §§goto(addr242);
               }
            }
            §§goto(addr227);
         }
         §§push(6);
         if(!_loc10_)
         {
            §§goto(addr246);
         }
         §§goto(addr251);
      }
      
      private function itemCanBePlacedOnPlayfield(param1:IBlueprintVo) : Boolean
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:ConfigPlayfieldItemPlayfieldRestrictionDTO = null;
         §§push(this._playfieldProxy.config.id);
         if(!_loc7_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         for each(_loc3_ in param1.configObj.playfieldRestrictions)
         {
            if(_loc6_)
            {
               if(_loc3_.configPlayfieldId == _loc2_)
               {
                  if(_loc6_ || Boolean(param1))
                  {
                     return false;
                  }
               }
            }
         }
         return true;
      }
      
      private function getBluePrintsByTags(param1:Vector.<String>, param2:Vector.<String>) : Vector.<IBlueprintVo>
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc5_:ConfigPlayfieldItemDTO = null;
         var _loc6_:BlueprintVo = null;
         var _loc7_:ConfigPlayfieldItemDTO = null;
         var _loc3_:Vector.<IBlueprintVo> = new Vector.<IBlueprintVo>();
         var _loc4_:Vector.<ConfigPlayfieldItemDTO> = new Vector.<ConfigPlayfieldItemDTO>();
         var _loc8_:int = 0;
         var _loc9_:* = this._gameConfigProxy.getConfigPlayfieldItemsByTags(param1,param2);
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc9_,_loc8_));
            if(_loc11_)
            {
               if(!§§pop())
               {
                  if(!(_loc10_ && Boolean(param2)))
                  {
                     if(!(_loc10_ && Boolean(this)))
                     {
                        if(_loc11_)
                        {
                           _loc8_ = 0;
                           if(_loc11_ || Boolean(param1))
                           {
                              _loc9_ = _loc4_;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc9_,_loc8_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr163);
                     }
                     §§goto(addr162);
                  }
                  addr162:
                  addr163:
               }
               _loc5_ = §§nextvalue(_loc8_,_loc9_);
               if(_loc11_)
               {
                  _loc4_.push(_loc5_);
               }
               continue;
               return _loc3_;
            }
            break;
         }
         while(true)
         {
            if(§§pop())
            {
               _loc7_ = §§nextvalue(_loc8_,_loc9_);
               if(!_loc10_)
               {
                  if(!this.shouldShowPermissionInBook(_loc7_))
                  {
                     continue;
                  }
               }
               _loc6_ = this.getBluePrint(_loc7_);
               if(!_loc10_)
               {
                  if(!this._eventProxy.mayShowItem(_loc6_.permission.config))
                  {
                     continue;
                  }
                  if(!(_loc10_ && Boolean(this)))
                  {
                     §§push(_loc6_);
                     §§push(this._eventProxy.mayBuyItem(_loc6_.permission.config));
                     if(_loc11_)
                     {
                        §§push(!§§pop());
                     }
                     §§pop().permissionLockedByEvent = §§pop();
                     if(!(_loc11_ || Boolean(param1)))
                     {
                        continue;
                     }
                  }
               }
               _loc3_.push(_loc6_);
               continue;
            }
            §§goto(addr161);
         }
      }
      
      public function getBluePrint(param1:ConfigPlayfieldItemDTO) : BlueprintVo
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc2_:PlayfieldItemPermissionDTO = null;
         var _loc6_:ConfigNeedDTO = null;
         var _loc7_:ConfigNeedStackDTO = null;
         var _loc8_:ConfigGoodDTO = null;
         if(_loc14_)
         {
            §§push(this._goodStockProxy);
            if(_loc14_)
            {
               if(§§pop() == null)
               {
                  if(_loc14_)
                  {
                     this._goodStockProxy = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            addr46:
            _loc2_ = §§pop().getPermissionByConfigId(param1.permissionConfigId);
            if(_loc14_ || Boolean(this))
            {
               §§push(this._restrictionProxy);
               if(!_loc13_)
               {
                  if(§§pop() == null)
                  {
                     if(_loc14_ || Boolean(param1))
                     {
                        this._restrictionProxy = facade.retrieveProxy(RestrictionProxy.NAME) as RestrictionProxy;
                     }
                  }
               }
               §§goto(addr81);
            }
            addr81:
            var _loc3_:Vector.<ConfigGroundRestrictionDTO> = §§pop().getWhiteListRestrictionsForItem(param1);
            var _loc4_:Vector.<ConfigGoodDTO> = new Vector.<ConfigGoodDTO>();
            if(_loc14_)
            {
               if(param1.tags.indexOf(ServerTagConstants.SHOP) != -1)
               {
               }
               §§goto(addr189);
            }
            for each(_loc6_ in param1.needShopConfigs)
            {
               if(_loc14_)
               {
                  var _loc11_:int = 0;
                  if(!_loc13_)
                  {
                     for each(_loc7_ in _loc6_.requiredGoods)
                     {
                        §§push(_loc7_.configOutout);
                        if(!(_loc13_ && Boolean(this)))
                        {
                           if(§§pop() != null)
                           {
                              addr161:
                              if(_loc14_ || Boolean(this))
                              {
                                 §§push(_loc7_.configOutout);
                              }
                              _loc8_ = this._gameConfigProxy.config.goods[_loc7_.configOutout.configId];
                              if(!(_loc13_ && Boolean(this)))
                              {
                                 _loc4_.push(_loc8_);
                              }
                           }
                           continue;
                        }
                        if(§§pop().type != ServerOutputConstants.GOOD)
                        {
                           continue;
                        }
                        §§goto(addr161);
                     }
                  }
               }
            }
            addr189:
            §§push(this._serverStorageProxy.isPlayfieldItemConfigIdViewed(param1.id));
            if(_loc14_)
            {
               §§push(!§§pop());
            }
            var _loc5_:* = §§pop();
            if(!(_loc13_ && Boolean(param1)))
            {
               if(param1.unlockLevel > this._playerResourceProxy.userLevel)
               {
                  if(_loc14_ || Boolean(_loc3_))
                  {
                     _loc5_ = false;
                  }
               }
            }
            return new BlueprintVo(param1,_loc2_,this._playerResourceProxy.userLevel,_loc3_,this._playerResourceProxy.ingameCurrency,this._playerResourceProxy.realCurrency,_loc4_,_loc5_);
            §§push(this._restrictionProxy);
         }
         §§goto(addr46);
         §§push(this._goodStockProxy);
      }
      
      public function blueprintSelected(param1:IBlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            sendNotification(ApplicationNotificationConstants.BLUEPRINT_SELECTED,{
               "config":param1.configObj,
               "buyPermission":param1.permission.permissionsLeft <= 0
            });
         }
      }
      
      private function shouldShowPermissionInBook(param1:ConfigPlayfieldItemDTO) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(!(_loc3_ && _loc2_))
         {
            §§push(param1.buyable);
            if(_loc4_ || Boolean(this))
            {
               if(§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     return true;
                  }
               }
            }
         }
         var _loc2_:PlayfieldItemPermissionDTO = this._goodStockProxy.getPermissionByConfigId(param1.permissionConfigId,false);
         if(_loc4_ || Boolean(param1))
         {
            if(_loc2_ != null)
            {
               if(_loc4_)
               {
               }
               §§goto(addr174);
            }
            addr191:
            addr192:
            return §§pop();
            §§push(false);
         }
         §§push(_loc2_.permissionsLeft == 0);
         if(!_loc3_)
         {
            §§push(§§pop());
            if(_loc4_)
            {
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     §§pop();
                     if(!(_loc3_ && Boolean(this)))
                     {
                        §§push(_loc2_.config.buyCap);
                        if(_loc4_ || Boolean(param1))
                        {
                           §§push(-1);
                           if(_loc4_ || Boolean(param1))
                           {
                              §§push(§§pop() == §§pop());
                              if(_loc4_)
                              {
                                 §§push(!§§pop());
                                 if(_loc3_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr192);
                              }
                           }
                           addr138:
                           §§push(§§pop() >= §§pop());
                           if(_loc4_ || Boolean(this))
                           {
                              addr146:
                              if(§§pop())
                              {
                                 if(!_loc4_)
                                 {
                                    §§goto(addr182);
                                 }
                              }
                              else
                              {
                                 §§push(param1.isUpgrade);
                                 if(_loc3_)
                                 {
                                 }
                                 §§goto(addr179);
                              }
                              §§goto(addr192);
                           }
                           if(!§§pop())
                           {
                              if(!(_loc3_ && Boolean(this)))
                              {
                                 §§goto(addr174);
                              }
                              §§goto(addr182);
                           }
                           §§goto(addr191);
                        }
                        addr135:
                        §§goto(addr138);
                        §§push(_loc2_.config.buyCap);
                     }
                     §§push(false);
                     if(_loc4_)
                     {
                     }
                  }
                  return §§pop();
               }
               §§push(§§pop());
            }
            if(§§pop())
            {
               if(!_loc3_)
               {
                  §§pop();
                  if(_loc4_ || Boolean(param1))
                  {
                     §§goto(addr135);
                     §§push(_loc2_.permissionsBought);
                  }
                  §§goto(addr182);
               }
            }
            §§goto(addr146);
         }
         addr174:
         §§push(isFirstLevelTownHall(param1));
         if(_loc4_)
         {
            addr179:
            if(!§§pop())
            {
               if(!_loc3_)
               {
                  addr182:
                  §§push(true);
                  if(_loc4_ || _loc3_)
                  {
                  }
               }
               §§goto(addr192);
            }
         }
         return §§pop();
      }
      
      public function subData_RefillCCOutcome(param1:BlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._verifiedBlueprintVo);
            if(_loc2_)
            {
               §§pop().outcomeCCVOList.removeAll();
               if(_loc2_)
               {
                  §§push(this._verifiedBlueprintVo);
                  if(!_loc3_)
                  {
                     §§push(§§pop().outcomeCCVO);
                     if(_loc2_ || Boolean(this))
                     {
                        §§push("gui_popups_paperPopup");
                        if(_loc2_ || _loc3_)
                        {
                           §§pop().visualLibName = §§pop();
                           if(!(_loc3_ && Boolean(this)))
                           {
                              §§push(this._verifiedBlueprintVo);
                              if(!(_loc3_ && _loc3_))
                              {
                                 §§push(§§pop().outcomeCCVO);
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§push("cc_icon_medium");
                                    if(_loc2_ || _loc3_)
                                    {
                                       §§pop().visualName = §§pop();
                                       if(!_loc3_)
                                       {
                                          if(param1.output < 0)
                                          {
                                             if(_loc3_ && Boolean(param1))
                                             {
                                             }
                                             addr195:
                                             §§push(this._verifiedBlueprintVo);
                                             if(!_loc3_)
                                             {
                                                addr135:
                                                §§push(§§pop().outcomeCCVO);
                                                if(_loc3_ && _loc3_)
                                                {
                                                }
                                                addr196:
                                                §§push("+ ");
                                                if(_loc2_ || Boolean(this))
                                                {
                                                   addr215:
                                                   §§push(§§pop() + LocaUtils.getThousendSeperatedNumber(param1.output));
                                                }
                                             }
                                             §§goto(addr196);
                                             §§push(§§pop().outcomeCCVO);
                                          }
                                          else
                                          {
                                             §§push(this._verifiedBlueprintVo);
                                             if(_loc3_)
                                             {
                                             }
                                          }
                                       }
                                       addr173:
                                    }
                                    addr151:
                                    §§push(LocaUtils.getThousendSeperatedNumber(param1.output));
                                    if(_loc2_)
                                    {
                                       §§push(§§pop() + §§pop());
                                       if(!(_loc3_ && Boolean(param1)))
                                       {
                                          §§pop().textLabel = §§pop();
                                          if(!(_loc3_ && _loc2_))
                                          {
                                             §§goto(addr173);
                                          }
                                       }
                                    }
                                    §§goto(addr215);
                                 }
                                 addr143:
                                 §§push("- ");
                                 if(_loc2_ || Boolean(this))
                                 {
                                    §§goto(addr151);
                                 }
                                 §§goto(addr215);
                              }
                              §§push(§§pop().outcomeCCVO);
                              if(_loc3_)
                              {
                              }
                              §§goto(addr196);
                           }
                           addr219:
                           §§push(this._verifiedBlueprintVo);
                        }
                        §§pop().textLabel = §§pop();
                        if(_loc2_)
                        {
                           §§goto(addr219);
                        }
                        §§goto(addr227);
                     }
                     addr183:
                     §§pop().valueColor = this._greenColor;
                     if(_loc3_)
                     {
                     }
                     §§goto(addr219);
                  }
                  §§goto(addr221);
               }
               §§push(this._verifiedBlueprintVo);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§goto(addr195);
               }
               addr221:
               §§pop().outcomeCCVOList.addItem(this._verifiedBlueprintVo.outcomeCCVO.clone());
               addr227:
               return;
            }
            addr99:
            §§push(§§pop().outcomeCCVO);
            if(_loc2_ || Boolean(this))
            {
               §§push(this._redColor);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().valueColor = §§pop();
                  if(_loc2_ || _loc3_)
                  {
                     §§goto(addr195);
                  }
               }
               else
               {
                  §§goto(addr183);
               }
               §§goto(addr219);
            }
            §§goto(addr143);
         }
         §§push(this._verifiedBlueprintVo);
         if(!(_loc3_ && Boolean(param1)))
         {
            §§goto(addr99);
         }
         §§goto(addr135);
      }
      
      public function subData_RefillOutcome(param1:BlueprintVo) : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigGoodDTO = null;
         if(!(_loc6_ && Boolean(_loc3_)))
         {
            §§push(this._verifiedBlueprintVo);
            if(_loc7_ || Boolean(param1))
            {
               §§pop().outcomeVOList.removeAll();
               if(_loc7_ || _loc2_)
               {
               }
               §§goto(addr46);
            }
            §§goto(addr44);
         }
         addr44:
         §§pop().outcomeVO.cleanAll();
         addr46:
         var _loc2_:Vector.<ConfigGoodDTO> = param1.products;
         for each(_loc3_ in _loc2_)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               §§push(this._verifiedBlueprintVo);
               if(_loc7_)
               {
                  §§push(§§pop().outcomeVO);
                  if(!(_loc6_ && Boolean(this)))
                  {
                     §§push("gui_popups_smallGoodIcons");
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§pop().visualLibName = §§pop();
                        if(_loc7_)
                        {
                           §§push(this._verifiedBlueprintVo);
                           if(_loc6_)
                           {
                           }
                           addr134:
                           §§push(§§pop().outcomeVO);
                           §§push(LocaUtils);
                           §§push("rcl.goods.goodname");
                           §§push("rcl.goods.goodname.");
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(§§pop() + _loc3_.gfxId);
                           }
                           §§pop().toolTip = §§pop().getString(§§pop(),§§pop());
                           if(!(_loc7_ || Boolean(this)))
                           {
                              continue;
                           }
                        }
                        addr130:
                        §§push(this._verifiedBlueprintVo);
                        if(!_loc6_)
                        {
                           §§goto(addr134);
                        }
                        §§pop().outcomeVOList.addItem(this._verifiedBlueprintVo.outcomeVO.clone());
                        continue;
                     }
                     addr122:
                     §§pop().visualName = §§pop();
                     if(!(_loc7_ || Boolean(this)))
                     {
                        continue;
                     }
                     §§goto(addr130);
                  }
                  addr111:
                  §§push("small_");
                  if(!(_loc6_ && Boolean(param1)))
                  {
                     §§push(§§pop() + _loc3_.gfxId);
                  }
                  §§goto(addr122);
               }
               §§push(§§pop().outcomeVO);
               if(_loc7_ || Boolean(this))
               {
                  §§goto(addr111);
               }
               §§goto(addr134);
            }
            §§goto(addr130);
            §§push(this._verifiedBlueprintVo);
         }
         this._verifiedBlueprintVo;
      }
      
      public function subData_RefillMaterial(param1:BlueprintVo) : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:ConfigOutputDTO = null;
         var _loc5_:uint = 0;
         var _loc6_:* = 0;
         var _loc7_:* = null;
         if(_loc10_)
         {
            §§push(this._verifiedBlueprintVo);
            if(!_loc11_)
            {
               §§pop().materialVOList.removeAll();
               if(_loc10_)
               {
                  §§push(this._verifiedBlueprintVo);
               }
            }
            §§pop().materialVO.cleanAll();
         }
         var _loc2_:Vector.<ConfigOutputDTO> = param1.material;
         var _loc3_:int = 0;
         for each(_loc4_ in _loc2_)
         {
            if(!_loc11_)
            {
               _loc3_++;
               if(!(_loc11_ && Boolean(this)))
               {
                  §§push(this._verifiedBlueprintVo);
                  if(!(_loc11_ && Boolean(this)))
                  {
                     §§push(§§pop().materialVO);
                     if(!_loc11_)
                     {
                        §§push("gui_popups_smallGoodIcons");
                        if(_loc10_)
                        {
                           §§pop().visualLibName = §§pop();
                           if(_loc11_)
                           {
                           }
                           addr174:
                           §§push(this._verifiedBlueprintVo);
                           if(_loc10_)
                           {
                              addr186:
                              §§pop().materialVO.toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.needs",[_loc5_,_loc6_,_loc7_]);
                              if(_loc11_)
                              {
                                 continue;
                              }
                              §§push(this._verifiedBlueprintVo);
                           }
                           §§pop().materialVOList.addItem(this._verifiedBlueprintVo.materialVO.clone());
                           continue;
                        }
                        addr115:
                        §§pop().visualName = §§pop() + _loc4_.goodConfig.gfxId;
                        addr111:
                        if(!(_loc10_ || Boolean(_loc2_)))
                        {
                           continue;
                        }
                     }
                     addr103:
                     §§push("small_");
                     if(!(_loc11_ && Boolean(_loc3_)))
                     {
                        §§goto(addr111);
                     }
                     §§goto(addr115);
                  }
                  addr88:
                  §§push(§§pop().materialVO);
                  if(!(_loc11_ && Boolean(_loc2_)))
                  {
                     §§goto(addr103);
                  }
                  §§goto(addr186);
               }
               §§push(_loc3_);
               if(_loc10_ || Boolean(param1))
               {
                  _loc5_ = §§pop();
                  if(_loc10_)
                  {
                     §§push(int(Math.abs(_loc4_.outputAmount)));
                  }
                  §§goto(addr174);
               }
               _loc6_ = §§pop();
               if(_loc11_ && Boolean(_loc2_))
               {
                  continue;
               }
               §§push(LocaUtils);
               §§push("rcl.goods.goodname");
               §§push("rcl.goods.goodname.");
               if(_loc10_ || Boolean(_loc3_))
               {
                  §§push(§§pop() + _loc4_.goodConfig.gfxId);
               }
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(_loc10_)
               {
                  §§push(§§pop());
               }
               _loc7_ = §§pop();
               if(_loc11_ && Boolean(param1))
               {
                  continue;
               }
               §§goto(addr174);
            }
            §§push(this._verifiedBlueprintVo);
            if(!_loc11_)
            {
               §§goto(addr88);
            }
            §§goto(addr174);
         }
      }
      
      public function subData_RefillEffects(param1:BlueprintVo) : void
      {
         var _loc14_:Boolean = false;
         var _loc15_:Boolean = true;
         var _loc2_:ConfigGroundRestrictionDTO = null;
         var _loc3_:Vector.<BlueprintImageValueVO> = null;
         var _loc4_:Vector.<BlueprintImageValueVO> = null;
         var _loc5_:Vector.<BlueprintImageValueVO> = null;
         var _loc6_:ConfigOutputDTO = null;
         var _loc7_:BlueprintImageValueVO = null;
         var _loc8_:* = NaN;
         var _loc9_:* = NaN;
         var _loc10_:BlueprintImageValueVO = null;
         var _loc11_:Vector.<BlueprintImageValueVO> = null;
         if(_loc15_ || Boolean(_loc3_))
         {
            §§push(this._verifiedBlueprintVo);
            if(_loc15_)
            {
               §§pop().buildableLandVOList.removeAll();
               if(!(_loc14_ && Boolean(_loc3_)))
               {
                  §§push(this._verifiedBlueprintVo);
                  if(_loc15_ || Boolean(_loc2_))
                  {
                     §§push(§§pop().buildableLandVO);
                     if(_loc15_ || Boolean(param1))
                     {
                        §§pop().cleanAll();
                        if(_loc15_)
                        {
                        }
                     }
                     addr85:
                     §§pop().visualLibName = "gui_popups_paperPopup";
                  }
               }
               §§push(this._verifiedBlueprintVo);
            }
            §§goto(addr85);
            §§push(§§pop().buildableLandVO);
         }
         var _loc12_:int = 0;
         var _loc13_:* = param1.restrictions;
         for each(_loc2_ in _loc13_)
         {
            if(_loc15_)
            {
               §§push(_loc2_.groundType);
               if(!_loc14_)
               {
                  §§push(ServerRestrictionConstants.FARMLAND);
                  if(!(_loc14_ && Boolean(_loc2_)))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc15_)
                        {
                           §§push(this._verifiedBlueprintVo);
                           if(!_loc14_)
                           {
                              §§push(§§pop().buildableLandVO);
                              if(!_loc14_)
                              {
                                 §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.farmland"));
                                 if(_loc15_ || Boolean(_loc3_))
                                 {
                                    §§pop().toolTip = §§pop();
                                    if(!_loc14_)
                                    {
                                       §§push(this._verifiedBlueprintVo);
                                       if(!_loc14_)
                                       {
                                          §§push(§§pop().buildableLandVO);
                                          if(_loc15_)
                                          {
                                             §§push("restriction_icon_farmland");
                                             if(_loc15_)
                                             {
                                                §§pop().visualName = §§pop();
                                                if(_loc15_ || Boolean(_loc2_))
                                                {
                                                }
                                             }
                                             addr289:
                                             §§pop().visualName = §§pop();
                                             addr614:
                                             if(!(_loc14_ && Boolean(_loc2_)))
                                             {
                                                addr297:
                                                §§push(_loc2_.groundType);
                                                if(_loc15_)
                                                {
                                                   §§push(ServerRestrictionConstants.SPRING);
                                                   if(!_loc14_)
                                                   {
                                                      addr372:
                                                      addr305:
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(!_loc14_)
                                                         {
                                                            §§push(this._verifiedBlueprintVo);
                                                            if(!(_loc14_ && Boolean(_loc2_)))
                                                            {
                                                               addr317:
                                                               §§push(§§pop().buildableLandVO);
                                                               if(_loc15_ || Boolean(this))
                                                               {
                                                                  §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.spring"));
                                                                  if(_loc15_ || Boolean(this))
                                                                  {
                                                                     §§pop().toolTip = §§pop();
                                                                     if(_loc15_ || Boolean(_loc3_))
                                                                     {
                                                                        addr344:
                                                                        §§push(this._verifiedBlueprintVo);
                                                                        if(!(_loc14_ && Boolean(_loc2_)))
                                                                        {
                                                                           §§push(§§pop().buildableLandVO);
                                                                           if(_loc14_)
                                                                           {
                                                                           }
                                                                           addr698:
                                                                           §§push("restriction_icon_mountain");
                                                                           if(!_loc14_)
                                                                           {
                                                                              addr701:
                                                                              §§pop().visualName = §§pop();
                                                                              if(_loc14_)
                                                                              {
                                                                              }
                                                                              addr737:
                                                                              §§push(this._verifiedBlueprintVo.buildableLandVO);
                                                                              §§push("restriction_icon_snow");
                                                                           }
                                                                           §§pop().visualName = §§pop();
                                                                        }
                                                                        addr402:
                                                                        §§push(§§pop().buildableLandVO);
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.grass"));
                                                                           if(_loc14_)
                                                                           {
                                                                           }
                                                                           addr536:
                                                                           §§pop().toolTip = §§pop();
                                                                           if(!(_loc14_ && Boolean(_loc2_)))
                                                                           {
                                                                              addr544:
                                                                              §§push(this._verifiedBlueprintVo);
                                                                              if(_loc14_)
                                                                              {
                                                                              }
                                                                              §§goto(addr737);
                                                                           }
                                                                           addr639:
                                                                           §§push(_loc2_.groundType);
                                                                           if(!(_loc14_ && Boolean(this)))
                                                                           {
                                                                              addr648:
                                                                              §§push(ServerRestrictionConstants.MOUNTAIN);
                                                                              if(_loc15_)
                                                                              {
                                                                                 if(§§pop() == §§pop())
                                                                                 {
                                                                                    if(_loc15_)
                                                                                    {
                                                                                       addr655:
                                                                                       §§push(this._verifiedBlueprintVo);
                                                                                       if(!(_loc14_ && Boolean(this)))
                                                                                       {
                                                                                          §§push(§§pop().buildableLandVO);
                                                                                          if(_loc15_ || Boolean(_loc2_))
                                                                                          {
                                                                                          }
                                                                                          §§goto(addr737);
                                                                                       }
                                                                                       addr695:
                                                                                       §§push(§§pop().buildableLandVO);
                                                                                       if(!_loc14_)
                                                                                       {
                                                                                          §§goto(addr698);
                                                                                       }
                                                                                       §§pop().toolTip = LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.snow");
                                                                                       addr728:
                                                                                       if(_loc14_)
                                                                                       {
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr737);
                                                                                 }
                                                                              }
                                                                              addr708:
                                                                              if(§§pop() == §§pop())
                                                                              {
                                                                                 if(!_loc14_)
                                                                                 {
                                                                                    addr711:
                                                                                    §§push(this._verifiedBlueprintVo);
                                                                                    if(_loc15_ || Boolean(this))
                                                                                    {
                                                                                       addr720:
                                                                                       §§push(§§pop().buildableLandVO);
                                                                                       if(!(_loc14_ && Boolean(this)))
                                                                                       {
                                                                                          §§goto(addr728);
                                                                                       }
                                                                                    }
                                                                                    §§goto(addr737);
                                                                                 }
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                     addr740:
                                                                  }
                                                                  §§pop().toolTip = §§pop();
                                                                  if(!_loc14_)
                                                                  {
                                                                     addr414:
                                                                     §§push(this._verifiedBlueprintVo);
                                                                     if(_loc15_)
                                                                     {
                                                                        §§push(§§pop().buildableLandVO);
                                                                        if(_loc15_)
                                                                        {
                                                                           §§push("restriction_icon_grass");
                                                                           if(_loc15_ || Boolean(this))
                                                                           {
                                                                              addr429:
                                                                              §§pop().visualName = §§pop();
                                                                              if(_loc15_ || Boolean(_loc3_))
                                                                              {
                                                                              }
                                                                              §§goto(addr740);
                                                                           }
                                                                           §§goto(addr701);
                                                                        }
                                                                        addr491:
                                                                        §§push("restriction_icon_coast");
                                                                        if(_loc15_ || Boolean(this))
                                                                        {
                                                                           §§pop().visualName = §§pop();
                                                                           if(_loc15_)
                                                                           {
                                                                           }
                                                                           §§goto(addr701);
                                                                        }
                                                                        addr629:
                                                                        §§pop().visualName = §§pop();
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§goto(addr639);
                                                                        }
                                                                        §§goto(addr701);
                                                                     }
                                                                     §§goto(addr695);
                                                                  }
                                                                  §§goto(addr711);
                                                               }
                                                               addr626:
                                                               §§push("restriction_icon_fishery");
                                                               if(_loc15_)
                                                               {
                                                                  §§goto(addr629);
                                                               }
                                                               §§goto(addr701);
                                                            }
                                                         }
                                                         addr704:
                                                         §§push(_loc2_.groundType);
                                                      }
                                                      §§push(_loc2_.groundType);
                                                      if(!(_loc14_ && Boolean(this)))
                                                      {
                                                         addr381:
                                                         §§push(ServerRestrictionConstants.BUILDINGLAND);
                                                         if(_loc15_)
                                                         {
                                                         }
                                                         §§goto(addr708);
                                                      }
                                                      addr571:
                                                      §§push(ServerRestrictionConstants.FISHINGGROUND);
                                                      if(_loc15_ || Boolean(_loc3_))
                                                      {
                                                      }
                                                      §§goto(addr708);
                                                   }
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(!(_loc14_ && Boolean(this)))
                                                      {
                                                         §§push(this._verifiedBlueprintVo);
                                                         if(!(_loc14_ && Boolean(_loc3_)))
                                                         {
                                                            §§goto(addr402);
                                                         }
                                                      }
                                                   }
                                                }
                                                §§goto(addr708);
                                                §§push(ServerRestrictionConstants.SNOW);
                                             }
                                             §§push(this._verifiedBlueprintVo);
                                             if(!(_loc14_ && Boolean(param1)))
                                             {
                                                addr623:
                                                §§push(§§pop().buildableLandVO);
                                                if(_loc15_)
                                                {
                                                   §§goto(addr626);
                                                }
                                                §§goto(addr695);
                                             }
                                             §§goto(addr720);
                                          }
                                          §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.mountain"));
                                          if(_loc14_ && Boolean(_loc3_))
                                          {
                                          }
                                          §§goto(addr695);
                                       }
                                       addr218:
                                       §§push(§§pop().buildableLandVO);
                                       if(_loc15_)
                                       {
                                          §§push("restriction_icon_claypit");
                                          if(!_loc14_)
                                          {
                                             §§pop().visualName = §§pop();
                                             if(!_loc14_)
                                             {
                                                addr227:
                                                §§push(_loc2_.groundType);
                                                if(_loc15_)
                                                {
                                                   §§push(ServerRestrictionConstants.RIVER);
                                                   if(_loc15_ || Boolean(_loc2_))
                                                   {
                                                      if(§§pop() == §§pop())
                                                      {
                                                         if(_loc15_)
                                                         {
                                                            §§push(this._verifiedBlueprintVo);
                                                            if(_loc15_)
                                                            {
                                                               §§push(§§pop().buildableLandVO);
                                                               if(!_loc14_)
                                                               {
                                                                  §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.river"));
                                                                  if(_loc15_)
                                                                  {
                                                                     addr256:
                                                                     §§pop().toolTip = §§pop();
                                                                     if(_loc15_ || Boolean(param1))
                                                                     {
                                                                     }
                                                                     §§goto(addr344);
                                                                  }
                                                               }
                                                               addr530:
                                                               §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.sea"));
                                                               if(!_loc14_)
                                                               {
                                                                  §§goto(addr536);
                                                               }
                                                               §§goto(addr695);
                                                            }
                                                            §§goto(addr344);
                                                         }
                                                      }
                                                      §§goto(addr297);
                                                   }
                                                   addr450:
                                                   if(§§pop() == §§pop())
                                                   {
                                                      if(_loc15_)
                                                      {
                                                         §§push(this._verifiedBlueprintVo);
                                                         if(_loc15_ || Boolean(param1))
                                                         {
                                                            §§push(§§pop().buildableLandVO);
                                                            if(_loc15_ || Boolean(_loc2_))
                                                            {
                                                               §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.coast"));
                                                               if(!(_loc14_ && Boolean(_loc2_)))
                                                               {
                                                                  §§pop().toolTip = §§pop();
                                                                  if(!_loc14_)
                                                                  {
                                                                     §§push(this._verifiedBlueprintVo);
                                                                     if(!_loc14_)
                                                                     {
                                                                        §§push(§§pop().buildableLandVO);
                                                                        if(!_loc14_)
                                                                        {
                                                                           §§goto(addr491);
                                                                        }
                                                                     }
                                                                     §§goto(addr623);
                                                                  }
                                                                  §§goto(addr701);
                                                               }
                                                               §§goto(addr536);
                                                            }
                                                            addr551:
                                                            §§push("restriction_icon_sea");
                                                            if(_loc15_)
                                                            {
                                                               §§pop().visualName = §§pop();
                                                               if(!(_loc14_ && Boolean(this)))
                                                               {
                                                                  addr562:
                                                                  §§push(_loc2_.groundType);
                                                                  if(!(_loc14_ && Boolean(_loc2_)))
                                                                  {
                                                                     §§goto(addr571);
                                                                  }
                                                                  §§goto(addr648);
                                                               }
                                                               §§goto(addr655);
                                                            }
                                                         }
                                                      }
                                                      §§goto(addr711);
                                                   }
                                                }
                                                §§goto(addr381);
                                             }
                                             §§goto(addr740);
                                          }
                                          §§goto(addr491);
                                       }
                                       addr600:
                                       §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.fish_grounds"));
                                       if(_loc15_ || Boolean(this))
                                       {
                                          §§pop().toolTip = §§pop();
                                          if(!_loc14_)
                                          {
                                             §§goto(addr614);
                                          }
                                          §§goto(addr740);
                                       }
                                    }
                                    §§push(_loc2_.groundType);
                                    if(_loc14_)
                                    {
                                    }
                                    §§goto(addr648);
                                 }
                                 §§pop().toolTip = §§pop();
                                 if(!(_loc14_ && Boolean(_loc2_)))
                                 {
                                    addr691:
                                    §§push(this._verifiedBlueprintVo);
                                    if(_loc15_)
                                    {
                                       §§goto(addr655);
                                    }
                                    §§goto(addr720);
                                 }
                                 §§goto(addr704);
                              }
                              addr356:
                              §§push("restriction_icon_spring");
                              if(!(_loc14_ && Boolean(_loc2_)))
                              {
                                 addr364:
                                 §§pop().visualName = §§pop();
                                 if(_loc15_ || Boolean(this))
                                 {
                                    §§goto(addr372);
                                 }
                                 §§goto(addr414);
                              }
                              §§goto(addr429);
                           }
                           §§push(§§pop().buildableLandVO);
                           if(_loc15_)
                           {
                              §§goto(addr551);
                           }
                           §§goto(addr698);
                        }
                        §§push(this._verifiedBlueprintVo);
                        if(_loc15_ || Boolean(_loc2_))
                        {
                           §§push(§§pop().buildableLandVO);
                           if(_loc15_ || Boolean(_loc3_))
                           {
                              §§push("restriction_icon_river");
                              if(!(_loc14_ && Boolean(param1)))
                              {
                                 §§goto(addr289);
                              }
                              §§goto(addr364);
                           }
                           §§goto(addr356);
                        }
                        addr522:
                        §§push(§§pop().buildableLandVO);
                        if(_loc15_ || Boolean(this))
                        {
                           §§goto(addr530);
                        }
                        §§goto(addr600);
                     }
                     §§push(_loc2_.groundType);
                     if(!(_loc14_ && Boolean(param1)))
                     {
                        §§push(ServerRestrictionConstants.CLAYPIT);
                        if(_loc15_ || Boolean(_loc3_))
                        {
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc14_ && Boolean(this)))
                              {
                                 §§push(this._verifiedBlueprintVo);
                                 if(!(_loc14_ && Boolean(_loc3_)))
                                 {
                                    §§push(§§pop().buildableLandVO);
                                    if(_loc15_)
                                    {
                                       §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.permission.claypit"));
                                       if(!_loc14_)
                                       {
                                          §§pop().toolTip = §§pop();
                                          if(!(_loc14_ && Boolean(_loc2_)))
                                          {
                                             §§push(this._verifiedBlueprintVo);
                                             if(_loc15_ || Boolean(this))
                                             {
                                                §§goto(addr218);
                                             }
                                             §§goto(addr317);
                                          }
                                          §§goto(addr691);
                                       }
                                       §§goto(addr256);
                                    }
                                    §§goto(addr655);
                                 }
                                 §§goto(addr701);
                              }
                              §§goto(addr711);
                           }
                           §§goto(addr227);
                        }
                        §§goto(addr305);
                     }
                     §§goto(addr297);
                  }
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc14_ && Boolean(_loc2_)))
                     {
                        §§push(this._verifiedBlueprintVo);
                        if(_loc15_)
                        {
                           addr592:
                           §§push(§§pop().buildableLandVO);
                           if(_loc15_ || Boolean(_loc2_))
                           {
                              §§goto(addr218);
                           }
                           §§goto(addr317);
                        }
                        §§goto(addr701);
                     }
                     §§goto(addr704);
                  }
                  §§goto(addr536);
               }
               §§push(ServerRestrictionConstants.SEA);
               if(_loc15_)
               {
                  if(§§pop() == §§pop())
                  {
                     if(!_loc14_)
                     {
                        §§push(this._verifiedBlueprintVo);
                        if(!(_loc14_ && Boolean(_loc2_)))
                        {
                           §§goto(addr522);
                        }
                        §§goto(addr592);
                     }
                     §§goto(addr544);
                  }
                  §§goto(addr562);
               }
               §§goto(addr648);
            }
            §§push(_loc2_.groundType);
            if(_loc15_ || Boolean(_loc2_))
            {
               §§push(ServerRestrictionConstants.COAST);
               if(_loc15_)
               {
                  §§goto(addr450);
               }
            }
            §§goto(addr648);
         }
         if(!_loc14_)
         {
            this._verifiedBlueprintVo.buildableLandVO.descriptionText = this._verifiedBlueprintVo.buildableLandVO.toolTip;
         }
         _loc3_ = new Vector.<BlueprintImageValueVO>();
         _loc4_ = new Vector.<BlueprintImageValueVO>();
         _loc5_ = new Vector.<BlueprintImageValueVO>();
         if(!(_loc14_ && Boolean(_loc3_)))
         {
            _loc12_ = 0;
            if(_loc15_ || Boolean(param1))
            {
               for each(_loc6_ in param1.consequences)
               {
                  if(_loc6_.resourceConfig == null)
                  {
                     continue;
                  }
                  _loc7_ = new BlueprintImageValueVO();
                  if(!(_loc14_ && Boolean(_loc3_)))
                  {
                     §§push(_loc6_.resourceConfig.id);
                     if(!(_loc14_ && Boolean(param1)))
                     {
                        §§push(§§pop());
                        if(!_loc14_)
                        {
                           _loc8_ = §§pop();
                           if(!_loc14_)
                           {
                              §§push(_loc6_.outputAmount);
                              if(!_loc14_)
                              {
                                 addr1103:
                                 §§push(§§pop());
                                 if(_loc15_)
                                 {
                                    _loc9_ = §§pop();
                                    §§push(_loc9_);
                                    if(_loc15_ || Boolean(_loc2_))
                                    {
                                       §§push(§§pop() < 0);
                                       if(!_loc14_)
                                       {
                                          §§push(§§pop());
                                          if(_loc15_ || Boolean(this))
                                          {
                                             if(!§§pop())
                                             {
                                                if(!(_loc14_ && Boolean(param1)))
                                                {
                                                   §§pop();
                                                   if(_loc15_)
                                                   {
                                                      §§push(_loc8_);
                                                      if(!_loc14_)
                                                      {
                                                         §§push(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_HAPPINESS_NEGATIVE]));
                                                         if(_loc14_ && Boolean(_loc2_))
                                                         {
                                                         }
                                                         addr928:
                                                         if(§§pop())
                                                         {
                                                            if(_loc15_)
                                                            {
                                                               _loc7_.valueColor = this._redColor;
                                                               if(_loc15_)
                                                               {
                                                                  §§push(_loc7_);
                                                                  §§push("- ");
                                                                  if(!(_loc14_ && Boolean(param1)))
                                                                  {
                                                                     §§push(§§pop() + _loc9_);
                                                                  }
                                                                  §§pop().textLabel = §§pop();
                                                                  if(_loc15_)
                                                                  {
                                                                     addr982:
                                                                     §§push(_loc8_);
                                                                     if(_loc14_)
                                                                     {
                                                                     }
                                                                  }
                                                                  addr1011:
                                                                  _loc3_.push(_loc7_);
                                                                  if(!_loc14_)
                                                                  {
                                                                     continue;
                                                                  }
                                                               }
                                                               addr1173:
                                                               _loc7_.visualName = "postit_icon_happymood";
                                                               if(!(_loc15_ || Boolean(param1)))
                                                               {
                                                                  continue;
                                                               }
                                                            }
                                                         }
                                                         else
                                                         {
                                                            _loc7_.valueColor = this._greenColor;
                                                            if(!(_loc14_ && Boolean(this)))
                                                            {
                                                               §§push(_loc7_);
                                                               §§push("+ ");
                                                               if(!(_loc14_ && Boolean(_loc3_)))
                                                               {
                                                                  §§push(§§pop() + _loc9_);
                                                               }
                                                               §§pop().textLabel = §§pop();
                                                               if(_loc15_ || Boolean(this))
                                                               {
                                                                  §§goto(addr982);
                                                               }
                                                               addr1157:
                                                               _loc7_.visualLibName = "gui_popups_paperPopup";
                                                               if(_loc15_)
                                                               {
                                                               }
                                                               §§goto(addr1173);
                                                            }
                                                         }
                                                         _loc7_.effectType = MainLayerProxy.MOOD;
                                                         if(_loc15_ || Boolean(param1))
                                                         {
                                                            §§goto(addr1173);
                                                         }
                                                      }
                                                   }
                                                   addr1074:
                                                   _loc7_.visualLibName = "gui_popups_paperPopup";
                                                   if(_loc15_)
                                                   {
                                                   }
                                                   addr1125:
                                                   _loc7_.visualName = "postit_icon_sadmood";
                                                   if(!(_loc15_ || Boolean(_loc2_)))
                                                   {
                                                      continue;
                                                   }
                                                   _loc5_.push(_loc7_);
                                                   if(_loc15_ || Boolean(this))
                                                   {
                                                      addr1146:
                                                      if(_loc8_ != Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_HAPPINESS_POSITIVE]))
                                                      {
                                                         continue;
                                                      }
                                                      if(_loc15_)
                                                      {
                                                      }
                                                      §§goto(addr1173);
                                                   }
                                                   §§goto(addr1157);
                                                }
                                             }
                                             §§push(§§pop());
                                             if(_loc15_)
                                             {
                                             }
                                             addr1037:
                                             if(!§§pop())
                                             {
                                                if(_loc15_ || Boolean(_loc2_))
                                                {
                                                   §§pop();
                                                   if(!(_loc14_ && Boolean(_loc2_)))
                                                   {
                                                      §§push(_loc8_);
                                                      if(_loc14_)
                                                      {
                                                      }
                                                   }
                                                   addr1084:
                                                   _loc4_.push(_loc7_);
                                                   if(_loc15_ || Boolean(_loc2_))
                                                   {
                                                      continue;
                                                   }
                                                   §§goto(addr1125);
                                                }
                                             }
                                             if(§§pop())
                                             {
                                                if(!_loc15_)
                                                {
                                                   continue;
                                                }
                                                _loc7_.effectType = MainLayerProxy.ENERGY;
                                                if(_loc14_)
                                                {
                                                   continue;
                                                }
                                                §§goto(addr1074);
                                             }
                                             else
                                             {
                                                §§push(_loc8_);
                                                if(_loc15_ || Boolean(_loc3_))
                                                {
                                                }
                                             }
                                             §§goto(addr1146);
                                          }
                                          if(!§§pop())
                                          {
                                             if(_loc15_ || Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr928);
                                       }
                                       §§pop();
                                       if(!_loc14_)
                                       {
                                          §§push(_loc8_);
                                          if(_loc15_ || Boolean(_loc3_))
                                          {
                                          }
                                       }
                                    }
                                    §§push(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_ENERGY_NEGATIVE]));
                                    if(_loc15_ || Boolean(param1))
                                    {
                                       §§goto(addr928);
                                    }
                                    addr1036:
                                    §§goto(addr1037);
                                    §§push(§§pop());
                                 }
                                 if(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_HAPPINESS_NEGATIVE]))
                                 {
                                    if(!_loc14_)
                                    {
                                       addr1114:
                                       _loc7_.visualLibName = "gui_popups_paperPopup";
                                       if(_loc15_)
                                       {
                                          _loc7_.effectType = MainLayerProxy.MOOD;
                                          if(_loc14_)
                                          {
                                          }
                                       }
                                       §§goto(addr1157);
                                    }
                                    §§goto(addr1074);
                                 }
                                 §§goto(addr1146);
                              }
                              if(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_POPULATION]))
                              {
                                 if(_loc15_ || Boolean(param1))
                                 {
                                    _loc7_.visualLibName = "gui_popups_paperPopup";
                                    if(_loc15_)
                                    {
                                       _loc7_.visualName = "postit_icon_population";
                                       if(!_loc15_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr1011);
                                    }
                                    else
                                    {
                                       §§goto(addr1114);
                                    }
                                 }
                                 §§goto(addr928);
                              }
                              else
                              {
                                 §§push(_loc8_);
                                 if(_loc14_ && Boolean(_loc2_))
                                 {
                                 }
                                 §§goto(addr1103);
                              }
                           }
                           _loc5_.push(_loc7_);
                           continue;
                        }
                        §§push(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_ENERGY_POSITIVE]));
                        if(_loc15_)
                        {
                           §§goto(addr1036);
                        }
                     }
                     §§goto(addr1037);
                     §§push(§§pop() == Number(this._gameConfigProxy.resourcesIds[ServerResConst.RESOURCE_ENERGY_NEGATIVE]));
                  }
                  _loc7_.visualName = "postit_icon_energy";
                  if(_loc15_)
                  {
                     §§goto(addr1084);
                  }
                  else
                  {
                     §§goto(addr1114);
                  }
               }
            }
            if(_loc15_ || Boolean(this))
            {
               §§push(this._verifiedBlueprintVo);
               if(_loc15_ || Boolean(this))
               {
                  §§pop().consequenceVOList.removeAll();
                  if(_loc15_ || Boolean(_loc3_))
                  {
                     §§push(this._verifiedBlueprintVo);
                  }
               }
               §§pop().consequenceVO.cleanAll();
            }
         }
         _loc11_ = _loc3_.concat(_loc4_,_loc5_);
         if(_loc15_)
         {
            _loc12_ = 0;
            if(!_loc14_)
            {
               for each(_loc10_ in _loc11_)
               {
                  if(_loc15_ || Boolean(_loc3_))
                  {
                     §§push(this._verifiedBlueprintVo);
                     if(!(_loc14_ && Boolean(_loc2_)))
                     {
                        §§pop().consequenceVO = _loc10_;
                        if(_loc14_)
                        {
                           continue;
                        }
                        §§push(this._verifiedBlueprintVo);
                     }
                     §§pop().consequenceVOList.addItem(this._verifiedBlueprintVo.consequenceVO.clone());
                  }
               }
            }
         }
      }
      
      public function subData_RefillDescription(param1:BlueprintVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(this._verifiedBlueprintVo);
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§pop().descriptionVo);
               if(!(_loc3_ && _loc3_))
               {
                  §§pop().cleanAll();
                  if(_loc2_)
                  {
                  }
                  §§goto(addr117);
               }
               §§goto(addr98);
            }
            addr83:
            §§push(§§pop().descriptionVo);
            if(!(_loc3_ && Boolean(param1)))
            {
               §§goto(addr98);
            }
            §§goto(addr106);
         }
         §§push(this._verifiedBlueprintVo);
         if(!_loc3_)
         {
            §§push(§§pop().descriptionVo);
            if(_loc2_)
            {
               §§push(LocaUtils);
               §§push("rcl.playfielditems.positdescription");
               §§push("rcl.playfielditems.positdescription.");
               if(!(_loc3_ && Boolean(this)))
               {
                  §§push(§§pop() + param1.configObj.localeId);
               }
               §§push(§§pop().getString(§§pop(),§§pop()));
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§pop().descriptionText = §§pop();
                  if(!_loc3_)
                  {
                     §§push(this._verifiedBlueprintVo);
                     if(_loc3_ && _loc2_)
                     {
                     }
                  }
               }
               §§goto(addr106);
            }
            addr98:
            if(§§pop().descriptionText == "")
            {
               if(_loc2_)
               {
                  addr106:
                  §§push(this._verifiedBlueprintVo.descriptionVo);
                  §§push(LocaUtils);
                  §§push("rcl.playfielditems.shortdescription");
                  §§push("rcl.playfielditems.shortdescription.");
                  if(_loc2_)
                  {
                     §§push(§§pop() + param1.configObj.localeId);
                  }
                  §§pop().descriptionText = §§pop().getString(§§pop(),§§pop());
               }
            }
            addr117:
            return;
         }
         §§goto(addr83);
      }
      
      public function subData_RefillSecuritygrade(param1:BlueprintVo) : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc3_:BlueprintSecuritygradeVO = null;
         var _loc4_:ConfigSecurityGradeDTO = null;
         var _loc5_:SecurityStatusVo = null;
         if(_loc9_ || Boolean(this))
         {
            §§push(this._verifiedBlueprintVo);
            if(_loc9_ || Boolean(_loc3_))
            {
               §§pop().securityVoList.removeAll();
               if(!_loc8_)
               {
                  §§push(this._verifiedBlueprintVo);
               }
            }
            §§pop().securityVo.cleanAll();
         }
         var _loc2_:Dictionary = new Dictionary();
         var _loc6_:int = 0;
         var _loc7_:* = param1.configObj.configSecurityGrades;
         loop0:
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(_loc9_ || Boolean(_loc3_))
            {
               if(!§§pop())
               {
                  if(_loc9_)
                  {
                     if(_loc9_ || Boolean(param1))
                     {
                        if(!_loc8_)
                        {
                           _loc6_ = 0;
                           if(_loc9_)
                           {
                              _loc7_ = _loc2_;
                              while(true)
                              {
                                 §§push(§§hasnext(_loc7_,_loc6_));
                                 break loop0;
                              }
                           }
                        }
                        §§goto(addr260);
                     }
                     §§goto(addr259);
                  }
                  §§goto(addr258);
               }
               else
               {
                  _loc4_ = §§nextvalue(_loc6_,_loc7_);
                  _loc5_ = new SecurityStatusVo(0,0,_loc4_.type,-1,_loc4_.orderId);
                  §§push(_loc5_);
                  §§push(_loc4_.rangeX * 2);
                  if(!(_loc8_ && Boolean(_loc2_)))
                  {
                     §§push(§§pop() + param1.configObj.sizeX);
                  }
                  §§pop().x = §§pop();
                  if(_loc9_)
                  {
                     §§push(_loc5_);
                     §§push(_loc4_.rangeY * 2);
                     if(_loc9_ || Boolean(_loc3_))
                     {
                        §§push(§§pop() + param1.configObj.sizeY);
                     }
                     §§pop().y = §§pop();
                     if(_loc8_ && Boolean(this))
                     {
                     }
                     addr132:
                     _loc3_ = new BlueprintSecuritygradeVO();
                     if(_loc9_)
                     {
                        _loc3_.departmentVisualSourceName = String(EmergencyLayerProxy.getGfxIdByDepartment(_loc4_.type));
                        if(!(_loc8_ && Boolean(this)))
                        {
                           _loc3_.departmentVisualLibName = "small_badges";
                           if(_loc9_ || Boolean(_loc3_))
                           {
                           }
                        }
                        _loc3_.departmentVisualSWFName = "gui_ui_emergencyDepartmentsIcons";
                        if(!_loc8_)
                        {
                           _loc2_[_loc4_.type] = _loc3_;
                        }
                     }
                     _loc3_ = _loc2_[_loc4_.type];
                     if(_loc9_)
                     {
                        _loc3_.gradeVoList.push(_loc5_);
                     }
                     continue;
                  }
                  if(_loc2_[_loc4_.type] == null)
                  {
                  }
                  §§goto(addr132);
               }
            }
            break;
         }
         while(true)
         {
            if(!§§pop())
            {
               addr258:
               addr259:
               addr260:
               return;
            }
            _loc3_ = §§nextvalue(_loc6_,_loc7_);
            if(_loc9_ || Boolean(this))
            {
               §§push(this._verifiedBlueprintVo);
               if(_loc9_)
               {
                  §§pop().securityVo = _loc3_;
                  if(_loc8_ && Boolean(this))
                  {
                     continue;
                  }
               }
               addr250:
               §§pop().securityVoList.addItem(this._verifiedBlueprintVo.securityVo.clone());
               continue;
            }
            §§goto(addr250);
            §§push(this._verifiedBlueprintVo);
         }
      }
      
      public function subData_RefillCost(param1:BlueprintVo) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(_loc3_ || _loc3_)
         {
            §§push(this._verifiedBlueprintVo);
            if(!_loc2_)
            {
               §§pop().costVOList.removeAll();
               if(!_loc2_)
               {
                  §§push(this._verifiedBlueprintVo);
                  if(_loc3_)
                  {
                  }
                  addr57:
                  §§push(§§pop().costVO);
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§push("gui_popups_paperPopup");
                     if(!_loc2_)
                     {
                        §§pop().visualLibName = §§pop();
                        if(_loc3_)
                        {
                        }
                        addr168:
                        this._verifiedBlueprintVo.costVOList.addItem(this._verifiedBlueprintVo.costVO.clone());
                     }
                     addr98:
                     §§pop().visualName = §§pop();
                     if(_loc3_ || _loc3_)
                     {
                        §§push(this._verifiedBlueprintVo);
                        if(!_loc2_)
                        {
                           addr110:
                           §§push(§§pop().costVO);
                           if(_loc3_ || Boolean(this))
                           {
                              addr118:
                              §§push("");
                              if(!_loc2_)
                              {
                                 addr121:
                                 §§pop().visualOKLibName = §§pop();
                                 if(_loc3_ || Boolean(this))
                                 {
                                    §§push(this._verifiedBlueprintVo);
                                    if(_loc2_ && Boolean(this))
                                    {
                                    }
                                 }
                                 §§goto(addr168);
                              }
                              addr140:
                              §§pop().visualOKName = §§pop();
                              if(_loc2_)
                              {
                              }
                           }
                           addr139:
                           §§goto(addr140);
                           §§push("");
                        }
                        §§goto(addr139);
                        §§push(§§pop().costVO);
                     }
                     §§push(this._verifiedBlueprintVo);
                     if(_loc3_ || _loc2_)
                     {
                        §§pop().bluePrintVO.userVC = this._playerResourceProxy.ingameCurrency;
                        if(_loc3_)
                        {
                           §§goto(addr168);
                        }
                     }
                     §§goto(addr168);
                  }
                  §§push("cc_icon_medium");
                  if(!(_loc2_ && Boolean(this)))
                  {
                     §§goto(addr98);
                  }
                  §§goto(addr121);
               }
               §§goto(addr174);
            }
            §§push(§§pop().costVO);
            if(!(_loc2_ && Boolean(this)))
            {
               §§pop().textLabel = LocaUtils.getThousendSeperatedNumber(param1.price);
               if(_loc3_)
               {
                  §§push(this._verifiedBlueprintVo);
                  if(_loc3_ || _loc3_)
                  {
                     §§goto(addr57);
                  }
                  §§goto(addr110);
               }
               addr174:
               return;
            }
            §§goto(addr118);
         }
         §§push(this._verifiedBlueprintVo);
         if(_loc3_ || Boolean(this))
         {
            §§push(§§pop().costVO);
            if(!_loc2_)
            {
               §§goto(addr57);
            }
            §§goto(addr118);
         }
         §§goto(addr168);
      }
      
      public function subData_refillResidents(param1:BlueprintVo) : void
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ResidentVo = null;
         var _loc3_:* = null;
         var _loc4_:* = null;
         if(_loc8_ || Boolean(_loc3_))
         {
            §§push(this._verifiedBlueprintVo);
            if(!_loc9_)
            {
               §§pop().residentVoList.removeAll();
               §§goto(addr48);
            }
            §§pop().residentVo.cleanAll();
            if(_loc8_)
            {
               addr48:
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  §§push(this._verifiedBlueprintVo);
               }
               if(param1.residents)
               {
                  if(!(_loc9_ && Boolean(_loc3_)))
                  {
                     addr58:
                     if(param1.residents.length > 1)
                     {
                        if(_loc8_ || Boolean(this))
                        {
                        }
                     }
                     addr74:
                     loop0:
                     for each(_loc2_ in param1.residents)
                     {
                        if(!_loc9_)
                        {
                           §§push("");
                           if(!(_loc9_ && Boolean(this)))
                           {
                              _loc3_ = §§pop();
                              if(_loc8_ || Boolean(_loc2_))
                              {
                                 §§push("");
                              }
                              loop1:
                              while(true)
                              {
                                 §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.residents",[_loc3_,_loc2_.buildingLevel]));
                                 if(_loc8_)
                                 {
                                    §§push(§§pop());
                                    if(!_loc9_)
                                    {
                                       loop2:
                                       while(true)
                                       {
                                          _loc4_ = §§pop();
                                          if(_loc8_ || Boolean(param1))
                                          {
                                             §§push(this._verifiedBlueprintVo);
                                             if(_loc8_)
                                             {
                                                §§push(§§pop().residentVo);
                                                if(_loc8_ || Boolean(_loc3_))
                                                {
                                                   §§push(_loc4_);
                                                   if(!_loc9_)
                                                   {
                                                      §§pop().toolTip = §§pop();
                                                      if(_loc9_ && Boolean(_loc3_))
                                                      {
                                                         loop3:
                                                         while(true)
                                                         {
                                                            §§push(this._verifiedBlueprintVo);
                                                            if(!_loc9_)
                                                            {
                                                               §§push(§§pop().residentVo);
                                                               if(_loc8_ || Boolean(this))
                                                               {
                                                                  §§push("resident_icon_richman");
                                                                  if(!(_loc9_ && Boolean(_loc3_)))
                                                                  {
                                                                     addr291:
                                                                     while(true)
                                                                     {
                                                                        §§pop().visualName = §§pop();
                                                                        if(_loc8_)
                                                                        {
                                                                           §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.richmen"));
                                                                           if(_loc8_ || Boolean(this))
                                                                           {
                                                                              §§push(§§pop());
                                                                              if(_loc8_ || Boolean(this))
                                                                              {
                                                                              }
                                                                           }
                                                                        }
                                                                        addr387:
                                                                        addr450:
                                                                        while(true)
                                                                        {
                                                                           §§push(this._verifiedBlueprintVo);
                                                                           if(_loc8_ || Boolean(_loc2_))
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 §§push(§§pop().residentVo);
                                                                                 if(!(_loc9_ && Boolean(this)))
                                                                                 {
                                                                                    addr404:
                                                                                    while(true)
                                                                                    {
                                                                                       §§push("resident_icon_prof");
                                                                                    }
                                                                                    addr404:
                                                                                 }
                                                                                 break;
                                                                              }
                                                                              addr451:
                                                                              §§push(_loc4_);
                                                                              addr396:
                                                                           }
                                                                           break;
                                                                        }
                                                                        §§goto(addr451);
                                                                     }
                                                                     addr291:
                                                                  }
                                                                  loop8:
                                                                  while(true)
                                                                  {
                                                                     §§pop().visualName = §§pop();
                                                                     if(!_loc9_)
                                                                     {
                                                                        §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.academics"));
                                                                        if(_loc8_)
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!_loc9_)
                                                                           {
                                                                              while(true)
                                                                              {
                                                                                 _loc3_ = §§pop();
                                                                                 if(_loc8_)
                                                                                 {
                                                                                 }
                                                                                 break;
                                                                              }
                                                                              addr417:
                                                                           }
                                                                        }
                                                                        break;
                                                                     }
                                                                     loop10:
                                                                     while(true)
                                                                     {
                                                                        §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.residents",[_loc3_,_loc2_.buildingLevel]));
                                                                        if(!(_loc9_ && Boolean(_loc3_)))
                                                                        {
                                                                           §§push(§§pop());
                                                                           if(!(_loc9_ && Boolean(_loc3_)))
                                                                           {
                                                                              break loop8;
                                                                           }
                                                                        }
                                                                        addr460:
                                                                        loop11:
                                                                        while(true)
                                                                        {
                                                                           var _loc7_:* = §§pop();
                                                                           if(!(_loc9_ && Boolean(param1)))
                                                                           {
                                                                              §§push(ServerResConst.RESOURCE_WORKERS);
                                                                              if(_loc8_ || Boolean(_loc2_))
                                                                              {
                                                                                 §§push(_loc7_);
                                                                                 if(_loc8_)
                                                                                 {
                                                                                    if(§§pop() === §§pop())
                                                                                    {
                                                                                       if(!(_loc9_ && Boolean(_loc3_)))
                                                                                       {
                                                                                          §§push(0);
                                                                                          if(_loc9_ && Boolean(this))
                                                                                          {
                                                                                             addr535:
                                                                                          }
                                                                                       }
                                                                                    }
                                                                                    else
                                                                                    {
                                                                                       §§push(ServerResConst.RESOURCE_RICHMEN);
                                                                                       if(_loc8_)
                                                                                       {
                                                                                       }
                                                                                       addr518:
                                                                                       if(§§pop() === _loc7_)
                                                                                       {
                                                                                          addr520:
                                                                                          §§push(2);
                                                                                          if(!(_loc9_ && Boolean(this)))
                                                                                          {
                                                                                             §§goto(addr535);
                                                                                          }
                                                                                       }
                                                                                       else
                                                                                       {
                                                                                          §§push(3);
                                                                                       }
                                                                                    }
                                                                                    addr540:
                                                                                    loop18:
                                                                                    switch(§§pop())
                                                                                    {
                                                                                       case 0:
                                                                                          §§push(this._verifiedBlueprintVo);
                                                                                          if(_loc9_)
                                                                                          {
                                                                                             addr245:
                                                                                             §§push(§§pop().residentVo);
                                                                                             if(_loc8_)
                                                                                             {
                                                                                             }
                                                                                             break loop10;
                                                                                          }
                                                                                          §§push(§§pop().residentVo);
                                                                                          if(_loc8_ || Boolean(_loc2_))
                                                                                          {
                                                                                             §§push("gui_popups_residentialPopupNEW");
                                                                                             if(!(_loc9_ && Boolean(_loc3_)))
                                                                                             {
                                                                                                §§pop().visualLibName = §§pop();
                                                                                                if(_loc8_ || Boolean(_loc2_))
                                                                                                {
                                                                                                   §§push(this._verifiedBlueprintVo);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      §§push(§§pop().residentVo);
                                                                                                      if(_loc9_)
                                                                                                      {
                                                                                                      }
                                                                                                   }
                                                                                                   break loop3;
                                                                                                }
                                                                                                while(true)
                                                                                                {
                                                                                                   §§push(this._verifiedBlueprintVo);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      §§push(§§pop().residentVo);
                                                                                                      if(!_loc8_)
                                                                                                      {
                                                                                                         break loop10;
                                                                                                      }
                                                                                                   }
                                                                                                   break loop3;
                                                                                                }
                                                                                                addr337:
                                                                                             }
                                                                                             else
                                                                                             {
                                                                                                while(true)
                                                                                                {
                                                                                                   §§pop().visualLibName = §§pop();
                                                                                                   if(_loc8_)
                                                                                                   {
                                                                                                   }
                                                                                                   break loop18;
                                                                                                }
                                                                                                addr384:
                                                                                             }
                                                                                             §§goto(addr387);
                                                                                          }
                                                                                          §§push("resident_icon_worker");
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             §§pop().visualName = §§pop();
                                                                                             if(_loc8_ || Boolean(this))
                                                                                             {
                                                                                                §§push(LocaUtils.getString("rcl.misc.resources","rcl.misc.resources.population.worker"));
                                                                                                if(!_loc9_)
                                                                                                {
                                                                                                   §§push(§§pop());
                                                                                                   if(!(_loc9_ && Boolean(_loc3_)))
                                                                                                   {
                                                                                                      _loc3_ = §§pop();
                                                                                                      if(_loc9_)
                                                                                                      {
                                                                                                         break loop11;
                                                                                                      }
                                                                                                      continue loop1;
                                                                                                   }
                                                                                                   continue loop2;
                                                                                                }
                                                                                             }
                                                                                             break loop11;
                                                                                          }
                                                                                          §§goto(addr291);
                                                                                       case 1:
                                                                                          §§push(this._playerResourceProxy);
                                                                                          if(_loc8_)
                                                                                          {
                                                                                             §§push(§§pop().richMenEnabled);
                                                                                             if(!(_loc9_ && Boolean(_loc2_)))
                                                                                             {
                                                                                                if(!§§pop())
                                                                                                {
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      break loop11;
                                                                                                   }
                                                                                                }
                                                                                                else
                                                                                                {
                                                                                                   §§push(this._verifiedBlueprintVo);
                                                                                                   if(!_loc9_)
                                                                                                   {
                                                                                                      §§goto(addr245);
                                                                                                   }
                                                                                                   §§goto(addr396);
                                                                                                }
                                                                                                addr455:
                                                                                                break;
                                                                                             }
                                                                                             §§goto(addr450);
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             addr359:
                                                                                             §§push(§§pop().academicsEnabled);
                                                                                          }
                                                                                          if(!§§pop())
                                                                                          {
                                                                                             if(!(_loc9_ && Boolean(_loc3_)))
                                                                                             {
                                                                                                continue loop0;
                                                                                             }
                                                                                          }
                                                                                          else
                                                                                          {
                                                                                             §§push(this._verifiedBlueprintVo);
                                                                                             if(_loc8_ || Boolean(this))
                                                                                             {
                                                                                             }
                                                                                          }
                                                                                          §§goto(addr450);
                                                                                       case 2:
                                                                                          §§goto(addr359);
                                                                                          §§push(this._playerResourceProxy);
                                                                                    }
                                                                                 }
                                                                                 addr509:
                                                                                 if(§§pop() === §§pop())
                                                                                 {
                                                                                    if(_loc9_)
                                                                                    {
                                                                                    }
                                                                                    §§goto(addr540);
                                                                                 }
                                                                                 else
                                                                                 {
                                                                                    §§goto(addr518);
                                                                                    §§push(ServerResConst.RESOURCE_ACADEMICS);
                                                                                 }
                                                                                 §§goto(addr520);
                                                                              }
                                                                              §§push(_loc7_);
                                                                              if(!(_loc9_ && Boolean(this)))
                                                                              {
                                                                                 §§goto(addr509);
                                                                              }
                                                                              §§goto(addr518);
                                                                           }
                                                                           §§push(1);
                                                                           if(_loc8_)
                                                                           {
                                                                           }
                                                                           §§goto(addr540);
                                                                        }
                                                                        continue loop0;
                                                                     }
                                                                     §§goto(addr404);
                                                                  }
                                                                  _loc4_ = §§pop();
                                                                  if(_loc9_)
                                                                  {
                                                                  }
                                                                  addr405:
                                                               }
                                                               §§push(_loc4_);
                                                               if(!_loc9_)
                                                               {
                                                                  §§pop().toolTip = §§pop();
                                                                  if(_loc9_ && Boolean(_loc2_))
                                                                  {
                                                                     continue loop0;
                                                                  }
                                                                  addr355:
                                                               }
                                                            }
                                                            break;
                                                         }
                                                         addr546:
                                                         §§pop().residentVoList.addItem(this._verifiedBlueprintVo.residentVo.clone());
                                                         continue loop0;
                                                         addr264:
                                                      }
                                                   }
                                                   §§pop().toolTip = §§pop();
                                                   if(!_loc9_)
                                                   {
                                                      §§goto(addr455);
                                                   }
                                                }
                                                while(true)
                                                {
                                                   §§push("gui_popups_residentialPopupNEW");
                                                   if(_loc8_ || Boolean(param1))
                                                   {
                                                      §§pop().visualLibName = §§pop();
                                                      if(!(_loc9_ && Boolean(this)))
                                                      {
                                                         §§goto(addr264);
                                                      }
                                                   }
                                                   §§goto(addr291);
                                                }
                                             }
                                             while(true)
                                             {
                                                §§push(§§pop().residentVo);
                                                if(!_loc9_)
                                                {
                                                   §§push("gui_popups_residentialPopupNEW");
                                                   if(!_loc9_)
                                                   {
                                                      §§goto(addr384);
                                                   }
                                                   §§goto(addr405);
                                                }
                                                §§goto(addr404);
                                             }
                                          }
                                          §§goto(addr546);
                                       }
                                    }
                                    while(true)
                                    {
                                       §§push(§§pop());
                                       if(_loc8_)
                                       {
                                          _loc4_ = §§pop();
                                          if(!(_loc9_ && Boolean(this)))
                                          {
                                             §§goto(addr337);
                                          }
                                          break;
                                       }
                                       §§goto(addr460);
                                    }
                                    §§goto(addr455);
                                    addr326:
                                 }
                                 while(true)
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc8_)
                                    {
                                       §§push(LocaUtils.getString("rcl.tooltips.architecturalBook","rcl.tooltips.architecturalBook.detail.residents",[_loc3_,_loc2_.buildingLevel]));
                                       if(_loc8_)
                                       {
                                          §§goto(addr326);
                                       }
                                       §§goto(addr417);
                                    }
                                 }
                              }
                           }
                           _loc4_ = §§pop();
                           if(!(_loc9_ && Boolean(_loc2_)))
                           {
                              §§goto(addr460);
                              §§push(_loc2_.type);
                           }
                           §§goto(addr355);
                        }
                        §§push(this._verifiedBlueprintVo);
                        if(_loc8_)
                        {
                           §§goto(addr450);
                        }
                        §§goto(addr546);
                     }
                  }
               }
               return;
            }
            §§goto(addr58);
         }
         param1.residents.sort(sortResidents);
         §§goto(addr74);
      }
      
      public function subData_RealCurrencyAmount() : void
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            this._verifiedBlueprintVo.currentRealCurrencyAmount = this._playerResourceProxy.realCurrency;
         }
      }
      
      public function get verifiedBlueprintVo() : VerifiedBlueprintVo
      {
         return this._verifiedBlueprintVo;
      }
      
      public function get viewedArchitectureCategory() : String
      {
         return this._viewedArchitectureCategory;
      }
      
      public function set viewedArchitectureCategory(param1:String) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            this._viewedArchitectureCategory = param1;
         }
      }
      
      public function getCategoryByConfigId(param1:Number) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         var _loc2_:ConfigPlayfieldItemDTO = this._gameConfigProxy.config.items[param1];
         if(_loc4_)
         {
            if(_loc2_)
            {
               if(!_loc3_)
               {
                  if(_loc2_.tags.indexOf(ServerTagConstants.SPECIAL) != -1)
                  {
                     if(_loc4_ || Boolean(param1))
                     {
                        §§push(BlueprintGroupConstants.BLUEPRINT_SPECIAL);
                        if(_loc4_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr189);
                  }
                  if(_loc2_.tags.indexOf(ServerTagConstants.GROUND) != -1)
                  {
                     if(_loc4_ || Boolean(this))
                     {
                        §§push(BlueprintGroupConstants.BLUEPRINT_GROUNDS);
                        if(!_loc3_)
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr170);
                  }
                  else
                  {
                     if(_loc2_.tags.indexOf(ServerTagConstants.DECORATION) != -1)
                     {
                        if(_loc4_ || Boolean(_loc2_))
                        {
                        }
                     }
                     else if(_loc2_.tags.indexOf(ServerTagConstants.POWERPLANT) != -1)
                     {
                        if(!_loc3_)
                        {
                           §§push(BlueprintGroupConstants.BLUEPRINT_POWERPLANT);
                           if(_loc4_)
                           {
                              return §§pop();
                           }
                        }
                        §§goto(addr189);
                     }
                     addr187:
                     addr189:
                     return §§pop();
                     §§push(BlueprintGroupConstants.BLUEPRINT_RESIDENTIAL);
                  }
                  if(_loc2_.tags.indexOf(ServerTagConstants.SHOP) != -1)
                  {
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
                  else
                  {
                     if(_loc2_.tags.indexOf(ServerTagConstants.PRODUCTION) != -1)
                     {
                        if(_loc4_ || _loc3_)
                        {
                           §§push(BlueprintGroupConstants.BLUEPRINT_PRODUCTION);
                           if(_loc4_ || Boolean(_loc2_))
                           {
                              §§goto(addr170);
                           }
                        }
                        §§goto(addr189);
                     }
                     else if(_loc2_.tags.indexOf(ServerTagConstants.RESIDENTIAL) != -1)
                     {
                        if(_loc3_ && Boolean(this))
                        {
                        }
                     }
                     §§goto(addr187);
                  }
               }
               §§push(BlueprintGroupConstants.BLUEPRINT_DECORATION);
               if(_loc4_ || Boolean(_loc2_))
               {
                  return §§pop();
               }
               §§goto(addr170);
            }
            return "";
         }
         §§push(BlueprintGroupConstants.BLUEPRINT_SHOP);
         if(_loc4_)
         {
            return §§pop();
         }
         addr170:
         return §§pop();
      }
      
      public function getItemIndexByCatAndConfigId(param1:String, param2:Number) : int
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:IBlueprintVo = null;
         var _loc3_:ArrayCollection = this.getBlueprintsByGroup(param1);
         if(!(_loc8_ && Boolean(this)))
         {
            §§push(Boolean(_loc3_));
            if(!_loc8_)
            {
               if(§§pop())
               {
                  if(!(_loc8_ && Boolean(param1)))
                  {
                     §§pop();
                     if(_loc8_)
                     {
                     }
                     §§goto(addr55);
                  }
               }
            }
            §§goto(addr54);
         }
         addr54:
         if(§§pop())
         {
            §§goto(addr55);
         }
         addr55:
         for each(_loc4_ in _loc3_.source)
         {
            if(_loc4_)
            {
               if(!(_loc8_ && Boolean(param2)))
               {
                  if(_loc4_.configObj.id == param2)
                  {
                     if(!(_loc8_ && Boolean(param2)))
                     {
                        return _loc3_.source.indexOf(_loc4_);
                     }
                  }
               }
            }
         }
         Boolean(_loc3_.length);
         return -1;
      }
   }
}

