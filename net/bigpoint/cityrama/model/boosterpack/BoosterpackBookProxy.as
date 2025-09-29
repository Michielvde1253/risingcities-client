package net.bigpoint.cityrama.model.boosterpack
{
   import flash.utils.Dictionary;
   import mx.resources.ResourceManager;
   import net.bigpoint.cityrama.constants.ApplicationNotificationConstants;
   import net.bigpoint.cityrama.constants.ServerAssistTypeConstants;
   import net.bigpoint.cityrama.constants.ServerOutputConstants;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.architecturalBook.ArchitecturalBookProxy;
   import net.bigpoint.cityrama.model.boosterpack.vo.BoosterpackVo;
   import net.bigpoint.cityrama.model.common.vo.RewardItemComponentVo;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.good.vo.GoodObjectVo;
   import net.bigpoint.cityrama.model.improvement.ImprovementLayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerGoodsStockProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigBoosterDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigRewardDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class BoosterpackBookProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "BoosterpackBookProxy";
      
      public static const STANDARD_BOOSTER:String = "STANDARD";
      
      var _loc1_:Boolean = true;
      var _loc2_:Boolean = false;
      if(!_loc2_)
      {
         NAME = "BoosterpackBookProxy";
         if(_loc1_)
         {
         }
         §§goto(addr37);
      }
      
      public static const ALL:String = "ALL";
      
      if(!_loc2_)
      {
         STANDARD_BOOSTER = "STANDARD";
         if(!_loc2_)
         {
            §§goto(addr37);
         }
      }
      addr37:
      
      public static const SUBLEVEL_BOOSTER:String = "SUBLEVEL";
      
      private var _boosterpackCollections:Dictionary;
      
      private var _boosterpackTypes:Vector.<String>;
      
      private var _boughtBoosterpackVo:BoosterpackVo;
      
      private var _rewardDTOs:Vector.<ConfigRewardDTO>;
      
      private var _cP:GameConfigProxy;
      
      private var _gSP:PlayerGoodsStockProxy;
      
      private var _pRP:PlayerResourceProxy;
      
      public function BoosterpackBookProxy(param1:String = null, param2:Object = null)
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_ || Boolean(param1))
         {
            this._boosterpackTypes = new Vector.<String>();
            if(_loc3_)
            {
            }
            §§goto(addr80);
         }
         this._boosterpackTypes.push(ALL);
         if(!(_loc3_ && Boolean(param1)))
         {
            this._boosterpackTypes.push(STANDARD_BOOSTER);
            if(_loc3_ && _loc3_)
            {
            }
            §§goto(addr80);
         }
         this._boosterpackTypes.push(SUBLEVEL_BOOSTER);
         if(_loc4_ || Boolean(param1))
         {
            super(param1,param2);
         }
         addr80:
      }
      
      public function setRewardData(param1:Vector.<ConfigRewardDTO>) : void
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigRewardDTO = null;
         if(!_loc5_)
         {
            this._rewardDTOs = new Vector.<ConfigRewardDTO>();
         }
         for each(_loc2_ in param1)
         {
            if(_loc6_ || Boolean(_loc2_))
            {
               this._rewardDTOs.push(_loc2_);
            }
         }
         if(!_loc5_)
         {
            facade.sendNotification(ApplicationNotificationConstants.BOOSTERPACKBOOK_UPDATE_REWARD);
         }
      }
      
      public function getRewardData() : Vector.<RewardItemComponentVo>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:Object = null;
         var _loc3_:ConfigRewardDTO = null;
         var _loc4_:BriskDynaVo = null;
         var _loc1_:Vector.<RewardItemComponentVo> = new Vector.<RewardItemComponentVo>();
         for each(_loc3_ in this._rewardDTOs)
         {
            _loc2_ = new Object();
            if(!_loc8_)
            {
               _loc2_.factor = _loc3_.doubled ? 2 : 1;
               if(_loc9_)
               {
                  §§push(_loc3_.resourceConfig);
                  if(!(_loc8_ && Boolean(_loc3_)))
                  {
                     if(§§pop() != null)
                     {
                        if(!(_loc8_ && Boolean(_loc2_)))
                        {
                           _loc2_.type = RewardItemComponentVo.TYPE_RESOURCE;
                           if(!_loc8_)
                           {
                              _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                              if(_loc9_ || Boolean(this))
                              {
                                 _loc2_.useNew = false;
                                 if(_loc9_)
                                 {
                                    _loc2_.cid = _loc3_.resourceConfig.id;
                                    addr115:
                                    if(_loc9_)
                                    {
                                       §§push(_loc3_.resourceConfig);
                                    }
                                    _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.realcurrency"));
                                    if(_loc9_)
                                    {
                                       _loc2_.itemIcon = "rc_icon_medium";
                                       if(_loc8_)
                                       {
                                       }
                                       addr1016:
                                       if(_loc2_)
                                       {
                                          if(!(_loc8_ && Boolean(_loc1_)))
                                          {
                                             addr1025:
                                             _loc1_.push(new RewardItemComponentVo(_loc2_));
                                          }
                                       }
                                       continue;
                                       addr1005:
                                    }
                                    addr385:
                                    _loc2_.itemIconLib = "gui_resources_icons";
                                    if(_loc9_)
                                    {
                                       _loc2_.price = _loc3_.outputAmount;
                                       if(!(_loc8_ && Boolean(_loc3_)))
                                       {
                                          §§push(_loc3_.doubled);
                                          if(_loc9_)
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc9_ || Boolean(_loc1_))
                                                {
                                                   _loc2_.price = _loc3_.outputAmount / 2;
                                                   if(!(_loc9_ || Boolean(_loc2_)))
                                                   {
                                                      addr467:
                                                      _loc2_.type = RewardItemComponentVo.TYPE_EVENT_GOOD;
                                                      if(!(_loc8_ && Boolean(_loc3_)))
                                                      {
                                                         _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.goods.goodname"),String("rcl.goods.goodname." + _loc3_.goodConfig.localeId));
                                                         addr505:
                                                         if(_loc9_ || Boolean(_loc2_))
                                                         {
                                                         }
                                                         §§goto(addr1025);
                                                      }
                                                      _loc2_.cid = _loc3_.assistConfig.id;
                                                      if(!_loc8_)
                                                      {
                                                         addr921:
                                                         _loc2_.type = RewardItemComponentVo.TYPE_ASSIST;
                                                         if(_loc9_ || Boolean(_loc2_))
                                                         {
                                                            addr932:
                                                            _loc2_.tooltip = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name");
                                                            if(!_loc8_)
                                                            {
                                                               addr940:
                                                               _loc2_.itemIconLib = "gui_popups_rentCollector";
                                                               if(!(_loc8_ && Boolean(_loc3_)))
                                                               {
                                                                  addr950:
                                                                  _loc2_.itemIcon = "rentCollector_small_" + _loc3_.assistConfig.gfxId;
                                                                  if(_loc9_)
                                                                  {
                                                                  }
                                                                  addr965:
                                                                  _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                                  if(_loc9_ || Boolean(_loc3_))
                                                                  {
                                                                     addr976:
                                                                     _loc2_.useNew = false;
                                                                     if(_loc8_ && Boolean(_loc1_))
                                                                     {
                                                                     }
                                                                  }
                                                               }
                                                               addr997:
                                                               _loc2_.price = _loc3_.outputAmount / 2;
                                                               if(_loc9_)
                                                               {
                                                               }
                                                            }
                                                         }
                                                         §§goto(addr1025);
                                                      }
                                                      §§goto(addr1005);
                                                   }
                                                   §§goto(addr1016);
                                                }
                                             }
                                          }
                                          else
                                          {
                                             addr464:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                   §§goto(addr467);
                                                }
                                                addr759:
                                                §§push(_loc3_.doubled);
                                                if(_loc8_)
                                                {
                                                }
                                                addr994:
                                                if(§§pop())
                                                {
                                                   if(_loc8_)
                                                   {
                                                      continue;
                                                   }
                                                   §§goto(addr997);
                                                }
                                                §§goto(addr1016);
                                             }
                                             else
                                             {
                                                addr481:
                                                §§push(_loc3_.goodConfig.isSpecialGood);
                                                if(_loc9_ || Boolean(_loc3_))
                                                {
                                                   if(§§pop())
                                                   {
                                                      if(_loc8_)
                                                      {
                                                         addr660:
                                                         _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.playfielditems.name"),String("rcl.playfielditems.name." + _loc3_.configPlayfieldItem.localeId));
                                                         if(!(_loc9_ || Boolean(_loc2_)))
                                                         {
                                                            continue;
                                                         }
                                                      }
                                                      addr682:
                                                      §§push(_loc3_.configPlayfieldItem.isPremium);
                                                      if(!_loc8_)
                                                      {
                                                         addr687:
                                                         if(§§pop())
                                                         {
                                                            if(_loc9_ || Boolean(this))
                                                            {
                                                               _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_CONSTRUCTED;
                                                               if(!_loc8_)
                                                               {
                                                                  addr713:
                                                                  _loc2_.itemIconLib = ArchitecturalBookProxy.getItemIconLibByConfigPlayfieldItemDTO(_loc3_.configPlayfieldItem);
                                                                  if(!(_loc8_ && Boolean(_loc1_)))
                                                                  {
                                                                     addr726:
                                                                     _loc2_.itemIcon = "FieldItem_" + _loc3_.configPlayfieldItem.gfxId + "_small";
                                                                     if(!_loc9_)
                                                                     {
                                                                        addr901:
                                                                        if(_loc3_.assistConfig.type == ServerAssistTypeConstants.HARVEST_HELPER_RESIDENTIAL)
                                                                        {
                                                                           if(_loc9_ || Boolean(_loc1_))
                                                                           {
                                                                           }
                                                                           §§goto(addr965);
                                                                        }
                                                                        else
                                                                        {
                                                                           _loc2_ = null;
                                                                        }
                                                                     }
                                                                     §§goto(addr1016);
                                                                  }
                                                               }
                                                               addr817:
                                                               _loc4_ = ImprovementLayerProxy.improvementGfx(_loc3_.improvementConfig);
                                                               if(_loc9_ || Boolean(_loc3_))
                                                               {
                                                                  _loc2_.itemIconLib = _loc4_.dynaLibName;
                                                                  if(_loc9_)
                                                                  {
                                                                     _loc2_.itemIcon = _loc4_.dynaBmpName;
                                                                     if(_loc9_)
                                                                     {
                                                                        _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                                                                        if(_loc8_)
                                                                        {
                                                                        }
                                                                        addr876:
                                                                        _loc2_.price = _loc3_.outputAmount;
                                                                        if(_loc9_)
                                                                        {
                                                                           if(_loc3_.doubled)
                                                                           {
                                                                              if(!_loc8_)
                                                                              {
                                                                                 addr887:
                                                                                 _loc2_.price = _loc3_.outputAmount / 2;
                                                                              }
                                                                           }
                                                                        }
                                                                     }
                                                                  }
                                                                  §§goto(addr1016);
                                                               }
                                                               _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                                                               if(_loc9_ || Boolean(_loc3_))
                                                               {
                                                                  _loc2_.useNew = false;
                                                                  if(!_loc8_)
                                                                  {
                                                                     _loc2_.quality = _loc3_.improvementConfig.quality;
                                                                     if(_loc9_ || Boolean(this))
                                                                     {
                                                                     }
                                                                     §§goto(addr887);
                                                                  }
                                                               }
                                                               §§goto(addr876);
                                                            }
                                                            §§goto(addr467);
                                                         }
                                                         else
                                                         {
                                                            _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_PERMISSSON;
                                                            if(_loc9_ || Boolean(_loc3_))
                                                            {
                                                               §§goto(addr713);
                                                            }
                                                         }
                                                         addr992:
                                                         §§goto(addr994);
                                                         §§push(_loc3_.doubled);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      _loc2_.type = RewardItemComponentVo.TYPE_NORMAL_GOOD;
                                                      if(!_loc8_)
                                                      {
                                                         §§goto(addr505);
                                                      }
                                                   }
                                                   _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                                                   if(_loc9_)
                                                   {
                                                      addr743:
                                                      _loc2_.useNew = false;
                                                      if(!(_loc9_ || Boolean(this)))
                                                      {
                                                         continue;
                                                      }
                                                      _loc2_.price = _loc3_.outputAmount;
                                                      if(!_loc8_)
                                                      {
                                                         §§goto(addr759);
                                                      }
                                                      §§goto(addr932);
                                                   }
                                                   else
                                                   {
                                                      addr809:
                                                      _loc2_.tooltip = ImprovementLayerProxy.improvementName(_loc3_.improvementConfig);
                                                      if(_loc9_)
                                                      {
                                                         §§goto(addr817);
                                                      }
                                                      §§goto(addr1016);
                                                   }
                                                }
                                             }
                                          }
                                          addr763:
                                          if(§§pop())
                                          {
                                             if(_loc9_ || Boolean(this))
                                             {
                                                addr771:
                                                _loc2_.price = _loc3_.outputAmount / 2;
                                                if(!(_loc9_ || Boolean(_loc3_)))
                                                {
                                                   §§goto(addr976);
                                                }
                                                §§goto(addr1016);
                                             }
                                             else
                                             {
                                                §§goto(addr921);
                                             }
                                          }
                                          §§goto(addr1016);
                                       }
                                       _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                                       if(_loc8_)
                                       {
                                          continue;
                                       }
                                       §§goto(addr965);
                                    }
                                    _loc2_.itemIconLib = "gui_resources_icons";
                                    if(_loc8_ && Boolean(_loc2_))
                                    {
                                       §§goto(addr682);
                                    }
                                    §§goto(addr763);
                                 }
                                 _loc2_.type = RewardItemComponentVo.TYPE_SPECIAL_GOOD;
                                 if(!_loc8_)
                                 {
                                    §§goto(addr505);
                                 }
                                 §§goto(addr976);
                              }
                              §§goto(addr1016);
                           }
                           addr986:
                           _loc2_.price = _loc3_.outputAmount;
                           if(!_loc9_)
                           {
                              continue;
                           }
                           §§goto(addr992);
                        }
                        addr195:
                        §§goto(addr385);
                     }
                     else
                     {
                        §§push(_loc3_.goodConfig);
                        if(_loc9_ || Boolean(_loc2_))
                        {
                           if(§§pop() != null)
                           {
                              if(_loc9_)
                              {
                                 _loc2_.cid = _loc3_.goodConfig.id;
                                 if(_loc9_ || Boolean(_loc2_))
                                 {
                                    addr452:
                                    §§push(_loc3_.goodConfig);
                                    if(_loc9_ || Boolean(this))
                                    {
                                    }
                                    §§goto(addr481);
                                 }
                                 §§goto(addr940);
                              }
                              addr560:
                              _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_GOOD;
                              if(!_loc8_)
                              {
                                 addr566:
                                 _loc2_.size = RewardItemComponentVo.SIZE_SMALL;
                                 if(_loc9_)
                                 {
                                    _loc2_.useNew = false;
                                    if(_loc9_)
                                    {
                                       _loc2_.price = _loc3_.outputAmount;
                                       if(_loc9_)
                                       {
                                          §§push(_loc3_.doubled);
                                          if(!(_loc8_ && Boolean(_loc3_)))
                                          {
                                             addr592:
                                             if(§§pop())
                                             {
                                                if(_loc9_)
                                                {
                                                }
                                                §§goto(addr992);
                                             }
                                             addr608:
                                          }
                                          §§goto(addr759);
                                       }
                                       else
                                       {
                                          §§goto(addr726);
                                       }
                                    }
                                    §§goto(addr986);
                                 }
                                 _loc2_.price = _loc3_.outputAmount / 2;
                                 if(_loc9_ || Boolean(this))
                                 {
                                    §§goto(addr608);
                                 }
                                 else
                                 {
                                    §§goto(addr992);
                                 }
                              }
                              §§goto(addr809);
                           }
                           else
                           {
                              §§push(_loc3_.configPlayfieldItem);
                              if(_loc9_ || Boolean(this))
                              {
                                 if(§§pop())
                                 {
                                    if(_loc9_)
                                    {
                                       addr621:
                                       _loc2_.cid = _loc3_.configPlayfieldItem.id;
                                       if(_loc9_ || Boolean(this))
                                       {
                                          _loc2_.type = RewardItemComponentVo.TYPE_NORMAL_PERMISSION;
                                          if(_loc9_)
                                          {
                                             §§push(_loc3_.configPlayfieldItem);
                                             if(_loc9_)
                                             {
                                             }
                                             §§goto(addr682);
                                          }
                                          §§goto(addr976);
                                       }
                                       §§goto(addr992);
                                    }
                                    §§goto(addr986);
                                 }
                                 else
                                 {
                                    if(_loc3_.improvementConfig != null)
                                    {
                                       if(_loc9_ || Boolean(this))
                                       {
                                          _loc2_.cid = _loc3_.improvementConfig.id;
                                          if(!_loc8_)
                                          {
                                             _loc2_.type = RewardItemComponentVo.TYPE_IMPROVEMENT;
                                             if(!_loc9_)
                                             {
                                                §§goto(addr467);
                                             }
                                          }
                                          §§goto(addr1016);
                                       }
                                       §§goto(addr809);
                                    }
                                    else
                                    {
                                       §§push(_loc3_.assistConfig);
                                       if(!_loc8_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                §§goto(addr901);
                                             }
                                             §§goto(addr921);
                                          }
                                       }
                                    }
                                    §§goto(addr1016);
                                 }
                              }
                              §§push(§§pop().specialHighlighting);
                              if(!(_loc8_ && Boolean(this)))
                              {
                                 if(§§pop())
                                 {
                                    if(!_loc8_)
                                    {
                                       _loc2_.type = RewardItemComponentVo.TYPE_SPECIAL_PERMISSION;
                                       if(_loc9_)
                                       {
                                       }
                                       §§goto(addr940);
                                    }
                                    §§goto(addr1025);
                                 }
                                 §§goto(addr660);
                              }
                           }
                           §§goto(addr687);
                        }
                     }
                     §§push(§§pop().isEventGood);
                     if(_loc9_)
                     {
                        §§goto(addr464);
                     }
                     §§goto(addr592);
                  }
                  §§push(§§pop().type);
                  if(_loc9_)
                  {
                     var _loc7_:* = §§pop();
                     if(!_loc8_)
                     {
                        §§push(ServerResConst.RESOURCE_REALCURRENCY);
                        if(!_loc8_)
                        {
                           §§push(_loc7_);
                           if(!(_loc8_ && Boolean(_loc3_)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc9_)
                                 {
                                    §§push(0);
                                    if(_loc8_)
                                    {
                                       addr315:
                                    }
                                 }
                                 addr381:
                                 switch(§§pop())
                                 {
                                    case 0:
                                       _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_RC;
                                       if(!_loc8_)
                                       {
                                          §§goto(addr115);
                                       }
                                       else
                                       {
                                          addr190:
                                          _loc2_.itemIcon = "xp_icon_medium";
                                          if(_loc8_)
                                          {
                                             §§goto(addr452);
                                          }
                                          §§goto(addr481);
                                       }
                                    case 1:
                                       _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_VC;
                                       if(_loc9_ || Boolean(_loc1_))
                                       {
                                          _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.virtualcurrency"));
                                          if(_loc8_)
                                          {
                                             continue;
                                          }
                                          _loc2_.itemIcon = "vc_icon_medium";
                                          if(_loc9_ || Boolean(_loc1_))
                                          {
                                             §§goto(addr115);
                                          }
                                          §§goto(addr759);
                                       }
                                       §§goto(addr809);
                                    case 2:
                                       _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_XP;
                                       if(_loc9_)
                                       {
                                          _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.experience"));
                                          if(!_loc8_)
                                          {
                                             §§goto(addr190);
                                          }
                                          §§goto(addr743);
                                       }
                                       §§goto(addr950);
                                    case 3:
                                       _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_PP;
                                       if(_loc9_)
                                       {
                                          _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.productionpoints"));
                                          if(_loc9_ || Boolean(_loc2_))
                                          {
                                             _loc2_.itemIcon = "pp_icon_medium";
                                             if(!_loc8_)
                                             {
                                                §§goto(addr115);
                                             }
                                             else
                                             {
                                                §§goto(addr621);
                                             }
                                          }
                                          §§goto(addr771);
                                       }
                                       else
                                       {
                                          §§goto(addr452);
                                       }
                                    case 4:
                                       _loc2_.priceIcon = RewardItemComponentVo.PRICE_ICON_EP;
                                       if(!(_loc8_ && Boolean(_loc1_)))
                                       {
                                          _loc2_.tooltip = ResourceManager.getInstance().getString(String("rcl.misc.resources"),String("rcl.misc.resources.educationpoints"));
                                          if(_loc9_)
                                          {
                                             _loc2_.itemIcon = "ep_icon_medium";
                                             if(_loc9_ || Boolean(this))
                                             {
                                                §§goto(addr115);
                                             }
                                             §§goto(addr950);
                                          }
                                          §§goto(addr566);
                                       }
                                       §§goto(addr713);
                                    default:
                                       §§goto(addr115);
                                 }
                                 §§goto(addr1025);
                              }
                              else
                              {
                                 §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                 if(_loc9_ || Boolean(_loc1_))
                                 {
                                    §§push(_loc7_);
                                    if(!(_loc8_ && Boolean(_loc2_)))
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc9_)
                                          {
                                             §§push(1);
                                             if(_loc9_)
                                             {
                                                §§goto(addr315);
                                             }
                                          }
                                          addr376:
                                       }
                                       else
                                       {
                                          §§push(ServerResConst.RESOURCE_EXPERIENCE);
                                          if(_loc9_ || Boolean(_loc2_))
                                          {
                                          }
                                          addr372:
                                          if(§§pop() !== _loc7_)
                                          {
                                             §§push(5);
                                          }
                                       }
                                       §§goto(addr381);
                                    }
                                 }
                              }
                              addr373:
                              §§push(4);
                              if(!_loc8_)
                              {
                                 §§goto(addr376);
                              }
                              §§goto(addr381);
                           }
                           addr328:
                           if(§§pop() === §§pop())
                           {
                              if(_loc9_)
                              {
                                 §§push(2);
                                 if(_loc9_)
                                 {
                                 }
                              }
                              §§goto(addr381);
                           }
                           else
                           {
                              §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                              if(_loc9_ || Boolean(_loc2_))
                              {
                                 §§push(_loc7_);
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc9_ || Boolean(_loc3_))
                                       {
                                       }
                                       §§goto(addr381);
                                    }
                                    else
                                    {
                                       §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                    }
                                 }
                              }
                              §§goto(addr372);
                           }
                        }
                        §§push(_loc7_);
                        if(!_loc8_)
                        {
                           §§goto(addr328);
                        }
                        §§goto(addr372);
                     }
                     §§push(3);
                     if(_loc8_ && Boolean(_loc2_))
                     {
                        §§goto(addr376);
                     }
                     §§goto(addr381);
                  }
                  §§goto(addr901);
               }
               _loc2_.itemIcon = "ressource_" + _loc3_.goodConfig.gfxId + "_medium";
               if(_loc9_ || Boolean(this))
               {
                  §§goto(addr560);
               }
               §§goto(addr763);
            }
            §§goto(addr115);
         }
         return _loc1_.sort(this.sortNumericField);
      }
      
      private function sortNumericField(param1:RewardItemComponentVo, param2:RewardItemComponentVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.sortint);
            if(_loc3_)
            {
               addr57:
               §§push(param2.sortint);
               if(_loc3_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!(_loc4_ && Boolean(param1)))
                     {
                        §§push(1);
                        if(_loc3_)
                        {
                           return §§pop();
                        }
                     }
                  }
                  addr74:
                  §§push(0);
               }
               if(§§pop() > §§pop())
               {
                  if(!(_loc4_ && _loc3_))
                  {
                     §§push(-1);
                     if(_loc3_ || Boolean(param2))
                     {
                        §§goto(addr73);
                     }
                  }
               }
               §§goto(addr74);
            }
            return §§pop();
         }
         §§push(param1.sortint);
         if(_loc3_)
         {
            §§goto(addr57);
            §§push(param2.sortint);
         }
         addr73:
         return §§pop();
      }
      
      public function getBoosterpackVos(param1:String = "STANDARD") : Vector.<BoosterpackVo>
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            §§push(this._boosterpackCollections == null);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               §§goto(addr41);
            }
            §§pop();
            if(_loc2_)
            {
               addr41:
               if(§§pop())
               {
                  if(!(_loc3_ && _loc2_))
                  {
                     this.initBoosterpackVos();
                     if(_loc3_ && _loc3_)
                     {
                     }
                  }
               }
               else
               {
                  this.updateBoosterpackVos();
               }
               return this._boosterpackCollections[param1];
               §§push(this._boosterpackCollections[param1] == null);
            }
         }
         §§goto(addr41);
      }
      
      public function getNextBoosterpackSlotId(param1:int, param2:String = "STANDARD") : int
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         if(_loc4_)
         {
            §§push(this._boosterpackCollections[param2] == null);
            if(_loc4_)
            {
               if(!§§pop())
               {
                  if(_loc4_)
                  {
                  }
               }
               addr70:
               if(§§pop())
               {
                  if(!(_loc3_ && Boolean(this)))
                  {
                     §§push(0);
                     if(!(_loc3_ && Boolean(param2)))
                     {
                        return §§pop();
                     }
                  }
                  addr90:
                  return §§pop() + 1;
                  addr88:
               }
               addr87:
               §§goto(addr88);
               §§push(param1);
            }
            §§pop();
            if(_loc4_ || _loc3_)
            {
            }
            §§goto(addr87);
         }
         §§push(param1);
         if(_loc4_ || Boolean(param1))
         {
            §§push(1);
            if(!_loc3_)
            {
               §§push(§§pop() + §§pop());
               if(!_loc3_)
               {
                  §§goto(addr70);
                  §§push(§§pop() >= this._boosterpackCollections[param2].length);
               }
            }
         }
         §§goto(addr90);
      }
      
      public function getPreviousBoosterpackSlotId(param1:int, param2:String = "STANDARD") : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(!(_loc4_ && Boolean(param2)))
         {
            if(this._boosterpackCollections[param2] == null)
            {
               if(_loc3_ || _loc3_)
               {
                  §§push(0);
                  if(!(_loc4_ && Boolean(this)))
                  {
                     return §§pop();
                  }
                  §§goto(addr91);
               }
               §§push(this._boosterpackCollections[param2].length - 1);
               if(_loc3_ || Boolean(this))
               {
                  §§goto(addr91);
               }
               else
               {
                  §§goto(addr94);
               }
            }
            addr93:
            addr94:
            return §§pop();
            §§push(§§pop() - 1);
         }
         §§push(param1);
         if(_loc3_ || Boolean(this))
         {
            addr91:
            §§push(§§pop() - 1);
            if(!(_loc4_ && Boolean(param2)))
            {
               if(§§pop() < 0)
               {
                  if(_loc3_)
                  {
                  }
                  §§goto(addr94);
               }
               return param1;
            }
         }
         §§goto(addr93);
      }
      
      public function getBoosterpackVoBySlotId(param1:int, param2:String = "STANDARD") : BoosterpackVo
      {
         var _loc6_:Boolean = true;
         var _loc7_:Boolean = false;
         var _loc3_:BoosterpackVo = null;
         for each(_loc3_ in this._boosterpackCollections[param2])
         {
            if(!_loc7_)
            {
               if(_loc3_.slotId == param1)
               {
                  if(_loc6_ || Boolean(this))
                  {
                     return _loc3_;
                  }
               }
            }
         }
         return null;
      }
      
      private function initBoosterpackVos() : void
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc1_:ConfigBoosterDTO = null;
         var _loc2_:ConfigOutputDTO = null;
         var _loc3_:BoosterpackVo = null;
         var _loc4_:GoodObjectVo = null;
         var _loc5_:* = null;
         var _loc6_:* = false;
         var _loc7_:* = null;
         var _loc8_:* = 0;
         if(!_loc13_)
         {
            this._boosterpackCollections = new Dictionary();
            if(_loc13_ && Boolean(_loc1_))
            {
            }
            addr87:
            var _loc9_:int = 0;
            var _loc10_:* = this.configProxy.config.boosterpacks;
            loop0:
            while(true)
            {
               §§push(§§hasnext(_loc10_,_loc9_));
               if(!_loc13_)
               {
                  if(!§§pop())
                  {
                     if(_loc14_)
                     {
                        if(_loc14_ || Boolean(_loc3_))
                        {
                           if(_loc14_ || Boolean(_loc1_))
                           {
                              _loc9_ = 0;
                              if(_loc14_)
                              {
                                 _loc10_ = this._boosterpackTypes;
                                 if(_loc14_ || Boolean(_loc3_))
                                 {
                                    while(true)
                                    {
                                       §§push(§§hasnext(_loc10_,_loc9_));
                                       break loop0;
                                    }
                                    addr459:
                                 }
                                 loop5:
                                 while(true)
                                 {
                                    _loc8_++;
                                    if(_loc14_)
                                    {
                                       loop3:
                                       while(true)
                                       {
                                          §§push(_loc8_);
                                          addr453:
                                          while(true)
                                          {
                                             if(§§pop() >= this._boosterpackCollections[_loc5_].length)
                                             {
                                                break loop3;
                                             }
                                             this._boosterpackCollections[_loc5_][_loc8_].slotId = _loc8_;
                                             if(!_loc13_)
                                             {
                                                continue loop5;
                                             }
                                             continue loop3;
                                          }
                                       }
                                       addr452:
                                    }
                                    §§goto(addr459);
                                 }
                              }
                           }
                           §§goto(addr463);
                        }
                        §§goto(addr462);
                     }
                     §§goto(addr461);
                  }
                  else
                  {
                     _loc1_ = §§nextvalue(_loc9_,_loc10_);
                     _loc3_ = new BoosterpackVo();
                     if(!_loc13_)
                     {
                        _loc3_.gfxId = _loc1_.gfxId;
                        if(_loc14_)
                        {
                           _loc3_.locaId = _loc1_.locaId;
                           if(_loc14_ || Boolean(_loc1_))
                           {
                              _loc3_.id = _loc1_.id;
                           }
                        }
                     }
                     _loc2_ = this.getPriceConfig(_loc1_);
                     if(_loc14_ || Boolean(this))
                     {
                        if(_loc2_)
                        {
                           if(_loc13_ && Boolean(_loc1_))
                           {
                           }
                           addr161:
                           _loc3_.defaultCostConfig = _loc2_;
                           _loc4_ = this.goodStockProxy.getGoodByConfigId(_loc2_.configId);
                           if(!(_loc13_ && Boolean(this)))
                           {
                              _loc3_.defaultCostUserStock = _loc4_.playerStock;
                           }
                        }
                        _loc2_ = this.getPriceConfig(_loc1_,true);
                        if(_loc14_)
                        {
                           if(_loc2_)
                           {
                              if(_loc14_ || Boolean(_loc1_))
                              {
                                 _loc3_.realCurrencyCostConfig = _loc2_;
                                 if(_loc14_)
                                 {
                                 }
                                 addr239:
                                 var _loc11_:int = 0;
                                 if(_loc14_)
                                 {
                                    var _loc12_:* = _loc3_.config.tags;
                                    if(_loc14_ || Boolean(this))
                                    {
                                       for each(_loc11_ in _loc12_)
                                       {
                                          §§push(_loc11_);
                                          if(_loc14_)
                                          {
                                             §§push(§§pop());
                                             if(_loc14_)
                                             {
                                                _loc7_ = §§pop();
                                             }
                                             addr269:
                                             if(§§pop().indexOf(§§pop()) != -1)
                                             {
                                                if(_loc14_ || Boolean(_loc3_))
                                                {
                                                   _loc6_ = false;
                                                   if(_loc14_)
                                                   {
                                                   }
                                                }
                                                addr302:
                                                break;
                                             }
                                             continue;
                                          }
                                          §§goto(addr269);
                                          §§push(ServerTagConstants.CLIENT_SUBLEVEL_BOOSTER_PACK);
                                       }
                                    }
                                    _loc3_.type = this.serverTagConstantToBoosterType(_loc7_);
                                    if(!(_loc13_ && Boolean(_loc3_)))
                                    {
                                       this._boosterpackCollections[_loc3_.type].push(_loc3_);
                                    }
                                    §§goto(addr302);
                                 }
                                 if(_loc14_ || Boolean(_loc2_))
                                 {
                                    addr315:
                                    if(_loc6_)
                                    {
                                       if(_loc14_ || Boolean(_loc2_))
                                       {
                                          addr323:
                                          _loc3_.type = STANDARD_BOOSTER;
                                          if(_loc14_ || Boolean(this))
                                          {
                                          }
                                       }
                                       addr333:
                                       this._boosterpackCollections[STANDARD_BOOSTER].push(_loc3_);
                                       if(!(_loc14_ || Boolean(_loc1_)))
                                       {
                                          continue;
                                       }
                                    }
                                 }
                                 this._boosterpackCollections[ALL].push(_loc3_);
                                 continue;
                              }
                              addr216:
                              §§push(true);
                              if(_loc14_ || Boolean(_loc1_))
                              {
                                 _loc6_ = §§pop();
                                 if(_loc14_ || Boolean(_loc1_))
                                 {
                                    §§goto(addr239);
                                 }
                                 §§goto(addr323);
                              }
                              §§goto(addr315);
                           }
                           addr211:
                           _loc3_.config = _loc1_;
                           if(!_loc13_)
                           {
                              §§goto(addr216);
                           }
                           §§goto(addr333);
                        }
                        _loc3_.realCurrencyUserStock = this.resourceProxy.realCurrency;
                        if(!_loc13_)
                        {
                           §§goto(addr211);
                        }
                        §§goto(addr239);
                     }
                     _loc2_.goodConfig = this.configProxy.config.goods[_loc2_.configId];
                     if(_loc14_)
                     {
                     }
                     §§goto(addr161);
                  }
               }
               break;
            }
            while(true)
            {
               if(!§§pop())
               {
                  addr461:
                  addr462:
                  addr463:
                  return;
               }
               §§push(§§nextvalue(_loc9_,_loc10_));
               if(!(_loc13_ && Boolean(_loc2_)))
               {
                  _loc5_ = §§pop();
                  addr430:
                  if(!_loc13_)
                  {
                     this._boosterpackCollections[_loc5_].sort(this.sortBoosterPackByValue);
                     if(!_loc13_)
                     {
                        §§push(_loc5_);
                     }
                  }
                  §§goto(addr452);
               }
               if(§§pop() == ALL)
               {
                  continue;
               }
               if(_loc13_)
               {
                  continue;
               }
               §§push(0);
               if(!(_loc13_ && Boolean(this)))
               {
                  _loc8_ = §§pop();
                  if(!_loc14_)
                  {
                     continue;
                  }
                  §§goto(addr430);
               }
               §§goto(addr453);
            }
         }
         this._boosterpackCollections[ALL] = new Vector.<BoosterpackVo>();
         if(!(_loc13_ && Boolean(_loc1_)))
         {
            this._boosterpackCollections[STANDARD_BOOSTER] = new Vector.<BoosterpackVo>();
            if(!(_loc13_ && Boolean(_loc1_)))
            {
               this._boosterpackCollections[SUBLEVEL_BOOSTER] = new Vector.<BoosterpackVo>();
            }
         }
         §§goto(addr87);
      }
      
      private function sortBoosterPackByValue(param1:BoosterpackVo, param2:BoosterpackVo) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_)
         {
            §§push(param1.gfxId);
            if(!(_loc4_ && Boolean(param2)))
            {
               addr75:
               §§push(param2.gfxId);
               if(_loc3_ || Boolean(param1))
               {
                  if(§§pop() > §§pop())
                  {
                     if(_loc3_ || Boolean(param1))
                     {
                        §§push(1);
                        if(_loc3_ || Boolean(this))
                        {
                           return §§pop();
                        }
                     }
                     §§goto(addr88);
                  }
                  §§push(param1.gfxId);
               }
               if(§§pop() < §§pop())
               {
                  if(_loc4_ && Boolean(param1))
                  {
                  }
                  §§goto(addr88);
               }
               addr88:
               return §§pop();
               §§push(0);
            }
            §§goto(addr75);
            §§push(param2.gfxId);
         }
         §§push(-1);
         if(!_loc4_)
         {
            return §§pop();
         }
         §§goto(addr88);
      }
      
      private function updateBoosterpackVos() : void
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc1_:ConfigOutputDTO = null;
         var _loc2_:GoodObjectVo = null;
         var _loc3_:String = null;
         var _loc4_:BoosterpackVo = null;
         for each(_loc3_ in this._boosterpackTypes)
         {
            if(_loc10_ || Boolean(this))
            {
               var _loc7_:int = 0;
               if(_loc10_)
               {
                  for each(_loc4_ in this._boosterpackCollections[_loc3_])
                  {
                     _loc1_ = this.getPriceConfig(_loc4_.config);
                     _loc2_ = this.goodStockProxy.getGoodByConfigId(_loc1_.configId);
                     if(_loc10_)
                     {
                        _loc4_.defaultCostUserStock = _loc2_.playerStock;
                     }
                     _loc1_ = this.getPriceConfig(_loc4_.config,true);
                     if(_loc10_)
                     {
                        if(!_loc1_)
                        {
                           continue;
                        }
                        if(_loc9_)
                        {
                           continue;
                        }
                     }
                     _loc4_.realCurrencyUserStock = this.resourceProxy.realCurrency;
                  }
               }
            }
         }
      }
      
      private function getPriceConfig(param1:ConfigBoosterDTO, param2:Boolean = false) : ConfigOutputDTO
      {
         var _loc7_:Boolean = true;
         var _loc8_:Boolean = false;
         var _loc4_:ConfigOutputDTO = null;
         §§push(ServerOutputConstants.GOOD);
         if(_loc7_ || Boolean(param1))
         {
            §§push(§§pop());
         }
         var _loc3_:* = §§pop();
         if(_loc7_ || _loc3_)
         {
            if(param2)
            {
               if(_loc7_ || Boolean(param1))
               {
                  §§push(ServerOutputConstants.RESOURCE);
                  if(!_loc8_)
                  {
                     §§push(§§pop());
                  }
                  _loc3_ = §§pop();
               }
            }
         }
         var _loc5_:int = 0;
         var _loc6_:* = param1.priceConfigs;
         while(true)
         {
            for each(_loc4_ in _loc6_)
            {
               if(_loc7_)
               {
                  §§push(_loc3_);
                  if(!(_loc8_ && param2))
                  {
                     §§push(ServerOutputConstants.GOOD);
                     if(_loc7_)
                     {
                        if(§§pop() == §§pop())
                        {
                           if(_loc8_ && Boolean(this))
                           {
                              continue;
                           }
                           §§push(_loc4_.type);
                           if(_loc7_ || param2)
                           {
                              §§push(_loc3_);
                              if(!(_loc8_ && _loc3_))
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    if(!(_loc8_ && param2))
                                    {
                                       return _loc4_;
                                    }
                                 }
                                 continue;
                              }
                              addr133:
                              if(§§pop() != §§pop())
                              {
                                 continue;
                              }
                              if(!_loc7_)
                              {
                                 continue;
                              }
                              §§push(_loc4_.resourceConfig);
                              if(_loc7_ || Boolean(this))
                              {
                                 if(!§§pop())
                                 {
                                    if(!_loc8_)
                                    {
                                       _loc4_.resourceConfig = this.configProxy.config.resources[_loc4_.configId];
                                       if(_loc8_ && Boolean(param1))
                                       {
                                       }
                                    }
                                    break;
                                 }
                                 §§push(_loc4_.resourceConfig);
                              }
                              §§push(§§pop().type);
                           }
                        }
                        else
                        {
                           §§push(_loc4_.type);
                           if(!(_loc8_ && Boolean(this)))
                           {
                              §§push(_loc3_);
                              if(_loc7_)
                              {
                                 §§goto(addr133);
                              }
                           }
                        }
                     }
                     addr176:
                     if(§§pop() == §§pop())
                     {
                        if(_loc7_)
                        {
                           break;
                        }
                     }
                     continue;
                  }
                  §§goto(addr176);
                  §§push(ServerResConst.RESOURCE_REALCURRENCY);
               }
               break;
            }
            return null;
         }
         return _loc4_;
      }
      
      public function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc1_))
         {
            §§push(this._cP);
            if(_loc2_ || _loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_ && _loc2_)
                  {
                  }
               }
               addr61:
               §§push(this._cP);
            }
            return §§pop();
         }
         this._cP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr61);
      }
      
      public function get goodStockProxy() : PlayerGoodsStockProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._gSP);
            if(!_loc1_)
            {
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     this._gSP = facade.retrieveProxy(PlayerGoodsStockProxy.NAME) as PlayerGoodsStockProxy;
                  }
               }
            }
            §§goto(addr41);
         }
         addr41:
         this._gSP;
         return §§pop();
      }
      
      public function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || _loc1_)
         {
            §§push(this._pRP);
            if(_loc2_)
            {
               if(§§pop() == null)
               {
                  if(_loc1_)
                  {
                  }
               }
               addr44:
               §§push(this._pRP);
            }
            return §§pop();
         }
         this._pRP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr44);
      }
      
      public function get boughtBoosterpackVo() : BoosterpackVo
      {
         return this._boughtBoosterpackVo;
      }
      
      public function set boughtBoosterpackVo(param1:BoosterpackVo) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            this._boughtBoosterpackVo = param1;
         }
      }
      
      public function get boosterpackTypes() : Vector.<String>
      {
         return this._boosterpackTypes;
      }
      
      private function serverTagConstantToBoosterType(param1:String) : String
      {
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = true;
         §§push(param1);
         if(!_loc3_)
         {
            do
            {
               var _loc2_:* = §§pop();
               if(_loc4_)
               {
                  addr71:
                  if(ServerTagConstants.CLIENT_SUBLEVEL_BOOSTER_PACK !== _loc2_)
                  {
                     §§push(1);
                  }
                  switch(§§pop())
                  {
                     case 0:
                        break;
                     default:
                        §§push(STANDARD_BOOSTER);
                  }
               }
               §§push(0);
               if(_loc4_ || _loc2_)
               {
               }
               §§goto(addr71);
               return SUBLEVEL_BOOSTER;
            }
            while(_loc3_ && _loc2_);
            
            return §§pop();
         }
         return §§pop();
      }
   }
}

