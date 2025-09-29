package net.bigpoint.cityrama.model.cityTreasury
{
   import flash.utils.Dictionary;
   import net.bigpoint.cityrama.constants.ServerPaymentPackConst;
   import net.bigpoint.cityrama.constants.ServerResConst;
   import net.bigpoint.cityrama.constants.ServerTagConstants;
   import net.bigpoint.cityrama.model.FeatureProxy;
   import net.bigpoint.cityrama.model.FlashVarsProxy;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryCategoryVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.CityTreasuryTabVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.ICityTreasuryContentVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.TreasuryIconOverrideVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryBonusCodeVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryCashForActionVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryExternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackItemVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryInternalPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRealCurrencyPackItemVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRealCurrencyPackVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.CityTreasuryRentCollectorVo;
   import net.bigpoint.cityrama.model.cityTreasury.vo.specificContentVos.ExternalPaymentPackInfoVo;
   import net.bigpoint.cityrama.model.common.vo.CategoryMenuListVo;
   import net.bigpoint.cityrama.model.events.EventProxy;
   import net.bigpoint.cityrama.model.events.vo.ServerEventTypeConst;
   import net.bigpoint.cityrama.model.game.GameConfigProxy;
   import net.bigpoint.cityrama.model.game.TimerProxy;
   import net.bigpoint.cityrama.model.improvement.CityImprovementProxy;
   import net.bigpoint.cityrama.model.player.PlayerProxy;
   import net.bigpoint.cityrama.model.player.PlayerResourceProxy;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigEventDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigOutputDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigPaymentPackUpsellingDTO;
   import net.bigpoint.cityrama.model.server.vo.server.ConfigTagDTO;
   import net.bigpoint.cityrama.model.server.vo.server.PlayerPaymentUpsellDTO;
   import net.bigpoint.cityrama.view.common.components.vo.BriskDynaVo;
   import net.bigpoint.util.LocaUtils;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class CityTreasuryProxy extends Proxy implements IProxy
   {
      public static const NAME:String = "CityTreasuryProxy";
      
      public static const PAYMENT_CATEGORY_STARTER:String = "cat=4";
      
      public static const PAYMENT_CATEGORY_CASH_FOR_ACTION:String = "cfa=1";
      
      public static const PAYMENT_CATEGORY_DEFAULT:String = "cat=101";
      
      public static const PAYMENT_CATEGORY_REAL_CURRENCY:String = "cat=1";
      
      public static const PAYMENT_CATEGORY_EXTERNAL:String = "cat=6";
      
      private static const SPECIAL_CAT_CASH_FOR_ACTION:String = "SPECIAL_CAT_CASH_FOR_ACTION";
      
      private static const SPECIAL_CAT_BONUS_CODE:String = "SPECIAL_CAT_BONUS_CODE";
      
      private static const UPSELL_ICON_CONSTANT:String = "upsell";
      
      private static const RENTCOLLECTOR_SALE_ICON_CONSTANT:String = "upsell";
      
      private static const UPSELL_ICON_PRIORITY:int = 100;
      
      private static const BONUSDAYUPSELL_ICON_PRIORITY:int = 200;
      
      private static const RENTCOLLECTOR_SALE_ICON_PRIORITY:int = 300;
      
      public static const resourceCategories:Vector.<String>;
      
      public static const goodCategories:Vector.<String>;
      
      public static const specialCategories:Vector.<String>;
      
      public static const starterPackCategories:Vector.<String>;
      
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = true;
      if(!_loc1_)
      {
         NAME = "CityTreasuryProxy";
         if(_loc2_ || _loc2_)
         {
            PAYMENT_CATEGORY_STARTER = "cat=4";
            if(_loc2_ || _loc2_)
            {
               PAYMENT_CATEGORY_CASH_FOR_ACTION = "cfa=1";
               if(_loc2_)
               {
               }
            }
            PAYMENT_CATEGORY_DEFAULT = "cat=101";
            if(!(_loc1_ && _loc1_))
            {
               PAYMENT_CATEGORY_REAL_CURRENCY = "cat=1";
               if(_loc2_ || _loc1_)
               {
               }
               addr143:
               RENTCOLLECTOR_SALE_ICON_PRIORITY = 300;
               if(_loc2_)
               {
                  addr148:
                  resourceCategories = new <String>[ServerResConst.RESOURCE_REALCURRENCY,ServerResConst.RESOURCE_VIRTUALCURRENCY,ServerResConst.RESOURCE_PRODUCTIONPOINTS,ServerResConst.RESOURCE_EDUCATIONPOINTS];
                  if(_loc2_)
                  {
                     addr178:
                     goodCategories = new <String>[ServerTagConstants.CLIENT_GOOD_GRANITE,ServerTagConstants.GOOD_KEY,ServerTagConstants.GOOD_DEXTRO,ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN];
                     if(_loc2_)
                     {
                        addr208:
                        specialCategories = new <String>[SPECIAL_CAT_CASH_FOR_ACTION,SPECIAL_CAT_BONUS_CODE,ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR];
                        if(_loc2_)
                        {
                        }
                     }
                  }
                  §§goto(addr271);
               }
               starterPackCategories = new <String>[ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER,ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT,ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION,ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID,ServerTagConstants.CLIENT_PAYMENT_PACK_GAMBLING];
               §§goto(addr231);
            }
         }
         PAYMENT_CATEGORY_EXTERNAL = "cat=6";
         if(!(_loc1_ && _loc1_))
         {
            SPECIAL_CAT_CASH_FOR_ACTION = "SPECIAL_CAT_CASH_FOR_ACTION";
            if(_loc2_ || _loc1_)
            {
               SPECIAL_CAT_BONUS_CODE = "SPECIAL_CAT_BONUS_CODE";
               if(_loc2_ || CityTreasuryProxy)
               {
                  UPSELL_ICON_CONSTANT = "upsell";
                  if(_loc1_ && _loc1_)
                  {
                  }
                  addr231:
                  §§goto(addr271);
               }
               addr271:
               return;
            }
            §§goto(addr208);
         }
         addr116:
         UPSELL_ICON_PRIORITY = 100;
         if(_loc2_ || _loc1_)
         {
            BONUSDAYUPSELL_ICON_PRIORITY = 200;
            if(!(_loc1_ && _loc2_))
            {
               §§goto(addr143);
            }
            §§goto(addr208);
         }
         §§goto(addr148);
      }
      
      private static const BONUSDAY_ICON_CONSTANT:String = "bonusDay";
      
      if(!(_loc1_ && CityTreasuryProxy))
      {
         RENTCOLLECTOR_SALE_ICON_CONSTANT = "upsell";
         if(!_loc1_)
         {
            §§goto(addr116);
         }
         §§goto(addr178);
      }
      §§goto(addr208);
      
      private var _cP:GameConfigProxy;
      
      private var _pRP:PlayerResourceProxy;
      
      private var _fP:FeatureProxy;
      
      private var _pP:PlayerProxy;
      
      private var _tP:TimerProxy;
      
      private var _starterPackPaymentHelper:PaymentRequestHelper;
      
      private var _realCurrencyPackPaymentHelper:PaymentRequestHelper;
      
      private var _upsellPackPaymentHelper:PaymentRequestHelper;
      
      private var _rentCollectorPaymentHelper:PaymentRequestHelper;
      
      private var _treasuryIcons:Vector.<TreasuryIconOverrideVo>;
      
      private var _upsellEnabled:Boolean;
      
      public function CityTreasuryProxy()
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         if(!_loc2_)
         {
            super(NAME);
         }
         var _loc1_:FlashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         if(_loc3_ || Boolean(this))
         {
            if(_loc1_)
            {
               if(_loc2_ && Boolean(_loc1_))
               {
               }
            }
            §§goto(addr61);
         }
         this._upsellEnabled = _loc1_.upsellingEnabled;
         addr61:
      }
      
      private static function getTabIndexOfPack(param1:ConfigPaymentPackDTO) : int
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         var _loc3_:int = 0;
         loop0:
         for each(_loc2_ in param1.configTags)
         {
            if(!(_loc6_ && Boolean(_loc3_)))
            {
               var _loc5_:* = _loc2_.tagName;
               if(_loc7_)
               {
                  §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                  if(_loc7_)
                  {
                     §§push(_loc5_);
                     if(!(_loc6_ && Boolean(_loc3_)))
                     {
                        if(§§pop() === §§pop())
                        {
                           if(!_loc6_)
                           {
                              §§push(0);
                              if(_loc6_ && Boolean(_loc3_))
                              {
                                 addr218:
                              }
                           }
                           addr281:
                           loop1:
                           while(true)
                           {
                              switch(§§pop())
                              {
                                 case 0:
                                    §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       return §§pop();
                                    }
                                    break loop1;
                                 case 1:
                                    §§push(CityTreasuryTabProxy.GOODS_TAB_INDEX);
                                    if(_loc7_ || CityTreasuryProxy)
                                    {
                                       return §§pop();
                                    }
                                    break loop1;
                                 case 2:
                                 case 3:
                                 case 4:
                                 case 5:
                                 case 6:
                                    §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                                    if(_loc7_)
                                    {
                                       return §§pop();
                                    }
                                    break loop1;
                                 case 7:
                                    break;
                                 default:
                                    continue loop0;
                              }
                           }
                           return §§pop();
                           addr282:
                        }
                        else
                        {
                           §§push(ServerTagConstants.CLIENT_ITEM_REBUY_PACK);
                           if(_loc7_ || CityTreasuryProxy)
                           {
                              §§push(_loc5_);
                              if(_loc7_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc7_)
                                    {
                                       addr265:
                                       §§push(6);
                                       if(!_loc7_)
                                       {
                                          addr276:
                                       }
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       §§push(_loc5_);
                                       if(_loc7_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc6_)
                                             {
                                                §§push(2);
                                                if(_loc7_)
                                                {
                                                }
                                             }
                                             else
                                             {
                                                addr186:
                                                §§push(3);
                                                if(_loc6_ && Boolean(param1))
                                                {
                                                }
                                             }
                                             addr242:
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                                             if(_loc6_)
                                             {
                                             }
                                             addr271:
                                             if(§§pop() !== _loc5_)
                                             {
                                                §§push(8);
                                             }
                                          }
                                       }
                                       addr250:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!(_loc6_ && Boolean(param1)))
                                          {
                                             §§goto(addr265);
                                          }
                                       }
                                       else
                                       {
                                          §§goto(addr271);
                                          §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR);
                                       }
                                    }
                                    addr199:
                                    §§push(_loc5_);
                                    if(_loc7_ || Boolean(param1))
                                    {
                                       addr207:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc7_ || CityTreasuryProxy)
                                          {
                                             §§push(4);
                                             if(!_loc6_)
                                             {
                                                §§goto(addr218);
                                             }
                                             else
                                             {
                                                §§goto(addr276);
                                             }
                                          }
                                          else
                                          {
                                             addr239:
                                             §§push(5);
                                             if(_loc7_)
                                             {
                                                §§goto(addr242);
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                                          if(_loc7_)
                                          {
                                             addr223:
                                             §§push(_loc5_);
                                             if(_loc6_ && Boolean(_loc2_))
                                             {
                                             }
                                          }
                                          addr247:
                                          §§push(_loc5_);
                                          if(_loc6_)
                                          {
                                          }
                                          §§goto(addr271);
                                       }
                                    }
                                    §§goto(addr250);
                                 }
                                 §§goto(addr281);
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(!(_loc6_ && CityTreasuryProxy))
                                 {
                                    §§goto(addr239);
                                 }
                                 §§goto(addr281);
                              }
                              else
                              {
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_GAMBLING);
                                 if(_loc7_)
                                 {
                                    §§goto(addr247);
                                 }
                                 §§goto(addr271);
                              }
                           }
                        }
                        §§push(7);
                        if(_loc7_)
                        {
                           §§goto(addr276);
                        }
                        §§goto(addr281);
                     }
                     addr178:
                     if(§§pop() === §§pop())
                     {
                        if(_loc7_ || Boolean(param1))
                        {
                           §§goto(addr186);
                        }
                        else
                        {
                           §§goto(addr265);
                        }
                     }
                     else
                     {
                        §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                        if(_loc7_)
                        {
                           §§goto(addr199);
                        }
                        §§goto(addr223);
                     }
                     §§goto(addr281);
                  }
                  §§push(_loc5_);
                  if(!(_loc6_ && Boolean(_loc2_)))
                  {
                     §§goto(addr178);
                  }
                  §§goto(addr207);
               }
               §§push(1);
               if(!_loc7_)
               {
                  §§goto(addr218);
               }
               §§goto(addr281);
            }
            while(true)
            {
               §§push(CityTreasuryTabProxy.SPECIALS_TAB_INDEX);
               if(!(_loc7_ || Boolean(_loc3_)))
               {
                  §§goto(addr282);
               }
               §§goto(addr281);
            }
         }
         return -1;
      }
      
      private static function getTypeNameOfPack(param1:ConfigPaymentPackDTO) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         var _loc3_:int = 0;
         loop0:
         for each(_loc2_ in param1.configTags)
         {
            if(!(_loc6_ && Boolean(_loc2_)))
            {
               §§push(_loc2_.tagName);
               loop1:
               while(true)
               {
                  var _loc5_:* = §§pop();
                  if(_loc7_ || Boolean(param1))
                  {
                     §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                     if(_loc7_)
                     {
                        §§push(_loc5_);
                        if(_loc7_ || CityTreasuryProxy)
                        {
                           if(§§pop() === §§pop())
                           {
                              if(_loc7_)
                              {
                                 §§push(0);
                                 if(!(_loc7_ || Boolean(_loc3_)))
                                 {
                                    addr241:
                                 }
                              }
                              §§goto(addr254);
                           }
                           §§push(ServerTagConstants.CLIENT_ITEM_REBUY_PACK);
                           if(!_loc6_)
                           {
                              §§push(_loc5_);
                              if(_loc7_ || Boolean(_loc3_))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc6_)
                                    {
                                       §§push(1);
                                       if(!(_loc7_ || Boolean(_loc3_)))
                                       {
                                          addr162:
                                       }
                                    }
                                    §§goto(addr254);
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                                    if(_loc6_ && Boolean(_loc2_))
                                    {
                                    }
                                    addr167:
                                    §§push(_loc5_);
                                    if(_loc7_ || CityTreasuryProxy)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc7_)
                                          {
                                             §§push(3);
                                             if(!(_loc7_ || CityTreasuryProxy))
                                             {
                                                §§goto(addr241);
                                             }
                                             else
                                             {
                                                addr186:
                                             }
                                          }
                                          else
                                          {
                                             addr202:
                                             §§push(4);
                                             if(_loc7_)
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                                          if(_loc7_)
                                          {
                                             §§push(_loc5_);
                                             if(_loc7_ || Boolean(_loc3_))
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(!_loc6_)
                                                   {
                                                      §§goto(addr202);
                                                   }
                                                   else
                                                   {
                                                      addr238:
                                                      §§push(5);
                                                      if(!_loc6_)
                                                      {
                                                         §§goto(addr241);
                                                      }
                                                      else
                                                      {
                                                         addr249:
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                                                   if(_loc7_ || CityTreasuryProxy)
                                                   {
                                                   }
                                                }
                                             }
                                          }
                                          §§push(_loc5_);
                                          if(_loc7_ || Boolean(_loc2_))
                                          {
                                          }
                                       }
                                       §§goto(addr254);
                                    }
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc7_ || Boolean(_loc2_))
                                       {
                                          §§goto(addr238);
                                       }
                                       §§goto(addr254);
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_GAMBLING);
                                    }
                                 }
                              }
                           }
                           §§push(_loc5_);
                           if(_loc7_ || Boolean(_loc3_))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc7_)
                                 {
                                    §§goto(addr238);
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                                 if(_loc7_)
                                 {
                                    §§goto(addr167);
                                 }
                              }
                              §§goto(addr254);
                           }
                           §§goto(addr246);
                        }
                        §§goto(addr245);
                     }
                     addr245:
                     if(§§pop() === §§pop())
                     {
                        addr246:
                        §§push(6);
                        if(!_loc6_)
                        {
                           §§goto(addr249);
                        }
                        §§goto(addr254);
                     }
                     else
                     {
                        §§push(7);
                     }
                     addr254:
                     switch(§§pop())
                     {
                        case 0:
                           §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                           if(!_loc6_)
                           {
                              return §§pop();
                           }
                           break loop1;
                        case 1:
                           §§push(ServerTagConstants.CLIENT_ITEM_REBUY_PACK);
                           if(!(_loc6_ && Boolean(_loc3_)))
                           {
                              break loop1;
                           }
                           break;
                        case 2:
                        case 3:
                        case 4:
                        case 5:
                        case 6:
                           §§push(_loc2_.tagName);
                           if(_loc7_)
                           {
                              break;
                           }
                           continue;
                        default:
                           continue loop0;
                     }
                     return §§pop();
                     §§push(_loc5_);
                  }
                  §§push(2);
                  if(_loc7_)
                  {
                     §§goto(addr162);
                  }
                  else
                  {
                     §§goto(addr186);
                  }
               }
               return §§pop();
            }
         }
         return "";
      }
      
      private static function getCategoryIndexOfPack(param1:ConfigPaymentPackDTO) : int
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         if(_loc9_)
         {
            if(param1.type == ServerPaymentPackConst.CURRENCY)
            {
            }
            addr76:
            §§push(0);
            if(_loc9_)
            {
               var _loc6_:* = §§pop();
               if(_loc9_ || Boolean(param1))
               {
                  var _loc7_:* = param1.configTags;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc7_,_loc6_));
                     if(!_loc8_)
                     {
                        while(true)
                        {
                           if(§§pop())
                           {
                              _loc2_ = §§nextvalue(_loc6_,_loc7_);
                              if(_loc9_ || Boolean(_loc3_))
                              {
                                 §§push(int(starterPackCategories.indexOf(_loc2_.tagName)));
                                 if(!(_loc8_ && Boolean(param1)))
                                 {
                                    _loc3_ = §§pop();
                                    if(_loc8_)
                                    {
                                       continue loop0;
                                    }
                                 }
                                 break loop0;
                              }
                              §§push(_loc3_);
                              if(_loc8_)
                              {
                                 break loop0;
                              }
                              if(§§pop() != -1)
                              {
                                 if(!_loc8_)
                                 {
                                    §§push(_loc3_);
                                    break loop0;
                                 }
                              }
                              continue loop0;
                           }
                           if(!_loc8_)
                           {
                              addr135:
                              if(_loc9_)
                              {
                                 addr138:
                                 if(!(_loc8_ && Boolean(_loc2_)))
                                 {
                                    §§push(Boolean(param1.goods));
                                    if(_loc9_)
                                    {
                                       §§push(§§pop());
                                       if(_loc9_)
                                       {
                                          addr179:
                                          if(§§pop())
                                          {
                                             if(_loc9_ || Boolean(_loc3_))
                                             {
                                             }
                                             addr278:
                                             if(§§pop())
                                             {
                                                if(!_loc8_)
                                                {
                                                   addr281:
                                                   §§push(int(resourceCategories.indexOf(param1.resources[0].resourceConfig.type)));
                                                   if(_loc8_ && Boolean(param1))
                                                   {
                                                   }
                                                   §§goto(addr332);
                                                }
                                                addr324:
                                                §§push(_loc5_);
                                                if(_loc9_ || Boolean(_loc2_))
                                                {
                                                   §§goto(addr332);
                                                }
                                                else
                                                {
                                                   §§goto(addr334);
                                                }
                                             }
                                             addr333:
                                             addr334:
                                             return §§pop();
                                             §§push(-1);
                                          }
                                          if(§§pop())
                                          {
                                             if(!_loc8_)
                                             {
                                                §§push(0);
                                                if(!_loc8_)
                                                {
                                                   _loc6_ = §§pop();
                                                   if(_loc8_ && Boolean(_loc3_))
                                                   {
                                                   }
                                                   addr242:
                                                   if(_loc9_)
                                                   {
                                                      addr245:
                                                   }
                                                }
                                                else
                                                {
                                                   addr315:
                                                   if(§§pop() != -1)
                                                   {
                                                      if(!(_loc8_ && CityTreasuryProxy))
                                                      {
                                                         §§goto(addr324);
                                                      }
                                                      §§goto(addr334);
                                                   }
                                                }
                                                §§goto(addr333);
                                             }
                                             addr332:
                                             return §§pop();
                                          }
                                          addr265:
                                          §§push(Boolean(param1.resources));
                                          if(!(_loc8_ && Boolean(_loc2_)))
                                          {
                                             addr256:
                                             §§push(§§pop());
                                          }
                                          §§pop();
                                          if(_loc9_ || Boolean(_loc2_))
                                          {
                                          }
                                          §§goto(addr281);
                                       }
                                       if(§§pop())
                                       {
                                          if(_loc9_ || Boolean(param1))
                                          {
                                             §§goto(addr265);
                                          }
                                       }
                                       §§goto(addr278);
                                    }
                                    §§pop();
                                    if(!_loc8_)
                                    {
                                       §§push(param1.goods.length > 0);
                                       if(_loc9_)
                                       {
                                          §§goto(addr179);
                                       }
                                       §§goto(addr256);
                                    }
                                    §§goto(addr324);
                                 }
                                 §§goto(addr278);
                                 §§push(param1.resources.length > 0);
                              }
                           }
                           §§goto(addr242);
                        }
                        addr132:
                     }
                     loop1:
                     while(true)
                     {
                        if(§§pop())
                        {
                           _loc2_ = §§nextvalue(_loc6_,_loc7_);
                           if(_loc9_)
                           {
                              §§push(int(goodCategories.indexOf(_loc2_.tagName)));
                              if(_loc9_ || CityTreasuryProxy)
                              {
                                 §§push(§§pop());
                                 if(_loc9_)
                                 {
                                    _loc4_ = §§pop();
                                    if(_loc9_)
                                    {
                                       §§push(-1);
                                    }
                                 }
                                 if(§§pop() != §§pop())
                                 {
                                    if(_loc9_ || Boolean(_loc2_))
                                    {
                                       break;
                                    }
                                 }
                                 while(true)
                                 {
                                    continue loop1;
                                 }
                                 addr239:
                              }
                              §§goto(addr238);
                           }
                           break;
                        }
                        §§goto(addr241);
                     }
                     addr238:
                     return §§pop();
                  }
                  return §§pop();
               }
               _loc7_ = param1.goods[0].goodConfig.tagConfigs;
               §§goto(addr239);
            }
            §§push(§§pop());
            if(!(_loc8_ && Boolean(param1)))
            {
               _loc5_ = §§pop();
               if(!_loc8_)
               {
                  §§goto(addr315);
               }
               §§goto(addr281);
            }
            §§goto(addr315);
         }
         _loc6_ = 0;
         _loc7_ = param1.configTags;
         while(true)
         {
            §§push(§§hasnext(_loc7_,_loc6_));
            if(_loc9_ || Boolean(param1))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc6_,_loc7_);
                  if(_loc9_)
                  {
                     if(_loc2_.tagName == ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK)
                     {
                        if(!(_loc8_ && Boolean(param1)))
                        {
                           return 0;
                        }
                     }
                  }
                  continue;
               }
               if(_loc9_)
               {
                  if(!_loc8_)
                  {
                     if(!_loc8_)
                     {
                        §§goto(addr76);
                     }
                     §§goto(addr245);
                  }
                  §§goto(addr138);
               }
               §§goto(addr135);
            }
            break;
         }
         §§goto(addr132);
      }
      
      private static function getCategoryNameOfPack(param1:ConfigPaymentPackDTO) : String
      {
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         if(!_loc5_)
         {
            if(param1.type == ServerPaymentPackConst.CURRENCY)
            {
            }
            addr93:
            §§push(0);
            if(!(_loc5_ && CityTreasuryProxy))
            {
               var _loc3_:* = §§pop();
               if(_loc6_ || _loc3_)
               {
                  var _loc4_:* = param1.configTags;
                  loop0:
                  while(true)
                  {
                     §§push(§§hasnext(_loc4_,_loc3_));
                     if(!_loc5_)
                     {
                        while(true)
                        {
                           if(§§pop())
                           {
                              _loc2_ = §§nextvalue(_loc3_,_loc4_);
                              if(!_loc5_)
                              {
                                 if(starterPackCategories.indexOf(_loc2_.tagName) != -1)
                                 {
                                    if(!(_loc5_ && Boolean(_loc2_)))
                                    {
                                       return _loc2_.tagName;
                                    }
                                 }
                              }
                              continue loop0;
                           }
                           if(!(_loc5_ && CityTreasuryProxy))
                           {
                              if(_loc6_)
                              {
                                 addr159:
                                 if(_loc6_ || Boolean(_loc2_))
                                 {
                                    §§push(Boolean(param1.goods));
                                    if(!(_loc5_ && Boolean(param1)))
                                    {
                                       §§push(§§pop());
                                       if(_loc6_)
                                       {
                                          if(§§pop())
                                          {
                                             if(_loc6_)
                                             {
                                                §§pop();
                                                if(!(_loc5_ && Boolean(param1)))
                                                {
                                                   §§push(param1.goods.length > 0);
                                                   if(_loc6_)
                                                   {
                                                   }
                                                   addr274:
                                                   §§pop();
                                                   if(_loc6_)
                                                   {
                                                      addr282:
                                                      if(param1.resources.length > 0)
                                                      {
                                                         if(_loc5_)
                                                         {
                                                         }
                                                      }
                                                      §§goto(addr316);
                                                   }
                                                }
                                                addr259:
                                                §§goto(addr316);
                                             }
                                          }
                                          if(§§pop())
                                          {
                                             if(_loc6_ || _loc3_)
                                             {
                                                §§push(0);
                                             }
                                          }
                                          else
                                          {
                                             §§push(Boolean(param1.resources));
                                             if(_loc5_ && CityTreasuryProxy)
                                             {
                                             }
                                             §§goto(addr274);
                                          }
                                          addr316:
                                          return "";
                                       }
                                       addr271:
                                       if(§§pop())
                                       {
                                          if(!_loc5_)
                                          {
                                             §§goto(addr274);
                                          }
                                       }
                                       §§goto(addr282);
                                    }
                                    §§goto(addr271);
                                    §§push(§§pop());
                                 }
                                 if(resourceCategories.indexOf(param1.resources[0].resourceConfig.type) != -1)
                                 {
                                    if(_loc6_ || Boolean(param1))
                                    {
                                       return param1.resources[0].resourceConfig.type;
                                    }
                                 }
                                 §§goto(addr282);
                              }
                              addr251:
                              if(!(_loc5_ && Boolean(param1)))
                              {
                                 §§goto(addr259);
                              }
                              §§goto(addr282);
                           }
                           §§goto(addr251);
                        }
                        addr141:
                     }
                     break;
                  }
                  loop1:
                  while(true)
                  {
                     if(§§pop())
                     {
                        _loc2_ = §§nextvalue(_loc3_,_loc4_);
                        if(_loc6_ || Boolean(_loc2_))
                        {
                           if(goodCategories.indexOf(_loc2_.tagName) != -1)
                           {
                              if(!_loc5_)
                              {
                                 break;
                              }
                           }
                           while(true)
                           {
                              continue loop1;
                           }
                           addr248:
                        }
                        break;
                     }
                     §§goto(addr250);
                  }
                  return _loc2_.tagName;
               }
               addr215:
               _loc4_ = param1.goods[0].goodConfig.tagConfigs;
               §§goto(addr248);
            }
            _loc3_ = §§pop();
            if(!(_loc5_ && Boolean(param1)))
            {
               §§goto(addr215);
            }
            §§goto(addr251);
         }
         _loc3_ = 0;
         _loc4_ = param1.configTags;
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(_loc6_ || CityTreasuryProxy)
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc3_,_loc4_);
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     §§push(_loc2_.tagName);
                     if(!_loc5_)
                     {
                        if(§§pop() != ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK)
                        {
                           continue;
                        }
                        if(_loc5_ && Boolean(_loc2_))
                        {
                           continue;
                        }
                        return ServerResConst.RESOURCE_REALCURRENCY;
                     }
                  }
                  continue;
               }
               if(_loc6_ || CityTreasuryProxy)
               {
                  if(_loc6_ || Boolean(_loc3_))
                  {
                     if(!(_loc5_ && Boolean(_loc3_)))
                     {
                        §§goto(addr93);
                     }
                     §§goto(addr282);
                  }
                  §§goto(addr159);
               }
               §§goto(addr250);
            }
            break;
         }
         §§goto(addr141);
      }
      
      public static function configToCategory(param1:ConfigPaymentPackDTO) : String
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc2_:ConfigTagDTO = null;
         if(!(_loc6_ && Boolean(param1)))
         {
            if(param1.type == ServerPaymentPackConst.CURRENCY)
            {
            }
            addr88:
            var _loc3_:int = 0;
            if(_loc7_)
            {
               var _loc4_:* = param1.configTags;
               loop0:
               while(true)
               {
                  §§push(§§hasnext(_loc4_,_loc3_));
                  addr360:
                  while(true)
                  {
                     if(!§§pop())
                     {
                        break loop0;
                     }
                     _loc2_ = §§nextvalue(_loc3_,_loc4_);
                     if(!(_loc6_ && Boolean(param1)))
                     {
                        §§push(_loc2_.tagName);
                        while(true)
                        {
                           var _loc5_:* = §§pop();
                           if(_loc7_ || Boolean(param1))
                           {
                              §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                              if(!(_loc6_ && CityTreasuryProxy))
                              {
                                 §§push(_loc5_);
                                 if(!_loc6_)
                                 {
                                    if(§§pop() === §§pop())
                                    {
                                       if(!(_loc6_ && Boolean(_loc2_)))
                                       {
                                          §§push(0);
                                          if(_loc6_ && Boolean(_loc3_))
                                          {
                                          }
                                       }
                                       else
                                       {
                                          addr276:
                                          §§push(3);
                                          if(_loc7_ || Boolean(_loc3_))
                                          {
                                          }
                                       }
                                    }
                                    else
                                    {
                                       §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                                       if(_loc7_)
                                       {
                                          §§push(_loc5_);
                                          if(_loc7_ || Boolean(_loc3_))
                                          {
                                          }
                                          addr268:
                                          if(§§pop() === §§pop())
                                          {
                                             if(!(_loc6_ && CityTreasuryProxy))
                                             {
                                                §§goto(addr276);
                                             }
                                             else
                                             {
                                                addr305:
                                                §§push(4);
                                                if(_loc7_)
                                                {
                                                   addr308:
                                                }
                                             }
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                                             if(!(_loc6_ && CityTreasuryProxy))
                                             {
                                                addr294:
                                                §§push(_loc5_);
                                                if(!(_loc6_ && Boolean(_loc2_)))
                                                {
                                                   addr302:
                                                   if(§§pop() === §§pop())
                                                   {
                                                      if(!_loc6_)
                                                      {
                                                         §§goto(addr305);
                                                      }
                                                   }
                                                   else
                                                   {
                                                      §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_GAMBLING);
                                                      if(_loc7_)
                                                      {
                                                         addr313:
                                                         §§push(_loc5_);
                                                         if(_loc7_)
                                                         {
                                                         }
                                                         addr343:
                                                         if(§§pop() === §§pop())
                                                         {
                                                            addr344:
                                                            §§push(6);
                                                            if(_loc7_ || Boolean(_loc2_))
                                                            {
                                                            }
                                                         }
                                                         else
                                                         {
                                                            §§push(7);
                                                         }
                                                      }
                                                   }
                                                }
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc6_ && Boolean(_loc2_))
                                                   {
                                                   }
                                                }
                                                else
                                                {
                                                   §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR);
                                                }
                                                §§goto(addr344);
                                             }
                                             §§goto(addr343);
                                             §§push(_loc5_);
                                          }
                                       }
                                    }
                                    §§goto(addr357);
                                 }
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc7_ || Boolean(_loc3_))
                                    {
                                       §§push(1);
                                       if(!(_loc7_ || CityTreasuryProxy))
                                       {
                                          §§goto(addr308);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr276);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                                    if(_loc6_ && CityTreasuryProxy)
                                    {
                                    }
                                    §§goto(addr313);
                                 }
                                 §§goto(addr357);
                              }
                              §§push(_loc5_);
                              if(_loc7_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc7_)
                                    {
                                       §§push(2);
                                       if(!_loc7_)
                                       {
                                          §§goto(addr308);
                                       }
                                    }
                                    else
                                    {
                                       §§goto(addr305);
                                    }
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                                    if(!(_loc6_ && Boolean(_loc2_)))
                                    {
                                       §§push(_loc5_);
                                       if(!_loc6_)
                                       {
                                          §§goto(addr268);
                                       }
                                       §§goto(addr302);
                                    }
                                    §§goto(addr294);
                                 }
                                 §§goto(addr357);
                              }
                              §§goto(addr294);
                           }
                           §§push(5);
                           if(_loc7_ || Boolean(_loc2_))
                           {
                           }
                           §§goto(addr357);
                        }
                        return §§pop();
                        addr164:
                     }
                     while(true)
                     {
                        §§push(CityTreasuryProxy.PAYMENT_CATEGORY_EXTERNAL);
                        if(_loc6_ && Boolean(param1))
                        {
                           §§goto(addr164);
                        }
                        addr357:
                        switch(§§pop())
                        {
                           case 0:
                              §§push(CityTreasuryProxy.PAYMENT_CATEGORY_REAL_CURRENCY);
                              if(!(_loc6_ && Boolean(_loc3_)))
                              {
                                 return §§pop();
                              }
                              break;
                           case 1:
                           case 2:
                           case 3:
                           case 4:
                           case 5:
                              §§push(CityTreasuryProxy.PAYMENT_CATEGORY_STARTER);
                              if(_loc7_)
                              {
                                 break loop1;
                              }
                              break;
                           case 6:
                           default:
                              continue loop0;
                        }
                        return §§pop();
                     }
                  }
               }
               addr361:
            }
            return "";
            addr362:
         }
         _loc3_ = 0;
         _loc4_ = param1.configTags;
         while(true)
         {
            §§push(§§hasnext(_loc4_,_loc3_));
            if(!(_loc6_ && Boolean(param1)))
            {
               if(§§pop())
               {
                  _loc2_ = §§nextvalue(_loc3_,_loc4_);
                  if(_loc7_)
                  {
                     §§push(_loc2_.tagName);
                     if(_loc7_ || Boolean(_loc2_))
                     {
                        if(§§pop() != ServerResConst.RESOURCE_REALCURRENCY)
                        {
                           continue;
                        }
                        if(!_loc7_)
                        {
                           continue;
                        }
                        return CityTreasuryProxy.PAYMENT_CATEGORY_REAL_CURRENCY;
                     }
                  }
                  continue;
               }
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(_loc7_)
                  {
                     if(_loc7_ || Boolean(param1))
                     {
                     }
                     §§goto(addr88);
                  }
                  §§goto(addr362);
               }
               §§goto(addr361);
            }
            break;
         }
         §§goto(addr360);
      }
      
      override public function onRegister() : void
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc5_:ConfigPaymentPackUpsellingDTO = null;
         if(_loc10_ || _loc2_)
         {
            super.onRegister();
         }
         var _loc1_:FlashVarsProxy = facade.retrieveProxy(FlashVarsProxy.NAME) as FlashVarsProxy;
         §§push(_loc1_.paymentURL);
         if(!(_loc11_ && Boolean(_loc1_)))
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         if(!(_loc11_ && _loc3_))
         {
            this._starterPackPaymentHelper = new PaymentRequestHelper();
            if(_loc11_ && _loc2_)
            {
            }
            §§goto(addr96);
         }
         this._starterPackPaymentHelper.requestPacksFromPayment(this.allStarterPacks,PAYMENT_CATEGORY_STARTER,_loc2_);
         if(_loc10_)
         {
            this._realCurrencyPackPaymentHelper = new PaymentRequestHelper();
            if(!_loc11_)
            {
               this._realCurrencyPackPaymentHelper.requestPacksFromPayment(this.allRealCurrencyPacks,PAYMENT_CATEGORY_REAL_CURRENCY,_loc2_);
               if(_loc10_)
               {
                  addr96:
                  this._rentCollectorPaymentHelper = new PaymentRequestHelper();
                  if(_loc10_ || Boolean(_loc1_))
                  {
                     addr107:
                     this._rentCollectorPaymentHelper.requestPacksFromPayment(this.allExternalRentCollectorPacks,PAYMENT_CATEGORY_EXTERNAL,_loc2_);
                     if(!(_loc11_ && Boolean(_loc1_)))
                     {
                        addr121:
                        this._upsellPackPaymentHelper = new PaymentRequestHelper();
                     }
                  }
                  var _loc3_:Vector.<ConfigPaymentPackUpsellingDTO> = new Vector.<ConfigPaymentPackUpsellingDTO>();
                  for each(_loc4_ in this.configProxy.config.paymentPacks)
                  {
                     if(_loc10_)
                     {
                        var _loc8_:int = 0;
                        if(!(_loc11_ && Boolean(_loc3_)))
                        {
                           for each(_loc5_ in _loc4_.upsellPackages)
                           {
                              if(!_loc11_)
                              {
                                 _loc3_.push(_loc5_);
                              }
                           }
                        }
                     }
                  }
                  if(_loc10_)
                  {
                     this._upsellPackPaymentHelper.requestUpsellPacksFromPayment(_loc3_,PAYMENT_CATEGORY_DEFAULT,_loc2_);
                  }
                  return;
               }
            }
            §§goto(addr121);
         }
         §§goto(addr107);
      }
      
      public function getCityTreasuryContentVo(param1:int, param2:int = 0, param3:int = 0, param4:String = "") : CityTreasuryTabVo
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         §§push(param1);
         if(!(_loc6_ && Boolean(param3)))
         {
            var _loc5_:* = §§pop();
            if(_loc7_)
            {
               §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
               if(_loc7_)
               {
                  §§push(_loc5_);
                  if(_loc7_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(_loc7_ || Boolean(param1))
                        {
                           §§push(0);
                           if(_loc7_)
                           {
                           }
                        }
                        else
                        {
                           addr115:
                           §§push(1);
                           if(_loc6_ && Boolean(param2))
                           {
                           }
                        }
                        addr128:
                        §§push(_loc5_);
                        if(!(_loc6_ && Boolean(param1)))
                        {
                           addr136:
                           if(§§pop() === §§pop())
                           {
                              if(!(_loc6_ && Boolean(param1)))
                              {
                                 addr144:
                                 §§push(2);
                                 if(_loc7_ || Boolean(this))
                                 {
                                 }
                              }
                           }
                           else
                           {
                              §§push(CityTreasuryTabProxy.SPECIALS_TAB_INDEX);
                              if(!_loc6_)
                              {
                                 addr164:
                                 §§push(_loc5_);
                              }
                           }
                        }
                        if(§§pop() !== §§pop())
                        {
                           §§push(4);
                        }
                     }
                     else
                     {
                        §§push(CityTreasuryTabProxy.GOODS_TAB_INDEX);
                        if(_loc7_)
                        {
                           §§push(_loc5_);
                           if(_loc6_)
                           {
                           }
                           §§goto(addr136);
                        }
                     }
                  }
                  if(§§pop() === §§pop())
                  {
                     if(!(_loc6_ && Boolean(this)))
                     {
                        §§goto(addr115);
                     }
                     §§goto(addr144);
                  }
                  else
                  {
                     §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                     if(_loc7_)
                     {
                        §§goto(addr128);
                     }
                  }
                  §§goto(addr164);
               }
               addr179:
            }
            §§push(3);
            if(!(_loc6_ && Boolean(param1)))
            {
               §§goto(addr136);
            }
            §§goto(addr179);
         }
         switch(§§pop())
         {
            case 0:
               return this.createCurrencyTabVo(new CityTreasuryTabVo(param2,param3));
            case 1:
               return this.createGoodContentVo(new CityTreasuryTabVo(param2,param3));
            case 2:
               return this.createPackContentVo(new CityTreasuryTabVo(param2,param3));
            case 3:
               return this.createSpecialContentVo(new CityTreasuryTabVo(param2,param3),param4);
            default:
               return null;
         }
      }
      
      public function getCategoryIndexByTabAndCategory(param1:int, param2:String) : int
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         §§push(param1);
         if(_loc5_)
         {
            var _loc3_:* = §§pop();
            if(!(_loc4_ && Boolean(param1)))
            {
               §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
               if(_loc5_ || Boolean(param2))
               {
                  §§push(_loc3_);
                  if(!_loc4_)
                  {
                     if(§§pop() === §§pop())
                     {
                        if(!_loc4_)
                        {
                           §§push(0);
                           if(_loc5_ || Boolean(param1))
                           {
                           }
                        }
                        else
                        {
                           addr153:
                           §§push(2);
                           if(_loc4_ && Boolean(this))
                           {
                           }
                        }
                     }
                     else
                     {
                        §§push(CityTreasuryTabProxy.GOODS_TAB_INDEX);
                        if(_loc5_)
                        {
                           §§push(_loc3_);
                           if(_loc5_ || Boolean(this))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(_loc4_ && Boolean(param1))
                                 {
                                 }
                                 addr180:
                                 §§push(3);
                                 if(_loc5_)
                                 {
                                 }
                              }
                              else
                              {
                                 §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                                 if(!_loc4_)
                                 {
                                    §§push(_loc3_);
                                    if(_loc5_ || Boolean(param2))
                                    {
                                    }
                                    addr179:
                                    if(§§pop() === §§pop())
                                    {
                                       §§goto(addr180);
                                    }
                                    else
                                    {
                                       §§push(4);
                                    }
                                 }
                              }
                              addr178:
                              §§goto(addr179);
                              §§push(_loc3_);
                           }
                        }
                     }
                  }
                  if(§§pop() === §§pop())
                  {
                     if(_loc5_ || _loc3_)
                     {
                        §§goto(addr153);
                     }
                     else
                     {
                        §§goto(addr180);
                     }
                  }
                  else
                  {
                     §§push(CityTreasuryTabProxy.SPECIALS_TAB_INDEX);
                     if(_loc5_ || Boolean(param2))
                     {
                        §§goto(addr178);
                     }
                  }
               }
               §§goto(addr188);
            }
            §§push(1);
            if(_loc4_)
            {
               §§goto(addr178);
            }
            §§goto(addr188);
         }
         switch(§§pop())
         {
            case 0:
               return Math.max(resourceCategories.indexOf(param2),0);
            case 1:
               return Math.max(goodCategories.indexOf(param2),0);
            case 2:
               return Math.max(starterPackCategories.indexOf(param2),0);
            case 3:
               return Math.max(specialCategories.indexOf(param2),0);
            default:
               addr188:
               if(_loc5_ || Boolean(param2))
               {
               }
               return §§pop();
               §§push(0);
         }
      }
      
      public function getFirstInternalPackIndexByCategoryAndContent(param1:String, param2:String) : int
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc3_:Vector.<ConfigPaymentPackDTO> = null;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc5_:ConfigOutputDTO = null;
         var _loc6_:ConfigOutputDTO = null;
         if(_loc11_)
         {
            if(resourceCategories.indexOf(param1) != -1)
            {
               if(!(_loc12_ && Boolean(_loc3_)))
               {
                  _loc3_ = this.gatherPacks(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                  if(_loc11_)
                  {
                  }
                  §§goto(addr63);
               }
            }
            else if(goodCategories.indexOf(param1) != -1)
            {
            }
            §§goto(addr59);
         }
         _loc3_ = this.gatherPacks(ServerTagConstants.CLIENT_ITEM_REBUY_PACK);
         addr59:
         if(_loc3_.length > 0)
         {
            §§goto(addr63);
         }
         addr63:
         _loc3_ = this.getPacksByCategory(_loc3_,param1);
         loop0:
         for each(_loc4_ in _loc3_)
         {
            if(_loc12_ && Boolean(this))
            {
               continue;
            }
            §§push(0);
            if(!_loc12_)
            {
               var _loc9_:* = §§pop();
               if(_loc11_ || Boolean(param2))
               {
                  var _loc10_:* = _loc4_.goods;
                  while(true)
                  {
                     §§push(§§hasnext(_loc10_,_loc9_));
                     if(!(_loc12_ && Boolean(param2)))
                     {
                        if(§§pop())
                        {
                           _loc5_ = §§nextvalue(_loc9_,_loc10_);
                           §§push(_loc5_.goodConfig);
                           if(_loc12_ && Boolean(param1))
                           {
                              if(!§§pop().isTaggedGoodByTagName(param2))
                              {
                                 continue;
                              }
                              if(_loc12_ && Boolean(param1))
                              {
                                 continue;
                              }
                              addr146:
                           }
                           if(§§pop())
                           {
                              §§goto(addr146);
                           }
                           continue;
                           if(!(_loc12_ && Boolean(this)))
                           {
                              §§push(_loc5_.goodConfig);
                           }
                           return _loc3_.indexOf(_loc4_);
                        }
                        if(_loc11_)
                        {
                           if(_loc11_)
                           {
                           }
                           addr220:
                           continue loop0;
                        }
                        addr219:
                        §§goto(addr220);
                     }
                     break;
                  }
                  loop2:
                  while(§§pop())
                  {
                     _loc6_ = §§nextvalue(_loc9_,_loc10_);
                     §§push(_loc6_.resourceConfig);
                     if(!_loc12_)
                     {
                        addr217:
                        if(§§pop())
                        {
                           if(_loc11_ || Boolean(param1))
                           {
                              §§push(_loc6_.resourceConfig);
                           }
                        }
                        while(true)
                        {
                           continue loop2;
                        }
                        addr217:
                     }
                     if(§§pop().type == param2)
                     {
                        if(_loc11_)
                        {
                           return _loc3_.indexOf(_loc4_);
                        }
                     }
                     §§goto(addr217);
                  }
                  §§goto(addr219);
               }
               if(!(_loc11_ || Boolean(param2)))
               {
                  continue;
               }
               §§push(0);
            }
            _loc9_ = §§pop();
            if(_loc11_)
            {
               _loc10_ = _loc4_.resources;
               §§goto(addr217);
            }
            §§goto(addr220);
         }
         return 0;
      }
      
      private function createCurrencyTabVo(param1:CityTreasuryTabVo) : CityTreasuryTabVo
      {
         var _loc15_:Boolean = false;
         var _loc16_:Boolean = true;
         var _loc4_:CityTreasuryCategoryVo = null;
         var _loc5_:CategoryMenuListVo = null;
         var _loc6_:ICityTreasuryContentVo = null;
         var _loc7_:CityTreasuryInternalPackVo = null;
         var _loc8_:CityTreasuryRealCurrencyPackVo = null;
         var _loc10_:String = null;
         var _loc11_:* = null;
         var _loc2_:Vector.<ConfigPaymentPackDTO> = this.gatherPacks(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
         var _loc3_:Vector.<CityTreasuryCategoryVo> = new Vector.<CityTreasuryCategoryVo>();
         var _loc9_:int = 0;
         loop0:
         for each(_loc10_ in resourceCategories)
         {
            _loc4_ = new CityTreasuryCategoryVo();
            _loc4_.currentRCStock = this.resourceProxy.realCurrency;
            _loc5_ = new CategoryMenuListVo();
            if(_loc16_ || Boolean(_loc3_))
            {
               §§push(this.getIcon(CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc9_));
               if(_loc16_ || Boolean(this))
               {
                  §§push(§§pop());
                  if(_loc16_ || Boolean(this))
                  {
                     _loc11_ = §§pop();
                     §§push(_loc11_);
                     if(_loc15_)
                     {
                     }
                     loop1:
                     while(true)
                     {
                        var _loc14_:* = §§pop();
                        if(_loc16_ || Boolean(_loc3_))
                        {
                           §§push(ServerResConst.RESOURCE_REALCURRENCY);
                           if(_loc16_)
                           {
                              §§push(_loc14_);
                              if(_loc16_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!(_loc15_ && Boolean(param1)))
                                    {
                                       §§push(0);
                                       if(!_loc16_)
                                       {
                                          addr484:
                                       }
                                    }
                                    addr497:
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(_loc11_);
                                          if(!_loc15_)
                                          {
                                             addr131:
                                             if(§§pop() != null)
                                             {
                                                _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc11_);
                                                if(_loc16_)
                                                {
                                                }
                                                break;
                                             }
                                             if(!_loc16_)
                                             {
                                                _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.realcurrency.categoryentry");
                                                if(!_loc15_)
                                                {
                                                   §§goto(addr165);
                                                }
                                                addr135:
                                             }
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_realCurrency");
                                             if(_loc15_ && Boolean(_loc2_))
                                             {
                                             }
                                             addr165:
                                             _loc8_ = new CityTreasuryRealCurrencyPackVo();
                                             _loc8_.packs = this.getRealCurrencyPacks(_loc2_,CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc9_,_loc10_);
                                             _loc6_ = _loc8_;
                                             if(!(_loc15_ && Boolean(_loc3_)))
                                             {
                                                break;
                                             }
                                             continue loop0;
                                             addr157:
                                             break;
                                          }
                                          continue;
                                       case 1:
                                          if(_loc11_ != null)
                                          {
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc11_);
                                             if(!_loc16_)
                                             {
                                                continue loop0;
                                             }
                                             _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.virtualcurrency.categoryentry");
                                          }
                                          if(_loc16_ || Boolean(_loc3_))
                                          {
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_virtualCurrency");
                                             if(_loc15_)
                                             {
                                             }
                                             addr225:
                                             _loc7_ = new CityTreasuryInternalPackVo();
                                             _loc7_.categoryId = _loc10_;
                                             if(_loc16_ || Boolean(this))
                                             {
                                                _loc7_.packs = this.getInternalPacks(_loc2_,CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc9_,_loc10_);
                                             }
                                             _loc6_ = _loc7_;
                                             if(!_loc15_)
                                             {
                                                break;
                                             }
                                             addr284:
                                             _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.productionpoints.categoryentry");
                                             addr290:
                                             _loc7_ = new CityTreasuryInternalPackVo();
                                             _loc7_.categoryId = _loc10_;
                                             if(_loc16_ || Boolean(this))
                                             {
                                                _loc7_.packs = this.getInternalPacks(_loc2_,CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc9_,_loc10_);
                                             }
                                             _loc6_ = _loc7_;
                                             if(!(_loc15_ && Boolean(_loc2_)))
                                             {
                                                break;
                                             }
                                             addr365:
                                             §§push(_loc5_);
                                             §§push(this.featureProxy.isResourceUnlocked(ServerResConst.RESOURCE_EDUCATIONPOINTS));
                                             if(!(_loc15_ && Boolean(_loc2_)))
                                             {
                                                §§push(!§§pop());
                                             }
                                             §§pop().disabled = §§pop();
                                             addr380:
                                             _loc7_ = new CityTreasuryInternalPackVo();
                                             _loc7_.categoryId = _loc10_;
                                             if(_loc16_ || Boolean(_loc3_))
                                             {
                                                _loc7_.packs = this.getInternalPacks(_loc2_,CityTreasuryTabProxy.CURRENCY_TAB_INDEX,_loc9_,_loc10_);
                                             }
                                             _loc6_ = _loc7_;
                                             break;
                                          }
                                          addr514:
                                          _loc3_.push(_loc4_);
                                          if(!_loc15_)
                                          {
                                             break loop1;
                                          }
                                          continue loop0;
                                          if(!_loc15_)
                                          {
                                             §§goto(addr225);
                                          }
                                          break loop1;
                                       case 2:
                                          if(_loc11_ == null)
                                          {
                                             if(!_loc15_)
                                             {
                                                _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_productionPoints");
                                                if(_loc16_)
                                                {
                                                }
                                             }
                                             §§goto(addr284);
                                          }
                                          else
                                          {
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc11_);
                                             if(_loc16_)
                                             {
                                                §§goto(addr284);
                                             }
                                          }
                                          §§goto(addr290);
                                       case 3:
                                          if(_loc11_ == null)
                                          {
                                             if(_loc16_)
                                             {
                                                _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_educationPoints");
                                                if(_loc16_ || Boolean(param1))
                                                {
                                                }
                                                addr352:
                                                _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.educationpoints.categoryentry");
                                                if(_loc15_ && Boolean(this))
                                                {
                                                }
                                                §§goto(addr380);
                                             }
                                             §§goto(addr352);
                                          }
                                          else
                                          {
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc11_);
                                             if(_loc16_)
                                             {
                                                §§goto(addr352);
                                             }
                                          }
                                          §§goto(addr365);
                                    }
                                    _loc4_.categoryMenu = _loc5_;
                                    if(_loc16_ || Boolean(_loc2_))
                                    {
                                       _loc4_.contentVo = _loc6_;
                                       if(_loc15_)
                                       {
                                          continue loop0;
                                       }
                                    }
                                    §§goto(addr514);
                                 }
                                 else
                                 {
                                    §§push(ServerResConst.RESOURCE_VIRTUALCURRENCY);
                                    if(!(_loc15_ && Boolean(param1)))
                                    {
                                       §§push(_loc14_);
                                       if(!(_loc15_ && Boolean(_loc2_)))
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(_loc16_)
                                             {
                                             }
                                             §§goto(addr497);
                                          }
                                          else
                                          {
                                             §§push(ServerResConst.RESOURCE_PRODUCTIONPOINTS);
                                             if(_loc16_)
                                             {
                                             }
                                             addr487:
                                             §§push(_loc14_);
                                          }
                                       }
                                       addr478:
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc16_)
                                          {
                                             §§push(2);
                                             if(!_loc15_)
                                             {
                                                §§goto(addr484);
                                             }
                                             else
                                             {
                                                addr492:
                                             }
                                          }
                                          §§goto(addr497);
                                       }
                                       else
                                       {
                                          §§goto(addr487);
                                          §§push(ServerResConst.RESOURCE_EDUCATIONPOINTS);
                                       }
                                    }
                                 }
                                 addr489:
                                 §§push(3);
                                 if(_loc16_)
                                 {
                                    §§goto(addr492);
                                 }
                                 §§goto(addr497);
                              }
                              addr488:
                              if(§§pop() === §§pop())
                              {
                                 §§goto(addr489);
                              }
                              else
                              {
                                 §§push(4);
                              }
                              §§goto(addr497);
                           }
                           §§push(_loc14_);
                           if(_loc16_ || Boolean(this))
                           {
                              §§goto(addr478);
                           }
                           §§goto(addr488);
                        }
                        §§push(1);
                        if(_loc15_ && Boolean(this))
                        {
                           §§goto(addr492);
                        }
                        §§goto(addr497);
                     }
                     _loc9_++;
                     continue;
                     addr410:
                  }
                  addr121:
                  _loc11_ = §§pop() + "_small";
                  if(_loc16_)
                  {
                     §§goto(addr410);
                     §§push(_loc10_);
                     addr126:
                  }
                  §§goto(addr135);
               }
               if(§§pop())
               {
                  if(_loc16_ || Boolean(param1))
                  {
                  }
                  §§goto(addr157);
               }
               §§goto(addr126);
            }
            §§push(_loc11_);
            if(!(_loc15_ && Boolean(param1)))
            {
               §§goto(addr121);
            }
            §§goto(addr131);
         }
         if(_loc16_)
         {
            param1.categories = _loc3_;
            if(_loc16_ || Boolean(param1))
            {
            }
            §§goto(addr549);
         }
         param1.flavourText = LocaUtils.getString("rcl.booklayer.currencyrebuy","rcl.booklayer.currencyrebuy.layer.flavor");
         addr549:
         return param1;
      }
      
      private function createGoodContentVo(param1:CityTreasuryTabVo) : CityTreasuryTabVo
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc4_:CityTreasuryCategoryVo = null;
         var _loc5_:CategoryMenuListVo = null;
         var _loc6_:CityTreasuryInternalPackVo = null;
         var _loc8_:String = null;
         var _loc9_:* = null;
         var _loc2_:Vector.<ConfigPaymentPackDTO> = this.gatherPacks(ServerTagConstants.CLIENT_ITEM_REBUY_PACK);
         var _loc3_:Vector.<CityTreasuryCategoryVo> = new Vector.<CityTreasuryCategoryVo>();
         var _loc7_:int = 0;
         for each(_loc8_ in goodCategories)
         {
            _loc4_ = new CityTreasuryCategoryVo();
            _loc4_.currentRCStock = this.resourceProxy.realCurrency;
            _loc5_ = new CategoryMenuListVo();
            _loc6_ = new CityTreasuryInternalPackVo();
            _loc6_.categoryId = _loc8_;
            if(_loc14_ || Boolean(_loc2_))
            {
               _loc6_.packs = this.getInternalPacks(_loc2_,CityTreasuryTabProxy.GOODS_TAB_INDEX,_loc7_,_loc8_);
               if(_loc14_ || Boolean(_loc2_))
               {
                  §§push(this.getIcon(CityTreasuryTabProxy.GOODS_TAB_INDEX,_loc7_));
                  if(_loc14_)
                  {
                     §§push(§§pop());
                     if(!_loc13_)
                     {
                        _loc9_ = §§pop();
                        if(_loc14_ || Boolean(_loc3_))
                        {
                           _loc7_++;
                           if(_loc14_)
                           {
                              §§push(_loc9_);
                              if(_loc13_ && Boolean(_loc2_))
                              {
                              }
                              addr297:
                              §§push(null);
                              if(_loc14_ || Boolean(param1))
                              {
                                 addr305:
                                 if(§§pop() == §§pop())
                                 {
                                    if(!_loc13_)
                                    {
                                       _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_wheel_token");
                                       if(!(_loc13_ && Boolean(_loc2_)))
                                       {
                                          addr335:
                                          _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.goodrebuy","rcl.booklayer.goodrebuy.category.wheelToken");
                                          if(!(_loc13_ && Boolean(_loc2_)))
                                          {
                                             addr348:
                                          }
                                       }
                                       addr487:
                                       _loc4_.categoryMenu = _loc5_;
                                       if(_loc13_ && Boolean(_loc2_))
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                    if(!(_loc13_ && Boolean(_loc2_)))
                                    {
                                       §§goto(addr335);
                                    }
                                    §§goto(addr487);
                                 }
                              }
                              else
                              {
                                 addr354:
                                 if(§§pop() == §§pop())
                                 {
                                    if(!_loc13_)
                                    {
                                       addr357:
                                       _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_granite");
                                       if(_loc13_)
                                       {
                                       }
                                    }
                                 }
                                 else
                                 {
                                    _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                    if(!(_loc14_ || Boolean(_loc2_)))
                                    {
                                       continue;
                                    }
                                 }
                                 _loc5_.categoryName = LocaUtils.getString("rcl.goods.goodname","rcl.goods.goodname.60006");
                                 if(_loc13_)
                                 {
                                    continue;
                                 }
                              }
                              addr387:
                              §§goto(addr487);
                           }
                           addr497:
                           _loc4_.contentVo = _loc6_;
                           if(_loc13_ && Boolean(param1))
                           {
                              continue;
                           }
                        }
                     }
                     if(§§pop())
                     {
                        if(_loc14_ || Boolean(_loc3_))
                        {
                           §§push(_loc9_);
                           if(_loc14_ || Boolean(_loc3_))
                           {
                              _loc9_ = §§pop() + "_small";
                              if(_loc13_)
                              {
                              }
                              §§goto(addr487);
                           }
                        }
                        addr196:
                        _loc5_.categoryName = LocaUtils.getString("rcl.goods.goodname","rcl.goods.goodname.60021");
                        if(!(_loc13_ && Boolean(_loc3_)))
                        {
                           addr209:
                           §§push(_loc5_);
                           §§push(this.featureProxy.residentChangeUnlocked);
                           if(!(_loc13_ && Boolean(_loc2_)))
                           {
                              §§push(!§§pop());
                           }
                           §§pop().disabled = §§pop();
                           if(_loc14_)
                           {
                              §§goto(addr487);
                           }
                           else
                           {
                              §§goto(addr335);
                           }
                        }
                     }
                     §§push(_loc8_);
                     loop1:
                     while(true)
                     {
                        var _loc12_:* = §§pop();
                        if(_loc14_ || Boolean(_loc3_))
                        {
                           §§push(ServerTagConstants.GOOD_KEY);
                           if(!(_loc13_ && Boolean(this)))
                           {
                              §§push(_loc12_);
                              if(_loc14_ || Boolean(this))
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(_loc14_ || Boolean(_loc3_))
                                    {
                                       §§push(0);
                                       if(!_loc14_)
                                       {
                                          addr441:
                                       }
                                    }
                                    addr478:
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(_loc9_);
                                          if(!_loc13_)
                                          {
                                             §§push(null);
                                             if(!(_loc13_ && Boolean(_loc2_)))
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!(_loc13_ && Boolean(this)))
                                                   {
                                                      _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_key");
                                                      if(!(_loc13_ && Boolean(_loc3_)))
                                                      {
                                                         §§goto(addr196);
                                                      }
                                                      else
                                                      {
                                                         §§goto(addr387);
                                                      }
                                                   }
                                                   break loop1;
                                                }
                                                _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                                if(!(_loc13_ && Boolean(_loc3_)))
                                                {
                                                   §§goto(addr196);
                                                }
                                                §§goto(addr209);
                                             }
                                             §§goto(addr335);
                                          }
                                          addr242:
                                          if(§§pop() == §§pop())
                                          {
                                             if(_loc13_ && Boolean(_loc3_))
                                             {
                                                §§goto(addr357);
                                             }
                                          }
                                          else
                                          {
                                             _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                             if(_loc13_ && Boolean(_loc3_))
                                             {
                                                §§goto(addr335);
                                             }
                                             §§goto(addr348);
                                          }
                                          _loc5_.categoryName = LocaUtils.getString("rcl.goods.goodname","rcl.goods.goodname.60027");
                                          if(!_loc13_)
                                          {
                                             break;
                                          }
                                          §§goto(addr348);
                                          break;
                                       case 1:
                                          §§push(_loc9_);
                                          if(!(_loc14_ || Boolean(param1)))
                                          {
                                             addr353:
                                             §§goto(addr354);
                                             §§push(null);
                                          }
                                          §§goto(addr354);
                                       case 2:
                                          §§push(_loc9_);
                                          if(!_loc13_)
                                          {
                                             §§goto(addr297);
                                          }
                                          else
                                          {
                                             §§goto(addr353);
                                          }
                                       case 3:
                                          §§push(_loc9_);
                                          if(_loc13_)
                                          {
                                             continue;
                                          }
                                          §§goto(addr353);
                                    }
                                    §§goto(addr487);
                                 }
                                 else
                                 {
                                    §§push(ServerTagConstants.GOOD_DEXTRO);
                                    if(!_loc13_)
                                    {
                                       §§push(_loc12_);
                                       if(_loc14_)
                                       {
                                          if(§§pop() === §§pop())
                                          {
                                             if(!_loc13_)
                                             {
                                                §§push(1);
                                                if(_loc14_)
                                                {
                                                   §§goto(addr441);
                                                }
                                                else
                                                {
                                                   addr473:
                                                }
                                             }
                                             §§goto(addr478);
                                          }
                                          else
                                          {
                                             §§push(ServerTagConstants.CLIENT_GOOD_WHEEL_TOKEN);
                                             if(_loc14_ || Boolean(_loc3_))
                                             {
                                             }
                                          }
                                       }
                                       addr459:
                                       if(§§pop() === §§pop())
                                       {
                                          if(!_loc13_)
                                          {
                                             §§push(2);
                                             if(!_loc14_)
                                             {
                                                §§goto(addr473);
                                             }
                                          }
                                          §§goto(addr478);
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.CLIENT_GOOD_GRANITE);
                                       }
                                    }
                                    §§push(_loc12_);
                                 }
                              }
                              addr469:
                              if(§§pop() !== §§pop())
                              {
                                 §§push(4);
                              }
                              §§goto(addr478);
                           }
                           §§push(_loc12_);
                           if(!(_loc13_ && Boolean(_loc3_)))
                           {
                              §§goto(addr459);
                           }
                           §§goto(addr469);
                        }
                        §§push(3);
                        if(_loc14_)
                        {
                           §§goto(addr473);
                        }
                        §§goto(addr478);
                     }
                  }
                  §§push(null);
                  if(!(_loc13_ && Boolean(_loc2_)))
                  {
                     §§goto(addr242);
                  }
                  else
                  {
                     §§goto(addr305);
                  }
               }
               _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_dextro");
               if(_loc14_ || Boolean(_loc3_))
               {
               }
               §§goto(addr242);
            }
            _loc3_.push(_loc4_);
         }
         if(!_loc13_)
         {
            param1.categories = _loc3_;
            if(_loc13_)
            {
            }
            §§goto(addr534);
         }
         param1.flavourText = LocaUtils.getString("rcl.booklayer.goodrebuy","rcl.booklayer.goodrebuy.layer.flavor");
         addr534:
         return param1;
      }
      
      private function createPackContentVo(param1:CityTreasuryTabVo) : CityTreasuryTabVo
      {
         var _loc17_:Boolean = true;
         var _loc18_:Boolean = false;
         var _loc3_:CityTreasuryCategoryVo = null;
         var _loc4_:CategoryMenuListVo = null;
         var _loc5_:CityTreasuryExternalPackVo = null;
         var _loc6_:ExternalPaymentPackInfoVo = null;
         var _loc8_:String = null;
         var _loc9_:* = null;
         var _loc10_:PlayerPaymentUpsellDTO = null;
         var _loc11_:* = null;
         var _loc12_:ConfigPaymentPackUpsellingDTO = null;
         var _loc2_:Vector.<CityTreasuryCategoryVo> = new Vector.<CityTreasuryCategoryVo>();
         var _loc7_:int = 0;
         loop0:
         for each(_loc8_ in starterPackCategories)
         {
            _loc3_ = new CityTreasuryCategoryVo();
            if(!(_loc18_ && Boolean(_loc2_)))
            {
               _loc3_.currentRCStock = this.resourceProxy.realCurrency;
            }
            _loc4_ = new CategoryMenuListVo();
            _loc5_ = new CityTreasuryExternalPackVo();
            if(_loc17_ || Boolean(_loc3_))
            {
               §§push(this.getIcon(CityTreasuryTabProxy.PACKS_TAB_INDEX,_loc7_));
               if(!_loc18_)
               {
                  §§push(§§pop());
                  if(_loc18_)
                  {
                  }
                  addr331:
                  _loc9_ = §§pop() + "_small";
                  if(!_loc18_)
                  {
                     §§push(_loc8_);
                     loop1:
                     while(true)
                     {
                        var _loc15_:* = §§pop();
                        if(!(_loc18_ && Boolean(_loc2_)))
                        {
                           §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STARTER);
                           if(!_loc18_)
                           {
                              §§push(_loc15_);
                              if(!_loc18_)
                              {
                                 if(§§pop() === §§pop())
                                 {
                                    if(!_loc18_)
                                    {
                                       §§push(0);
                                       if(!(_loc17_ || Boolean(param1)))
                                       {
                                          addr654:
                                       }
                                    }
                                    addr686:
                                    switch(§§pop())
                                    {
                                       case 0:
                                          §§push(_loc9_);
                                          if(_loc17_ || Boolean(this))
                                          {
                                             §§push(null);
                                             if(_loc17_)
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   if(_loc17_)
                                                   {
                                                      _loc4_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_starterPack");
                                                      if(_loc17_)
                                                      {
                                                         addr376:
                                                         _loc4_.categoryName = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.starter.categoryentry");
                                                         if(_loc17_ || Boolean(_loc3_))
                                                         {
                                                            addr389:
                                                            break;
                                                         }
                                                         addr360:
                                                      }
                                                   }
                                                }
                                                else
                                                {
                                                   _loc4_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                                   if(_loc17_)
                                                   {
                                                      §§goto(addr376);
                                                   }
                                                }
                                                addr568:
                                                _loc4_.categoryName = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.gambling.categoryentry");
                                                if(!(_loc18_ && Boolean(this)))
                                                {
                                                   addr581:
                                                }
                                                break;
                                             }
                                          }
                                          else
                                          {
                                             addr445:
                                             §§push(null);
                                             if(!_loc17_)
                                             {
                                                addr538:
                                                if(§§pop() == §§pop())
                                                {
                                                   if(!_loc18_)
                                                   {
                                                      _loc4_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_gamblingPack");
                                                      if(_loc17_ || Boolean(this))
                                                      {
                                                      }
                                                      §§goto(addr581);
                                                   }
                                                   break;
                                                }
                                                _loc4_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                                if(!(_loc17_ || Boolean(_loc2_)))
                                                {
                                                   continue loop0;
                                                }
                                             }
                                             §§goto(addr568);
                                          }
                                          if(§§pop() == §§pop())
                                          {
                                             if(!_loc18_)
                                             {
                                                _loc4_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_productionPack");
                                                if(_loc18_)
                                                {
                                                }
                                             }
                                             break loop1;
                                          }
                                          _loc4_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                          if(_loc17_)
                                          {
                                          }
                                          break loop1;
                                       case 1:
                                          §§push(_loc9_);
                                          if(!_loc18_)
                                          {
                                             §§push(null);
                                             if(!_loc18_)
                                             {
                                                if(§§pop() == §§pop())
                                                {
                                                   if(_loc17_ || Boolean(_loc3_))
                                                   {
                                                      _loc4_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_studentPack");
                                                      if(!_loc18_)
                                                      {
                                                         addr422:
                                                         _loc4_.categoryName = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.student.categoryentry");
                                                         if(_loc18_ && Boolean(param1))
                                                         {
                                                         }
                                                      }
                                                   }
                                                   break;
                                                }
                                                _loc4_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                                if(!_loc18_)
                                                {
                                                   §§goto(addr422);
                                                }
                                             }
                                             else
                                             {
                                                addr484:
                                                if(§§pop() != §§pop())
                                                {
                                                   _loc4_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc9_);
                                                   if(_loc18_ && Boolean(param1))
                                                   {
                                                   }
                                                   addr700:
                                                   _loc3_.contentVo = _loc5_;
                                                   if(!(_loc18_ && Boolean(_loc3_)))
                                                   {
                                                      break loop1;
                                                   }
                                                   continue loop0;
                                                }
                                                if(!(_loc18_ && Boolean(_loc2_)))
                                                {
                                                   addr492:
                                                   _loc4_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_emergencyPack");
                                                   if(!_loc17_)
                                                   {
                                                      continue loop0;
                                                   }
                                                }
                                             }
                                             _loc4_.categoryName = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.emergency.categoryentry");
                                             if(!(_loc18_ && Boolean(this)))
                                             {
                                                break;
                                             }
                                          }
                                          else
                                          {
                                             addr537:
                                             §§goto(addr538);
                                             §§push(null);
                                          }
                                          §§goto(addr568);
                                       case 2:
                                          §§push(_loc9_);
                                          if(_loc17_ || Boolean(this))
                                          {
                                             §§goto(addr445);
                                             break;
                                          }
                                          continue;
                                       case 3:
                                          §§push(_loc9_);
                                          if(!_loc18_)
                                          {
                                             addr481:
                                             §§push(null);
                                             if(!_loc18_)
                                             {
                                                §§goto(addr484);
                                             }
                                             §§goto(addr568);
                                          }
                                          else
                                          {
                                             §§goto(addr537);
                                          }
                                       case 4:
                                          §§push(_loc9_);
                                          if(_loc18_ && Boolean(this))
                                          {
                                             continue;
                                          }
                                          §§goto(addr537);
                                    }
                                    _loc3_.categoryMenu = _loc4_;
                                    if(_loc17_)
                                    {
                                       §§goto(addr700);
                                    }
                                    break;
                                 }
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_STUDENT);
                                 if(!_loc18_)
                                 {
                                    §§push(_loc15_);
                                    if(_loc17_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr667:
                                    if(§§pop() === §§pop())
                                    {
                                       if(_loc17_)
                                       {
                                          addr670:
                                          §§push(3);
                                          if(!_loc17_)
                                          {
                                             addr681:
                                          }
                                       }
                                    }
                                    else
                                    {
                                       addr677:
                                       if(ServerTagConstants.CLIENT_PAYMENT_PACK_GAMBLING !== _loc15_)
                                       {
                                          §§push(5);
                                       }
                                    }
                                    §§goto(addr686);
                                 }
                                 §§push(4);
                                 if(!_loc18_)
                                 {
                                    §§goto(addr681);
                                 }
                                 §§goto(addr686);
                              }
                              if(§§pop() === §§pop())
                              {
                                 if(_loc18_ && Boolean(_loc2_))
                                 {
                                    §§goto(addr670);
                                 }
                              }
                              else
                              {
                                 §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_PRODUCTION);
                                 if(_loc17_)
                                 {
                                    §§push(_loc15_);
                                    if(!_loc18_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc17_)
                                          {
                                             §§push(2);
                                             if(_loc17_ || Boolean(this))
                                             {
                                                §§goto(addr654);
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr670);
                                          }
                                       }
                                       else
                                       {
                                          §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_FIRST_AID);
                                          if(_loc18_ && Boolean(param1))
                                          {
                                          }
                                       }
                                    }
                                 }
                                 §§goto(addr677);
                              }
                              §§goto(addr686);
                           }
                           §§push(_loc15_);
                           if(!_loc18_)
                           {
                              §§goto(addr667);
                           }
                           §§goto(addr677);
                        }
                        §§push(1);
                        if(_loc18_)
                        {
                           §§goto(addr654);
                        }
                        §§goto(addr686);
                     }
                     _loc2_.push(_loc3_);
                     continue;
                     addr336:
                  }
                  §§goto(addr686);
               }
               _loc9_ = §§pop();
               if(!(_loc18_ && Boolean(this)))
               {
                  _loc7_++;
                  if(_loc17_ || Boolean(this))
                  {
                     if(this.gatherPacks(_loc8_).length > 0)
                     {
                        if(_loc17_)
                        {
                           _loc5_.pack = this.gatherPacks(_loc8_)[0];
                           if(_loc17_)
                           {
                              _loc6_ = this._starterPackPaymentHelper.paymentDictionary[_loc5_.pack.id];
                              if(_loc6_)
                              {
                                 if(!(_loc18_ && Boolean(_loc2_)))
                                 {
                                    _loc5_.price = _loc6_.price;
                                    if(_loc17_ || Boolean(_loc2_))
                                    {
                                    }
                                    addr172:
                                    _loc10_ = this.playerProxy.player.playerPaymentPackInfo.upsellPaymentPack;
                                    §§push(Boolean(_loc10_));
                                    if(_loc17_ || Boolean(param1))
                                    {
                                       if(§§pop())
                                       {
                                          if(!_loc18_)
                                          {
                                             §§pop();
                                             if(_loc17_ || Boolean(this))
                                             {
                                                §§push(this.upsellingActive(_loc10_));
                                                if(_loc18_)
                                                {
                                                }
                                             }
                                             addr229:
                                             for each(_loc12_ in _loc5_.pack.upsellPackages)
                                             {
                                                §§push(_loc12_.category);
                                                if(_loc17_ || Boolean(this))
                                                {
                                                   if(§§pop() == _loc10_.type)
                                                   {
                                                      if(_loc17_ || Boolean(_loc2_))
                                                      {
                                                         §§push(_loc12_.key);
                                                         if(_loc18_)
                                                         {
                                                         }
                                                         addr267:
                                                         _loc11_ = §§pop();
                                                      }
                                                      break;
                                                   }
                                                   continue;
                                                }
                                                §§goto(addr267);
                                                §§push(§§pop());
                                             }
                                             if(_loc17_ || Boolean(_loc2_))
                                             {
                                                §§push(this._upsellPackPaymentHelper);
                                                if(!_loc18_)
                                                {
                                                   addr301:
                                                   §§push(Boolean(§§pop().paymentDictionary));
                                                   if(!_loc18_)
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc17_)
                                                         {
                                                            §§pop();
                                                            if(!_loc18_)
                                                            {
                                                               §§push(this._upsellPackPaymentHelper);
                                                            }
                                                         }
                                                      }
                                                   }
                                                   if(§§pop())
                                                   {
                                                      if(_loc18_ && Boolean(_loc3_))
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr301);
                                                §§push(Boolean(§§pop().paymentDictionary[_loc11_]));
                                             }
                                             _loc5_.discountedPrice = this._upsellPackPaymentHelper.paymentDictionary[_loc11_].price;
                                          }
                                       }
                                       addr206:
                                       if(§§pop())
                                       {
                                          if(_loc17_ || Boolean(param1))
                                          {
                                             if(_loc10_.id == _loc5_.pack.id)
                                             {
                                                if(!(_loc18_ && Boolean(this)))
                                                {
                                                   _loc11_ = "";
                                                }
                                             }
                                          }
                                          §§goto(addr229);
                                       }
                                    }
                                    §§goto(addr206);
                                    §§push(§§pop());
                                 }
                                 _loc5_.currency = _loc6_.currencyAsSymbol;
                                 if(_loc18_)
                                 {
                                 }
                                 §§goto(addr172);
                              }
                              _loc5_.icon = _loc9_;
                              §§goto(addr172);
                           }
                           §§goto(addr700);
                        }
                        §§goto(addr389);
                     }
                     §§push(_loc9_);
                     if(_loc17_)
                     {
                        if(§§pop())
                        {
                           if(_loc17_ || Boolean(_loc3_))
                           {
                              §§push(_loc9_);
                              if(_loc17_)
                              {
                                 §§goto(addr331);
                              }
                              §§goto(addr537);
                           }
                           §§goto(addr568);
                        }
                        §§goto(addr336);
                     }
                     §§goto(addr481);
                  }
                  §§goto(addr360);
               }
               §§goto(addr422);
            }
            _loc4_.categoryName = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.production.categoryentry");
            if(!_loc18_)
            {
               §§goto(addr331);
            }
            else
            {
               §§goto(addr492);
            }
         }
         if(!(_loc18_ && Boolean(param1)))
         {
            param1.categories = _loc2_;
            if(_loc17_ || Boolean(_loc3_))
            {
               param1.flavourText = LocaUtils.getString("rcl.booklayer.startpackbuy","rcl.booklayer.startpackbuy.layer.flavor");
            }
         }
         return param1;
      }
      
      private function createSpecialContentVo(param1:CityTreasuryTabVo, param2:String = "") : CityTreasuryTabVo
      {
         var _loc14_:Boolean = true;
         var _loc15_:Boolean = false;
         var _loc4_:CityTreasuryCategoryVo = null;
         var _loc5_:CategoryMenuListVo = null;
         var _loc6_:ICityTreasuryContentVo = null;
         var _loc7_:* = null;
         var _loc9_:String = null;
         var _loc10_:ExternalPaymentPackInfoVo = null;
         var _loc3_:Vector.<CityTreasuryCategoryVo> = new Vector.<CityTreasuryCategoryVo>();
         var _loc8_:* = 0;
         for each(_loc9_ in specialCategories)
         {
            _loc4_ = new CityTreasuryCategoryVo();
            _loc4_.currentRCStock = this.resourceProxy.realCurrency;
            _loc5_ = new CategoryMenuListVo();
            if(_loc14_)
            {
               §§push(this.getIcon(CityTreasuryTabProxy.SPECIALS_TAB_INDEX,_loc8_));
               if(_loc14_ || Boolean(param2))
               {
                  §§push(§§pop());
                  if(!(_loc15_ && Boolean(param1)))
                  {
                     _loc7_ = §§pop();
                     if(!(_loc15_ && Boolean(param1)))
                     {
                        §§push(_loc8_);
                        if(!(_loc15_ && Boolean(_loc3_)))
                        {
                           §§push(uint(§§pop() + 1));
                        }
                        _loc8_ = §§pop();
                        if(!_loc15_)
                        {
                           §§push(_loc7_);
                           if(!(_loc15_ && Boolean(param1)))
                           {
                              addr144:
                              §§push(§§pop());
                              if(!_loc15_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc14_ || Boolean(this))
                                    {
                                       §§pop();
                                       if(_loc14_)
                                       {
                                       }
                                       addr215:
                                       _loc6_ = new CityTreasuryCashForActionVo();
                                       if(_loc15_)
                                       {
                                          _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_bonusCode");
                                          addr233:
                                          if(_loc14_ || Boolean(_loc3_))
                                          {
                                             addr267:
                                             _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.specialrebuy","rcl.booklayer.specialrebuy.bonuscode.categoryentry");
                                             if(_loc15_)
                                             {
                                             }
                                             addr461:
                                             _loc4_.contentVo = _loc6_;
                                             if(_loc14_)
                                             {
                                                addr473:
                                                _loc3_.push(_loc4_);
                                             }
                                             continue;
                                          }
                                          _loc6_ = new CityTreasuryBonusCodeVo();
                                          (_loc6_ as CityTreasuryBonusCodeVo).errorLabel = param2;
                                          if(_loc15_)
                                          {
                                             addr312:
                                             _loc5_.categoryName = LocaUtils.getString("rcl.misc.rentCollector","rcl.misc.rentCollector.name");
                                             addr318:
                                             _loc6_ = new CityTreasuryRentCollectorVo();
                                             if(!_loc15_)
                                             {
                                                if(this.allExternalRentCollectorPacks.length)
                                                {
                                                   if(!(_loc15_ && Boolean(this)))
                                                   {
                                                      CityTreasuryRentCollectorVo(_loc6_).pack = this.allExternalRentCollectorPacks[0];
                                                   }
                                                }
                                                addr384:
                                             }
                                             _loc10_ = this._rentCollectorPaymentHelper.paymentDictionary[CityTreasuryRentCollectorVo(_loc6_).pack.id];
                                             if(_loc10_)
                                             {
                                                if(_loc14_ || Boolean(_loc3_))
                                                {
                                                   CityTreasuryRentCollectorVo(_loc6_).price = _loc10_.price;
                                                   if(!_loc15_)
                                                   {
                                                      CityTreasuryRentCollectorVo(_loc6_).currency = _loc10_.currencyAsSymbol;
                                                      if(_loc14_)
                                                      {
                                                      }
                                                   }
                                                }
                                                §§goto(addr384);
                                             }
                                             CityTreasuryRentCollectorVo(_loc6_).icon = _loc7_;
                                             §§goto(addr384);
                                          }
                                       }
                                    }
                                 }
                                 addr145:
                                 if(§§pop())
                                 {
                                    if(_loc15_ && Boolean(_loc3_))
                                    {
                                    }
                                    addr180:
                                    _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_cashForAction");
                                    if(!(_loc15_ && Boolean(this)))
                                    {
                                       addr202:
                                       _loc5_.categoryName = LocaUtils.getString("rcl.booklayer.specialrebuy","rcl.booklayer.specialrebuy.cfa.categoryentry");
                                       if(_loc15_ && Boolean(param1))
                                       {
                                       }
                                       addr193:
                                    }
                                    §§goto(addr215);
                                 }
                                 §§push(_loc9_);
                                 addr166:
                              }
                              §§goto(addr145);
                              §§push(!§§pop());
                           }
                           while(true)
                           {
                              var _loc13_:* = §§pop();
                              if(!(_loc15_ && Boolean(this)))
                              {
                                 §§push(SPECIAL_CAT_CASH_FOR_ACTION);
                                 if(_loc14_ || Boolean(this))
                                 {
                                    §§push(_loc13_);
                                    if(!_loc15_)
                                    {
                                       if(§§pop() === §§pop())
                                       {
                                          if(_loc14_)
                                          {
                                             §§push(0);
                                             if(!(_loc14_ || Boolean(param1)))
                                             {
                                                addr441:
                                             }
                                          }
                                          addr454:
                                          switch(§§pop())
                                          {
                                             case 0:
                                                §§push(_loc7_);
                                                if(_loc14_)
                                                {
                                                   break;
                                                }
                                                continue;
                                             case 1:
                                                if(_loc7_ == null)
                                                {
                                                   if(_loc14_ || Boolean(param1))
                                                   {
                                                      §§goto(addr233);
                                                   }
                                                }
                                                else
                                                {
                                                   _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc7_);
                                                   if(_loc14_ || Boolean(this))
                                                   {
                                                      §§goto(addr267);
                                                   }
                                                }
                                                §§goto(addr461);
                                             case 2:
                                                if(_loc7_ == null)
                                                {
                                                   if(!_loc15_)
                                                   {
                                                      _loc5_.categoryIcon = new BriskDynaVo("gui_popups_goodRebuyPopup","cat_icon_rentCollector");
                                                      if(_loc15_)
                                                      {
                                                      }
                                                   }
                                                   §§goto(addr312);
                                                }
                                                else
                                                {
                                                   _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc7_ + "_small");
                                                   if(!_loc15_)
                                                   {
                                                      §§goto(addr312);
                                                   }
                                                }
                                                §§goto(addr318);
                                          }
                                       }
                                       else
                                       {
                                          §§push(SPECIAL_CAT_BONUS_CODE);
                                          if(!(_loc15_ && Boolean(param1)))
                                          {
                                             §§push(_loc13_);
                                             if(!_loc15_)
                                             {
                                                if(§§pop() === §§pop())
                                                {
                                                   if(_loc14_ || Boolean(_loc3_))
                                                   {
                                                   }
                                                   §§goto(addr454);
                                                }
                                                else
                                                {
                                                   §§push(ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR);
                                                }
                                             }
                                          }
                                       }
                                       addr446:
                                       §§push(2);
                                       if(_loc14_)
                                       {
                                       }
                                       §§goto(addr454);
                                    }
                                    addr445:
                                    if(§§pop() === §§pop())
                                    {
                                       §§goto(addr446);
                                    }
                                    else
                                    {
                                       §§push(3);
                                    }
                                    §§goto(addr454);
                                 }
                                 §§goto(addr445);
                                 §§push(_loc13_);
                              }
                              §§push(1);
                              if(_loc14_)
                              {
                                 §§goto(addr441);
                              }
                              §§goto(addr454);
                           }
                           §§goto(addr473);
                           addr388:
                        }
                        §§push(_loc7_);
                        if(_loc14_ || Boolean(param2))
                        {
                           _loc7_ = §§pop() + "_small";
                           if(!_loc15_)
                           {
                              §§goto(addr166);
                           }
                           §§goto(addr193);
                        }
                        §§goto(addr388);
                     }
                     §§push(_loc9_);
                     if(_loc15_)
                     {
                     }
                  }
                  if(§§pop() == null)
                  {
                     if(!(_loc15_ && Boolean(param2)))
                     {
                        §§goto(addr180);
                     }
                     §§goto(addr215);
                  }
                  else
                  {
                     _loc5_.categoryIcon = new BriskDynaVo("gui_popups_paperPopup",_loc7_);
                     if(_loc14_)
                     {
                        §§goto(addr202);
                     }
                  }
               }
               §§push(§§pop() == ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR);
               if(_loc14_ || Boolean(_loc3_))
               {
                  §§goto(addr144);
               }
               §§goto(addr145);
            }
            _loc4_.categoryMenu = _loc5_;
            if(_loc14_)
            {
               §§goto(addr267);
            }
            §§goto(addr473);
         }
         if(_loc14_)
         {
            param1.categories = _loc3_;
            if(_loc15_)
            {
            }
            §§goto(addr493);
         }
         param1.flavourText = LocaUtils.getString("rcl.booklayer.specialrebuy","rcl.booklayer.specialrebuy.layer.flavor");
         addr493:
         return param1;
      }
      
      private function gatherPacks(param1:String) : Vector.<ConfigPaymentPackDTO>
      {
         var _loc9_:Boolean = false;
         var _loc10_:Boolean = true;
         var _loc3_:ConfigPaymentPackDTO = null;
         var _loc4_:ConfigTagDTO = null;
         var _loc2_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         for each(_loc3_ in this.configProxy.config.paymentPacks)
         {
            if(_loc10_ || Boolean(this))
            {
               var _loc7_:int = 0;
               if(_loc10_)
               {
                  for each(_loc4_ in _loc3_.configTags)
                  {
                     if(_loc4_.tagName == param1)
                     {
                        if(!(_loc9_ && Boolean(this)))
                        {
                           _loc2_.push(_loc3_);
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      private function gatherPacksByTabAndCategory(param1:String, param2:String) : Vector.<ConfigPaymentPackDTO>
      {
         var _loc15_:Boolean = true;
         var _loc16_:Boolean = false;
         var _loc6_:ConfigPaymentPackDTO = null;
         var _loc7_:ConfigTagDTO = null;
         var _loc8_:ConfigTagDTO = null;
         var _loc3_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         §§push(goodCategories.indexOf(param2) == -1);
         if(!(_loc16_ && Boolean(_loc3_)))
         {
            §§push(!§§pop());
         }
         var _loc4_:* = §§pop();
         §§push(resourceCategories.indexOf(param2) == -1);
         if(_loc15_)
         {
            §§push(!§§pop());
         }
         var _loc5_:* = §§pop();
         for each(_loc6_ in this.configProxy.config.paymentPacks)
         {
            for each(_loc7_ in _loc6_.configTags)
            {
               §§push(_loc7_.tagName);
               if(_loc15_)
               {
                  §§push(param1);
                  if(!(_loc16_ && Boolean(param1)))
                  {
                     if(§§pop() != §§pop())
                     {
                        continue;
                     }
                     addr277:
                     if(!_loc16_)
                     {
                        §§push(_loc4_);
                        if(_loc15_)
                        {
                           if(§§pop())
                           {
                              if(_loc15_)
                              {
                                 if(_loc6_.goods.length > 0)
                                 {
                                    if(!(_loc16_ && Boolean(param1)))
                                    {
                                       §§push(Boolean(_loc6_.goods[0]));
                                       if(_loc15_)
                                       {
                                          §§push(§§pop());
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             if(§§pop())
                                             {
                                                if(_loc16_ && Boolean(param2))
                                                {
                                                }
                                             }
                                             addr158:
                                             if(§§pop())
                                             {
                                                if(_loc15_ || Boolean(param1))
                                                {
                                                   for each(_loc8_ in _loc6_.goods[0].goodConfig.tagConfigs)
                                                   {
                                                      if(_loc8_.tagName == param2)
                                                      {
                                                         if(_loc15_)
                                                         {
                                                            _loc3_.push(_loc6_);
                                                         }
                                                         break;
                                                      }
                                                   }
                                                }
                                                addr302:
                                                break;
                                             }
                                          }
                                          addr269:
                                          if(§§pop())
                                          {
                                             if(_loc15_ || Boolean(this))
                                             {
                                             }
                                          }
                                          §§goto(addr302);
                                       }
                                       §§pop();
                                       if(!_loc16_)
                                       {
                                          §§push(Boolean(_loc6_.goods[0].goodConfig));
                                          if(!(_loc16_ && Boolean(_loc3_)))
                                          {
                                             §§goto(addr158);
                                          }
                                          else
                                          {
                                             addr255:
                                             §§pop();
                                             if(_loc15_ || Boolean(param1))
                                             {
                                             }
                                          }
                                       }
                                       else
                                       {
                                          addr236:
                                       }
                                       §§goto(addr302);
                                    }
                                    addr263:
                                    §§goto(addr269);
                                    §§push(Boolean(_loc6_.resources[0].resourceConfig));
                                 }
                                 §§goto(addr302);
                              }
                              addr299:
                              _loc3_.push(_loc6_);
                              §§goto(addr302);
                           }
                           else
                           {
                              §§push(_loc5_);
                              if(_loc15_)
                              {
                                 if(§§pop())
                                 {
                                    if(_loc15_ || Boolean(this))
                                    {
                                       §§push(param2);
                                       if(_loc16_ && Boolean(param2))
                                       {
                                       }
                                       addr226:
                                       if(§§pop() == ServerPaymentPackConst.CURRENCY)
                                       {
                                          if(_loc15_)
                                          {
                                             _loc3_.push(_loc6_);
                                             if(_loc15_)
                                             {
                                             }
                                          }
                                          else
                                          {
                                             §§goto(addr263);
                                          }
                                       }
                                    }
                                    §§goto(addr236);
                                 }
                                 §§goto(addr302);
                              }
                           }
                           addr252:
                           if(§§pop())
                           {
                              if(!_loc16_)
                              {
                                 §§goto(addr255);
                              }
                           }
                           §§goto(addr269);
                        }
                        addr251:
                        §§goto(addr252);
                        §§push(§§pop());
                     }
                     if(_loc6_.resources[0].resourceConfig.type == param2)
                     {
                        if(_loc15_ || Boolean(this))
                        {
                           §§goto(addr299);
                        }
                     }
                     §§goto(addr302);
                  }
                  addr221:
                  if(§§pop() == §§pop())
                  {
                     if(!_loc16_)
                     {
                        §§goto(addr226);
                        §§push(_loc6_.type);
                     }
                     §§goto(addr277);
                  }
                  else if(_loc6_.resources.length > 0)
                  {
                     if(!_loc16_)
                     {
                        §§push(Boolean(_loc6_.resources[0]));
                        if(_loc15_)
                        {
                           §§goto(addr251);
                        }
                        §§goto(addr269);
                     }
                     §§goto(addr299);
                  }
                  §§goto(addr302);
               }
               §§push(ServerResConst.RESOURCE_REALCURRENCY);
               if(!_loc16_)
               {
                  §§goto(addr221);
               }
               §§goto(addr226);
            }
         }
         return _loc3_;
      }
      
      private function getPacksByCategory(param1:Vector.<ConfigPaymentPackDTO>, param2:String) : Vector.<ConfigPaymentPackDTO>
      {
         var _loc10_:Boolean = true;
         var _loc11_:Boolean = false;
         var _loc4_:ConfigPaymentPackDTO = null;
         var _loc5_:ConfigTagDTO = null;
         var _loc3_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         for each(_loc4_ in param1)
         {
            if(!_loc11_)
            {
               §§push(param2);
               if(!_loc11_)
               {
                  §§push(ServerResConst.RESOURCE_REALCURRENCY);
                  if(!(_loc11_ && Boolean(_loc3_)))
                  {
                     if(§§pop() == §§pop())
                     {
                        if(_loc11_ && Boolean(param2))
                        {
                           addr150:
                           for each(_loc5_ in _loc4_.goods[0].goodConfig.tagConfigs)
                           {
                              if(_loc5_.tagName == param2)
                              {
                                 if(_loc10_)
                                 {
                                    _loc3_.push(_loc4_);
                                 }
                                 break;
                              }
                           }
                           continue;
                        }
                        §§push(_loc4_.type);
                     }
                     else if(goodCategories.indexOf(param2) != -1)
                     {
                        if(!(_loc11_ && Boolean(_loc3_)))
                        {
                           if(_loc4_.goods.length > 0)
                           {
                              if(_loc11_ && Boolean(param2))
                              {
                              }
                           }
                           §§goto(addr150);
                        }
                        else
                        {
                           addr189:
                           if(_loc4_.resources.length <= 0)
                           {
                              continue;
                           }
                           if(_loc11_)
                           {
                              continue;
                           }
                           addr196:
                           §§push(Boolean(_loc4_.resources[0]));
                           if(!_loc11_)
                           {
                              addr204:
                              if(§§pop())
                              {
                                 if(!(_loc11_ && Boolean(param2)))
                                 {
                                    addr212:
                                    §§pop();
                                    if(_loc10_ || Boolean(_loc3_))
                                    {
                                       §§push(Boolean(_loc4_.resources[0].resourceConfig));
                                    }
                                 }
                              }
                           }
                        }
                        addr226:
                        if(!§§pop())
                        {
                           continue;
                        }
                        if(!(_loc10_ || Boolean(param1)))
                        {
                           continue;
                        }
                        addr234:
                        if(_loc4_.resources[0].resourceConfig.type != param2)
                        {
                           continue;
                        }
                        if(_loc11_)
                        {
                           continue;
                        }
                     }
                     else
                     {
                        if(resourceCategories.indexOf(param2) == -1)
                        {
                           continue;
                        }
                        if(!_loc11_)
                        {
                           §§goto(addr189);
                        }
                     }
                     _loc3_.push(_loc4_);
                     continue;
                  }
                  addr63:
                  if(§§pop() == §§pop())
                  {
                     if(!(_loc11_ && Boolean(param2)))
                     {
                        _loc3_.push(_loc4_);
                        if(_loc11_)
                        {
                           §§goto(addr196);
                        }
                     }
                  }
                  continue;
               }
               §§goto(addr63);
               §§push(ServerPaymentPackConst.CURRENCY);
            }
            §§push(Boolean(_loc4_.goods[0]));
            if(!_loc11_)
            {
               §§push(§§pop());
               if(_loc10_ || Boolean(param1))
               {
                  if(§§pop())
                  {
                     if(_loc10_ || Boolean(param2))
                     {
                        §§pop();
                        if(_loc10_ || Boolean(this))
                        {
                           §§push(Boolean(_loc4_.goods[0].goodConfig));
                           if(_loc11_)
                           {
                           }
                        }
                        §§goto(addr234);
                     }
                  }
                  if(§§pop())
                  {
                     if(!_loc10_)
                     {
                        continue;
                     }
                  }
                  §§goto(addr150);
               }
               else
               {
                  §§goto(addr204);
               }
            }
            §§goto(addr212);
         }
         if(!(_loc11_ && Boolean(_loc3_)))
         {
            _loc3_.sort(this.sortOnGfxId);
         }
         return _loc3_;
      }
      
      private function sortOnGfxId(param1:ConfigPaymentPackDTO, param2:ConfigPaymentPackDTO) : int
      {
         var _loc3_:Boolean = true;
         var _loc4_:Boolean = false;
         if(_loc3_ || _loc3_)
         {
            §§push(param1.gfxId);
            if(_loc3_)
            {
               §§push(param2.gfxId);
               if(!_loc4_)
               {
                  if(§§pop() > §§pop())
                  {
                     if(!_loc4_)
                     {
                        §§push(1);
                        if(_loc4_)
                        {
                        }
                     }
                     §§goto(addr78);
                  }
               }
               addr62:
               if(§§pop() < §§pop())
               {
                  if(_loc3_ || Boolean(param1))
                  {
                     §§push(-1);
                     if(_loc3_ || _loc3_)
                     {
                        addr78:
                        return §§pop();
                     }
                  }
                  §§goto(addr80);
               }
               addr80:
               return §§pop();
               return 0;
            }
         }
         §§push(param1.gfxId);
         if(_loc3_ || Boolean(this))
         {
            §§goto(addr62);
            §§push(param2.gfxId);
         }
         §§goto(addr80);
      }
      
      private function getInternalPacks(param1:Vector.<ConfigPaymentPackDTO>, param2:int, param3:int, param4:String) : Vector.<CityTreasuryInternalPackItemVo>
      {
         var _loc13_:Boolean = false;
         var _loc14_:Boolean = true;
         var _loc9_:ConfigPaymentPackDTO = null;
         var _loc10_:CityTreasuryInternalPackItemVo = null;
         var _loc5_:Vector.<CityTreasuryInternalPackItemVo> = new Vector.<CityTreasuryInternalPackItemVo>();
         var _loc6_:PlayerPaymentUpsellDTO = this.playerProxy.player.playerPaymentPackInfo.upsellPaymentPack;
         var _loc7_:Vector.<ConfigPaymentPackDTO> = this.getPacksByCategory(param1,param4);
         var _loc8_:int = 0;
         for each(_loc9_ in _loc7_)
         {
            _loc10_ = new CityTreasuryInternalPackItemVo(_loc9_);
            _loc10_.icon = this.getIcon(param2,param3,_loc8_);
            if(!_loc13_)
            {
               §§push(_loc6_);
               if(!_loc13_)
               {
                  §§push(§§pop());
                  if(_loc14_ || Boolean(this))
                  {
                     if(§§pop())
                     {
                        if(_loc14_ || Boolean(param3))
                        {
                           §§pop();
                           if(_loc14_)
                           {
                           }
                           addr137:
                           _loc10_.hasDiscount = true;
                           if(_loc14_)
                           {
                              addr142:
                              _loc5_.push(_loc10_);
                              if(_loc13_)
                              {
                                 continue;
                              }
                           }
                           _loc8_++;
                           continue;
                        }
                        addr133:
                        if(§§pop())
                        {
                           if(_loc14_)
                           {
                           }
                           §§goto(addr137);
                        }
                        §§goto(addr142);
                     }
                     addr109:
                     §§push(§§pop());
                  }
                  if(§§pop())
                  {
                     if(_loc13_)
                     {
                     }
                  }
                  §§goto(addr133);
               }
               addr113:
               §§pop();
               if(!(_loc14_ || Boolean(param1)))
               {
                  continue;
               }
               §§push(this.upsellingActive(_loc6_));
               if(_loc14_)
               {
               }
               §§goto(addr133);
            }
            §§push(_loc6_.id == _loc9_.id);
            if(!_loc13_)
            {
               §§push(§§pop());
               if(!_loc13_)
               {
                  §§goto(addr109);
               }
            }
            §§goto(addr113);
         }
         return _loc5_;
      }
      
      private function getRealCurrencyPacks(param1:Vector.<ConfigPaymentPackDTO>, param2:int, param3:int, param4:String) : Vector.<CityTreasuryRealCurrencyPackItemVo>
      {
         var _loc18_:Boolean = false;
         var _loc19_:Boolean = true;
         var _loc9_:ConfigPaymentPackDTO = null;
         var _loc10_:CityTreasuryRealCurrencyPackItemVo = null;
         var _loc11_:ExternalPaymentPackInfoVo = null;
         var _loc12_:* = null;
         var _loc13_:ConfigPaymentPackUpsellingDTO = null;
         var _loc5_:Vector.<CityTreasuryRealCurrencyPackItemVo> = new Vector.<CityTreasuryRealCurrencyPackItemVo>();
         var _loc6_:PlayerPaymentUpsellDTO = this.playerProxy.player.playerPaymentPackInfo.upsellPaymentPack;
         var _loc7_:Vector.<ConfigPaymentPackDTO> = this.getPacksByCategory(param1,param4);
         var _loc8_:int = 0;
         for each(_loc9_ in _loc7_)
         {
            _loc10_ = new CityTreasuryRealCurrencyPackItemVo(_loc9_);
            _loc10_.icon = this.getIcon(param2,param3,_loc8_);
            if(!(_loc18_ && Boolean(param3)))
            {
               §§push(this._realCurrencyPackPaymentHelper);
               if(_loc19_)
               {
                  §§push(Boolean(§§pop().paymentDictionary));
                  if(!(_loc18_ && Boolean(this)))
                  {
                     §§push(§§pop());
                     if(_loc19_ || Boolean(param1))
                     {
                        if(§§pop())
                        {
                           addr172:
                           if(!_loc18_)
                           {
                              §§pop();
                              if(!_loc18_)
                              {
                                 §§push(this._realCurrencyPackPaymentHelper);
                                 if(_loc19_)
                                 {
                                    §§push(Boolean(§§pop().paymentDictionary[_loc9_.id]));
                                    if(_loc19_ || Boolean(param2))
                                    {
                                    }
                                    addr249:
                                    if(§§pop())
                                    {
                                       if(_loc19_ || Boolean(param1))
                                       {
                                          _loc12_ = "";
                                          if(_loc19_)
                                          {
                                             for each(_loc13_ in _loc9_.upsellPackages)
                                             {
                                                §§push(_loc13_.category);
                                                if(!(_loc18_ && Boolean(param1)))
                                                {
                                                   if(§§pop() == _loc6_.type)
                                                   {
                                                      addr299:
                                                      if(_loc19_ || Boolean(param1))
                                                      {
                                                         §§push(_loc13_.key);
                                                         if(!_loc18_)
                                                         {
                                                            §§push(§§pop());
                                                         }
                                                      }
                                                      break;
                                                   }
                                                   continue;
                                                }
                                                _loc12_ = §§pop();
                                                §§goto(addr299);
                                             }
                                             if(!_loc18_)
                                             {
                                                §§push(this._upsellPackPaymentHelper);
                                                if(!(_loc18_ && Boolean(param2)))
                                                {
                                                   §§push(Boolean(§§pop().paymentDictionary));
                                                   if(!(_loc18_ && Boolean(param2)))
                                                   {
                                                      if(§§pop())
                                                      {
                                                         if(_loc18_)
                                                         {
                                                         }
                                                      }
                                                      addr342:
                                                      if(§§pop())
                                                      {
                                                         if(_loc19_)
                                                         {
                                                         }
                                                      }
                                                   }
                                                   §§pop();
                                                   if(_loc19_ || Boolean(param3))
                                                   {
                                                      §§push(this._upsellPackPaymentHelper);
                                                   }
                                                }
                                                §§goto(addr342);
                                                §§push(Boolean(§§pop().paymentDictionary[_loc12_]));
                                             }
                                             _loc10_.discountedPriceExternal = this._upsellPackPaymentHelper.paymentDictionary[_loc12_].price;
                                          }
                                          addr370:
                                          _loc8_++;
                                       }
                                       continue;
                                    }
                                    _loc5_.push(_loc10_);
                                    if(!(_loc19_ || Boolean(param2)))
                                    {
                                       continue;
                                    }
                                    §§goto(addr370);
                                 }
                              }
                              addr127:
                              §§push(this._realCurrencyPackPaymentHelper);
                           }
                           §§push(§§pop());
                           if(§§pop())
                           {
                              §§pop();
                              if(!(_loc18_ && Boolean(param3)))
                              {
                                 addr190:
                                 §§push(_loc6_);
                              }
                              §§goto(addr370);
                           }
                           §§push(§§pop());
                           if(_loc19_ || Boolean(param1))
                           {
                              §§push(§§pop());
                              if(_loc19_)
                              {
                              }
                              addr222:
                              if(§§pop())
                              {
                                 if(_loc19_ || Boolean(param3))
                                 {
                                    addr230:
                                    §§pop();
                                    if(!(_loc18_ && Boolean(param3)))
                                    {
                                       §§push(this.upsellingActive(_loc6_));
                                       if(_loc18_ && Boolean(param3))
                                       {
                                       }
                                    }
                                    §§goto(addr370);
                                 }
                                 addr248:
                                 §§push(§§pop());
                              }
                              §§goto(addr249);
                           }
                           §§push(§§pop());
                           if(_loc19_)
                           {
                              addr221:
                              §§goto(addr222);
                              §§push(§§pop());
                           }
                           §§goto(addr249);
                        }
                        if(§§pop())
                        {
                           if(!_loc18_)
                           {
                              §§goto(addr127);
                           }
                           §§goto(addr190);
                        }
                        addr163:
                        §§push(this._upsellEnabled);
                        if(_loc19_ || Boolean(param3))
                        {
                           §§goto(addr172);
                        }
                        §§goto(addr248);
                     }
                     if(§§pop())
                     {
                        if(_loc19_)
                        {
                        }
                        §§goto(addr230);
                     }
                     §§goto(addr221);
                  }
                  §§pop();
                  if(_loc18_)
                  {
                     continue;
                  }
               }
               _loc11_ = §§pop().paymentDictionary[_loc9_.id];
               if(!_loc18_)
               {
                  _loc10_.priceExternal = _loc11_.price;
                  if(_loc19_ || Boolean(this))
                  {
                     _loc10_.currency = _loc11_.currencyAsSymbol;
                     if(_loc19_ || Boolean(param1))
                     {
                        _loc10_.packContentAmount = _loc11_.amount;
                     }
                  }
               }
               §§goto(addr163);
            }
            §§push(_loc6_.id == _loc9_.id);
            if(!_loc18_)
            {
               §§goto(addr172);
            }
            §§goto(addr249);
         }
         return _loc5_;
      }
      
      private function get allStarterPacks() : Vector.<ConfigPaymentPackDTO>
      {
         var _loc11_:Boolean = true;
         var _loc12_:Boolean = false;
         var _loc2_:ConfigPaymentPackDTO = null;
         var _loc3_:ConfigTagDTO = null;
         var _loc4_:* = null;
         var _loc1_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         for each(_loc2_ in this.configProxy.config.paymentPacks)
         {
            if(!(_loc12_ && Boolean(this)))
            {
               var _loc7_:int = 0;
               if(!_loc12_)
               {
                  for each(_loc3_ in _loc2_.configTags)
                  {
                     if(!(_loc12_ && Boolean(_loc1_)))
                     {
                        var _loc9_:int = 0;
                        if(_loc11_)
                        {
                           var _loc10_:* = starterPackCategories;
                           if(!_loc12_)
                           {
                              for each(_loc9_ in _loc10_)
                              {
                                 §§push(_loc9_);
                                 if(!_loc12_)
                                 {
                                    _loc4_ = §§pop();
                                    if(_loc11_)
                                    {
                                       §§push(_loc3_.tagName);
                                    }
                                 }
                                 if(§§pop() == _loc4_)
                                 {
                                    if(_loc11_)
                                    {
                                    }
                                    addr115:
                                    break;
                                 }
                              }
                           }
                           _loc1_.push(_loc2_);
                           §§goto(addr115);
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function get allRealCurrencyPacks() : Vector.<ConfigPaymentPackDTO>
      {
         var _loc8_:Boolean = true;
         var _loc9_:Boolean = false;
         var _loc2_:ConfigPaymentPackDTO = null;
         var _loc3_:ConfigTagDTO = null;
         var _loc1_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         for each(_loc2_ in this.configProxy.config.paymentPacks)
         {
            if(!(_loc9_ && Boolean(_loc2_)))
            {
               var _loc6_:int = 0;
               if(!(_loc9_ && Boolean(_loc3_)))
               {
                  for each(_loc3_ in _loc2_.configTags)
                  {
                     if(_loc8_)
                     {
                        §§push(_loc3_.tagName);
                        if(!_loc9_)
                        {
                           §§push(ServerTagConstants.CLIENT_RESOURCE_REBUY_PACK);
                           if(!(_loc9_ && Boolean(_loc2_)))
                           {
                              if(§§pop() != §§pop())
                              {
                                 continue;
                              }
                              if(!_loc8_)
                              {
                                 continue;
                              }
                           }
                           addr103:
                           if(§§pop() == §§pop())
                           {
                              if(_loc8_)
                              {
                                 _loc1_.push(_loc2_);
                              }
                           }
                           continue;
                        }
                        addr101:
                        §§goto(addr103);
                        §§push(ServerPaymentPackConst.CURRENCY);
                     }
                     §§goto(addr101);
                     §§push(_loc2_.type);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function get allExternalRentCollectorPacks() : Vector.<ConfigPaymentPackDTO>
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         var _loc2_:ConfigPaymentPackDTO = null;
         var _loc3_:ConfigTagDTO = null;
         var _loc1_:Vector.<ConfigPaymentPackDTO> = new Vector.<ConfigPaymentPackDTO>();
         for each(_loc2_ in this.configProxy.config.paymentPacks)
         {
            if(!_loc8_)
            {
               if(_loc2_.type == ServerPaymentPackConst.EXTERNAL)
               {
                  if(_loc9_)
                  {
                     var _loc6_:int = 0;
                     if(!_loc8_)
                     {
                        for each(_loc3_ in _loc2_.configTags)
                        {
                           if(_loc9_ || Boolean(_loc1_))
                           {
                              if(_loc3_.tagName != ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR)
                              {
                                 continue;
                              }
                              if(!(_loc9_ || Boolean(_loc1_)))
                              {
                                 continue;
                              }
                           }
                           _loc1_.push(_loc2_);
                        }
                     }
                  }
               }
            }
         }
         return _loc1_;
      }
      
      public function get realCurrencyPackInfoDictionary() : Dictionary
      {
         return this._realCurrencyPackPaymentHelper.paymentDictionary;
      }
      
      public function get upsellPackInfoDictionary() : Dictionary
      {
         return this._upsellPackPaymentHelper.paymentDictionary;
      }
      
      public function get rentCollectorPackInfoDictionary() : Dictionary
      {
         return this._rentCollectorPaymentHelper.paymentDictionary;
      }
      
      private function get configProxy() : GameConfigProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_ || Boolean(this))
         {
            §§push(this._cP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_)
                  {
                  }
               }
               addr43:
               §§push(this._cP);
            }
            return §§pop();
         }
         this._cP = facade.retrieveProxy(GameConfigProxy.NAME) as GameConfigProxy;
         §§goto(addr43);
      }
      
      private function get resourceProxy() : PlayerResourceProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            §§push(this._pRP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
               addr43:
               §§push(this._pRP);
            }
            return §§pop();
         }
         this._pRP = facade.retrieveProxy(PlayerResourceProxy.NAME) as PlayerResourceProxy;
         §§goto(addr43);
      }
      
      private function get featureProxy() : FeatureProxy
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!_loc1_)
         {
            §§push(this._fP);
            if(_loc2_)
            {
               if(!§§pop())
               {
                  if(_loc2_ || _loc2_)
                  {
                     this._fP = facade.retrieveProxy(FeatureProxy.NAME) as FeatureProxy;
                  }
               }
            }
            §§goto(addr45);
         }
         addr45:
         this._fP;
         return §§pop();
      }
      
      private function get playerProxy() : PlayerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(!_loc2_)
         {
            §§push(this._pP);
            if(_loc1_)
            {
               if(!§§pop())
               {
                  if(!_loc2_)
                  {
                     this._pP = facade.retrieveProxy(PlayerProxy.NAME) as PlayerProxy;
                  }
               }
            }
            §§goto(addr39);
         }
         addr39:
         this._pP;
         return §§pop();
      }
      
      private function get timerProxy() : TimerProxy
      {
         var _loc1_:Boolean = true;
         var _loc2_:Boolean = false;
         if(_loc1_)
         {
            §§push(this._tP);
            if(_loc1_ || _loc2_)
            {
               if(!§§pop())
               {
                  if(_loc1_ || _loc1_)
                  {
                  }
               }
               addr47:
               §§push(this._tP);
            }
            return §§pop();
         }
         this._tP = facade.retrieveProxy(TimerProxy.NAME) as TimerProxy;
         §§goto(addr47);
      }
      
      public function isUpsellRunning() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = true;
         var _loc1_:PlayerPaymentUpsellDTO = this.playerProxy.player.playerPaymentPackInfo.upsellPaymentPack;
         if(_loc3_)
         {
            §§goto(addr58);
         }
         §§push(true);
         if(_loc3_)
         {
            addr58:
            §§push(this.upsellingActive(_loc1_));
            if(!(_loc2_ && Boolean(this)))
            {
               if(§§pop())
               {
                  if(_loc2_ && Boolean(_loc1_))
                  {
                  }
                  §§goto(addr64);
               }
               this.cleanTreasuryIcons();
               addr64:
               return §§pop();
               return false;
            }
         }
         §§goto(addr64);
      }
      
      private function upsellingActive(param1:PlayerPaymentUpsellDTO) : Boolean
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(!_loc3_)
         {
            §§push(param1 == null);
            if(!(_loc3_ && _loc2_))
            {
               §§push(§§pop());
               if(!_loc3_)
               {
                  if(!§§pop())
                  {
                     if(_loc2_)
                     {
                     }
                     §§goto(addr106);
                  }
                  addr65:
                  §§push(§§pop());
               }
               if(!§§pop())
               {
                  if(!(_loc3_ && _loc3_))
                  {
                     addr74:
                     §§pop();
                  }
                  §§goto(addr106);
               }
               addr105:
               addr106:
               return §§pop();
               §§push(!§§pop());
            }
            §§pop();
            if(!_loc3_)
            {
               §§push(this.timerProxy);
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(§§pop().currentTimeStamp);
                  if(_loc2_)
                  {
                     §§push(param1.startTime);
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(§§pop() < §§pop());
                        if(_loc2_)
                        {
                           §§goto(addr65);
                        }
                        §§goto(addr74);
                     }
                     addr94:
                     §§push(§§pop() > §§pop() + param1.duration);
                     if(!(_loc3_ && _loc3_))
                     {
                        §§goto(addr105);
                     }
                     §§goto(addr106);
                  }
                  addr85:
                  §§push(param1.startTime);
                  if(_loc2_ || _loc2_)
                  {
                  }
                  §§goto(addr94);
               }
               addr84:
               §§goto(addr85);
               §§push(§§pop().currentTimeStamp);
            }
         }
         §§goto(addr84);
         §§push(this.timerProxy);
      }
      
      private function collectTreasuryIconOverrides() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(!(_loc1_ && _loc2_))
         {
            this._treasuryIcons = new Vector.<TreasuryIconOverrideVo>();
            if(!(_loc1_ && Boolean(this)))
            {
               this.collectTreasuryIconsFromUpsell();
               if(_loc1_)
               {
               }
               addr49:
               this.collectTreasuryIconsFromRentCollectorSale();
            }
            this.collectTreasuryIconsFromBonusDay();
            if(_loc2_)
            {
               §§goto(addr49);
            }
         }
      }
      
      private function collectTreasuryIconsFromUpsell() : void
      {
         var _loc8_:Boolean = false;
         var _loc9_:Boolean = true;
         if(!_loc8_)
         {
            if(!this._upsellEnabled)
            {
               if(_loc8_)
               {
               }
            }
            var _loc1_:PlayerPaymentUpsellDTO = this.playerProxy.player.playerPaymentPackInfo.upsellPaymentPack;
            if(!_loc8_)
            {
               if(_loc1_ == null)
               {
                  if(_loc9_)
                  {
                  }
               }
               var _loc2_:ConfigPaymentPackDTO = this.configProxy.config.paymentPacks[_loc1_.id];
               if(!_loc8_)
               {
                  §§push(this.timerProxy);
                  if(_loc9_)
                  {
                     addr87:
                     §§push(§§pop().currentTimeStamp);
                     if(!_loc8_)
                     {
                        §§push(_loc1_.startTime);
                        if(_loc9_ || Boolean(this))
                        {
                           §§push(§§pop() < §§pop());
                           if(!(_loc8_ && Boolean(this)))
                           {
                              if(!§§pop())
                              {
                                 if(_loc9_ || Boolean(_loc1_))
                                 {
                                    §§pop();
                                    §§goto(addr115);
                                 }
                              }
                           }
                           addr107:
                           if(§§pop())
                           {
                              if(_loc9_ || Boolean(_loc1_))
                              {
                                 addr115:
                                 if(_loc9_)
                                 {
                                    §§push(this.timerProxy);
                                 }
                                 return;
                              }
                           }
                        }
                        addr103:
                        §§goto(addr107);
                        §§push(§§pop() > §§pop() + _loc1_.duration);
                     }
                     §§push(_loc1_.startTime);
                     if(_loc8_ && Boolean(this))
                     {
                     }
                     §§goto(addr103);
                  }
                  §§goto(addr87);
                  §§push(§§pop().currentTimeStamp);
               }
               §§push(getTabIndexOfPack(_loc2_));
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  §§push(§§pop());
               }
               var _loc3_:* = §§pop();
               §§push(getCategoryIndexOfPack(_loc2_));
               if(_loc9_)
               {
                  §§push(§§pop());
               }
               var _loc4_:* = §§pop();
               §§push(getCategoryNameOfPack(_loc2_));
               if(!(_loc8_ && Boolean(_loc1_)))
               {
                  §§push(§§pop());
               }
               var _loc5_:* = §§pop();
               var _loc6_:Vector.<ConfigPaymentPackDTO> = this.gatherPacksByTabAndCategory(getTypeNameOfPack(_loc2_),_loc5_);
               var _loc7_:int = -1;
               if(!(_loc8_ && _loc3_))
               {
                  if(_loc6_ != null)
                  {
                     if(_loc9_)
                     {
                     }
                  }
                  §§goto(addr188);
               }
               _loc7_ = int(_loc6_.indexOf(_loc2_));
               if(_loc9_ || Boolean(this))
               {
                  §§goto(addr188);
               }
               addr188:
               this._treasuryIcons.push(new TreasuryIconOverrideVo(_loc3_,_loc4_,_loc7_,UPSELL_ICON_CONSTANT,UPSELL_ICON_PRIORITY));
               return;
            }
            return;
         }
      }
      
      private function collectTreasuryIconsFromBonusDay() : void
      {
         var _loc10_:Boolean = false;
         var _loc11_:Boolean = true;
         var _loc4_:ConfigEventDTO = null;
         var _loc1_:CityImprovementProxy = facade.retrieveProxy(CityImprovementProxy.NAME) as CityImprovementProxy;
         var _loc2_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc3_:Boolean = false;
         for each(_loc4_ in _loc2_.listOfRunningGlobalEvents)
         {
            if(_loc4_.eventType == ServerEventTypeConst.BONUSDAY)
            {
               if(_loc11_ || Boolean(_loc2_))
               {
                  _loc3_ = true;
               }
               break;
            }
         }
         if(_loc11_)
         {
            §§push(_loc3_);
            if(_loc11_)
            {
               §§push(!§§pop());
               if(_loc11_)
               {
                  addr105:
                  §§push(§§pop());
                  if(!(_loc10_ && _loc3_))
                  {
                     if(!§§pop())
                     {
                        if(!(_loc10_ && Boolean(_loc2_)))
                        {
                           §§pop();
                           if(_loc11_ || _loc3_)
                           {
                              §§push(_loc1_ == null);
                              if(_loc10_)
                              {
                              }
                           }
                           addr116:
                           §§push(_loc1_.isImprovementActive(ServerTagConstants.CLIENT_BONUS_DAY));
                           if(!_loc10_)
                           {
                              addr122:
                              §§push(§§pop());
                           }
                        }
                     }
                  }
                  if(!§§pop())
                  {
                     if(!(_loc10_ && Boolean(_loc1_)))
                     {
                        §§pop();
                        if(_loc11_)
                        {
                           §§goto(addr116);
                        }
                        §§goto(addr131);
                     }
                     §§goto(addr122);
                  }
               }
               if(§§pop())
               {
                  if(_loc11_ || Boolean(this))
                  {
                     addr131:
                     return;
                  }
               }
            }
            §§goto(addr105);
            §§push(§§pop());
         }
         §§push(CityTreasuryTabProxy.CURRENCY_TAB_INDEX);
         if(!_loc10_)
         {
            §§push(§§pop());
         }
         var _loc5_:* = §§pop();
         var _loc6_:* = int(resourceCategories.indexOf(ServerResConst.RESOURCE_REALCURRENCY));
         var _loc7_:* = 0;
         if(!(_loc10_ && _loc3_))
         {
            while(true)
            {
               §§push(_loc7_);
               if(!_loc10_)
               {
                  if(§§pop() >= this.allRealCurrencyPacks.length)
                  {
                     if(_loc11_ || Boolean(_loc2_))
                     {
                        §§push(CityTreasuryTabProxy.PACKS_TAB_INDEX);
                        if(_loc11_)
                        {
                           §§push(§§pop());
                           if(!_loc10_)
                           {
                              break;
                           }
                           addr272:
                           §§push(§§pop());
                           if(_loc11_)
                           {
                           }
                           addr301:
                           _loc7_ = §§pop();
                           if(_loc11_)
                           {
                              addr304:
                           }
                           loop3:
                           while(true)
                           {
                              §§push(_loc7_);
                              addr334:
                              loop4:
                              for(; §§pop() < this.allExternalRentCollectorPacks.length; continue loop3)
                              {
                                 this._treasuryIcons.push(new TreasuryIconOverrideVo(_loc5_,_loc6_,_loc7_,BONUSDAY_ICON_CONSTANT,BONUSDAYUPSELL_ICON_PRIORITY));
                                 if(_loc11_ || _loc3_)
                                 {
                                    addr330:
                                    while(true)
                                    {
                                       _loc7_++;
                                       if(_loc10_)
                                       {
                                          break loop3;
                                       }
                                       continue loop4;
                                    }
                                    addr330:
                                 }
                              }
                              break;
                           }
                           return;
                           addr333:
                        }
                        addr275:
                        _loc5_ = §§pop();
                        if(_loc11_)
                        {
                        }
                        §§goto(addr333);
                     }
                     addr298:
                     §§push(0);
                     if(!_loc10_)
                     {
                        §§goto(addr301);
                     }
                     §§goto(addr334);
                  }
                  else
                  {
                     this._treasuryIcons.push(new TreasuryIconOverrideVo(_loc5_,_loc6_,_loc7_,BONUSDAY_ICON_CONSTANT,BONUSDAYUPSELL_ICON_PRIORITY));
                     if(_loc11_ || Boolean(_loc1_))
                     {
                        _loc7_++;
                        if(_loc11_)
                        {
                           continue;
                        }
                        addr233:
                        addr255:
                        loop2:
                        while(true)
                        {
                           §§push(_loc6_);
                           if(!(_loc10_ && Boolean(this)))
                           {
                              while(true)
                              {
                                 if(§§pop() >= starterPackCategories.length)
                                 {
                                    if(!_loc10_)
                                    {
                                       §§push(CityTreasuryTabProxy.SPECIALS_TAB_INDEX);
                                       if(_loc11_)
                                       {
                                          §§goto(addr272);
                                       }
                                       break loop2;
                                    }
                                    §§goto(addr330);
                                 }
                                 else
                                 {
                                    this._treasuryIcons.push(new TreasuryIconOverrideVo(_loc5_,_loc6_,_loc7_,BONUSDAY_ICON_CONSTANT,BONUSDAYUPSELL_ICON_PRIORITY));
                                    if(!(_loc10_ && _loc3_))
                                    {
                                       _loc6_++;
                                       if(!_loc10_)
                                       {
                                          continue loop2;
                                       }
                                       §§goto(addr304);
                                    }
                                 }
                                 §§goto(addr272);
                              }
                              addr263:
                           }
                           break;
                        }
                        addr290:
                        _loc6_ = §§pop();
                        if(!(_loc10_ && Boolean(_loc1_)))
                        {
                           §§goto(addr298);
                        }
                        §§goto(addr272);
                     }
                  }
                  §§push(int(specialCategories.indexOf(ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR)));
                  if(_loc11_ || _loc3_)
                  {
                     §§goto(addr290);
                  }
                  §§goto(addr272);
               }
               break;
            }
            _loc5_ = §§pop();
            if(_loc11_)
            {
            }
            §§goto(addr298);
         }
         §§push(-1);
         if(_loc11_ || Boolean(_loc2_))
         {
            _loc7_ = §§pop();
            if(!(_loc10_ && Boolean(_loc2_)))
            {
               §§push(0);
               if(_loc11_ || _loc3_)
               {
                  _loc6_ = §§pop();
                  if(_loc11_)
                  {
                     §§goto(addr233);
                  }
                  §§goto(addr330);
               }
               §§goto(addr263);
            }
            §§goto(addr255);
         }
         §§goto(addr275);
      }
      
      private function collectTreasuryIconsFromRentCollectorSale() : void
      {
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = true;
         var _loc3_:ConfigEventDTO = null;
         var _loc1_:EventProxy = facade.retrieveProxy(EventProxy.NAME) as EventProxy;
         var _loc2_:Boolean = false;
         for each(_loc3_ in _loc1_.listOfRunningGlobalEvents)
         {
            if(_loc7_ || _loc2_)
            {
               if(_loc3_.eventType == ServerEventTypeConst.RENTCOLLECTOR)
               {
                  if(_loc7_)
                  {
                  }
                  addr63:
                  break;
               }
               continue;
            }
            _loc2_ = true;
            §§goto(addr63);
         }
         if(!_loc6_)
         {
            if(!_loc2_)
            {
               if(_loc7_)
               {
                  return;
               }
            }
            §§goto(addr98);
         }
         this._treasuryIcons.push(new TreasuryIconOverrideVo(CityTreasuryTabProxy.SPECIALS_TAB_INDEX,specialCategories.indexOf(ServerTagConstants.CLIENT_PAYMENT_PACK_RENT_COLLECTOR),0,RENTCOLLECTOR_SALE_ICON_CONSTANT,RENTCOLLECTOR_SALE_ICON_PRIORITY));
         addr98:
      }
      
      public function getIndexOfPaymentPack(param1:ConfigPaymentPackDTO) : int
      {
         var _loc4_:Boolean = true;
         var _loc5_:Boolean = false;
         §§push(getCategoryNameOfPack(param1));
         if(_loc4_ || _loc3_)
         {
            §§push(§§pop());
         }
         var _loc2_:* = §§pop();
         var _loc3_:Vector.<ConfigPaymentPackDTO> = this.gatherPacksByTabAndCategory(getTypeNameOfPack(param1),_loc2_);
         if(_loc4_ || Boolean(param1))
         {
            §§push(_loc3_ == null);
            if(!_loc5_)
            {
               §§push(!§§pop());
               if(!_loc5_)
               {
                  if(§§pop())
                  {
                     if(_loc5_)
                     {
                     }
                  }
               }
               §§pop();
               §§goto(addr85);
            }
            if(§§pop())
            {
               if(_loc4_)
               {
               }
            }
            addr85:
            if(_loc4_ || Boolean(this))
            {
               §§push(_loc3_.length > 0);
            }
            return -1;
         }
         return _loc3_.indexOf(param1);
      }
      
      public function getIcon(param1:int, param2:int = -1, param3:int = -1) : String
      {
         var _loc9_:Boolean = true;
         var _loc10_:Boolean = false;
         var _loc5_:TreasuryIconOverrideVo = null;
         var _loc6_:* = false;
         if(_loc9_)
         {
            if(this._treasuryIcons == null)
            {
               if(_loc9_)
               {
               }
            }
            §§goto(addr28);
         }
         this.collectTreasuryIconOverrides();
         addr28:
         var _loc4_:TreasuryIconOverrideVo = null;
         for each(_loc5_ in this._treasuryIcons)
         {
            if(!_loc10_)
            {
               §§push(false);
               if(!(_loc10_ && Boolean(param3)))
               {
                  _loc6_ = §§pop();
                  if(_loc9_)
                  {
                  }
                  addr106:
                  §§push(param3);
                  if(_loc9_ || Boolean(this))
                  {
                     addr135:
                     addr114:
                     §§push(-1);
                     if(!(_loc10_ && Boolean(param1)))
                     {
                        if(§§pop() != §§pop())
                        {
                           addr204:
                           if(!_loc10_)
                           {
                              §§push(_loc5_.index);
                           }
                           §§push(_loc4_ == null);
                           if(_loc9_ || Boolean(param3))
                           {
                           }
                           if(§§pop())
                           {
                              addr244:
                              _loc4_ = _loc5_;
                           }
                           continue;
                        }
                        §§push(true);
                        if(!(_loc10_ && Boolean(this)))
                        {
                           _loc6_ = §§pop();
                           if(!(_loc10_ && Boolean(this)))
                           {
                              addr188:
                              §§push(_loc6_);
                              if(_loc9_ || Boolean(param1))
                              {
                                 addr196:
                                 if(!§§pop())
                                 {
                                    continue;
                                 }
                                 if(_loc10_ && Boolean(this))
                                 {
                                 }
                                 §§goto(addr244);
                              }
                              §§pop();
                              if(_loc9_ || Boolean(this))
                              {
                              }
                              §§goto(addr244);
                              addr176:
                           }
                           §§goto(addr204);
                        }
                        else
                        {
                           addr185:
                           _loc6_ = §§pop();
                           if(!_loc10_)
                           {
                              §§goto(addr188);
                           }
                        }
                        addr231:
                        §§goto(addr204);
                        §§push(_loc5_.prio > _loc4_.prio);
                     }
                     if(§§pop() == §§pop())
                     {
                        if(!(_loc10_ && Boolean(param3)))
                        {
                           addr143:
                           §§push(true);
                           if(!(_loc10_ && Boolean(param2)))
                           {
                              _loc6_ = §§pop();
                              if(_loc9_ || Boolean(param3))
                              {
                              }
                              §§goto(addr204);
                           }
                        }
                        §§goto(addr231);
                     }
                     §§goto(addr176);
                  }
                  §§goto(addr135);
                  §§push(param3);
               }
               if(!§§pop())
               {
                  if(_loc9_ || Boolean(param3))
                  {
                     §§goto(addr188);
                  }
               }
               §§goto(addr204);
            }
            §§push(_loc5_.tab);
            if(!_loc10_)
            {
               §§push(param1);
               if(_loc9_ || Boolean(param1))
               {
                  if(§§pop() != §§pop())
                  {
                     continue;
                  }
                  if(_loc9_)
                  {
                     §§push(param2);
                     if(_loc9_ || Boolean(param1))
                     {
                        §§push(-1);
                        if(_loc10_ && Boolean(this))
                        {
                        }
                        addr103:
                        if(§§pop() == §§pop())
                        {
                           if(_loc9_)
                           {
                              §§goto(addr106);
                           }
                           §§goto(addr143);
                        }
                        §§goto(addr188);
                     }
                     addr100:
                     §§push(param2);
                     if(_loc9_)
                     {
                        §§goto(addr103);
                     }
                     §§goto(addr135);
                  }
                  §§goto(addr204);
               }
               if(§§pop() != §§pop())
               {
                  if(_loc9_ || Boolean(param1))
                  {
                     §§push(_loc5_.cat);
                     if(!_loc10_)
                     {
                        §§goto(addr100);
                     }
                     §§goto(addr114);
                  }
                  §§goto(addr188);
               }
               else
               {
                  §§push(true);
                  if(_loc9_ || Boolean(this))
                  {
                     §§goto(addr185);
                  }
               }
               §§goto(addr196);
            }
            §§goto(addr106);
         }
         if(!(_loc10_ && Boolean(param1)))
         {
            if(_loc4_)
            {
               if(_loc9_)
               {
               }
            }
            return null;
         }
         return _loc4_.icon;
      }
      
      public function cleanTreasuryIcons() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = true;
         if(_loc2_)
         {
            this._treasuryIcons = null;
         }
      }
      
      public function get upsellEnabled() : Boolean
      {
         return this._upsellEnabled;
      }
      
      public function set upsellEnabled(param1:Boolean) : void
      {
         var _loc2_:Boolean = true;
         var _loc3_:Boolean = false;
         if(_loc2_)
         {
            if(this._upsellEnabled != param1)
            {
               if(_loc2_ || param1)
               {
                  this.cleanTreasuryIcons();
                  if(_loc2_ || Boolean(this))
                  {
                  }
               }
            }
            this._upsellEnabled = param1;
         }
      }
   }
}

